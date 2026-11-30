package com.cq.popo;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.RectF;
import android.os.Handler;
import android.os.SystemClock;
import com.cq.duel.TouchController;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.concurrent.atomic.AtomicLong;

/** One physical dispatcher, with independent canonical-coordinate source requests. */
public final class MultiGestureBroker {
    private static final long COALESCE_MS=8,CHUNK_MS=360,SHORT_CHUNK_MS=60,PAIR_MS=120,WATCHDOG_MS=1000,MAX_SOURCE_MS=1500;
    private static final int MAX_PENDING=32;
    private static final AtomicLong SOURCE_IDS=new AtomicLong(),BATCH_IDS=new AtomicLong();
    private final MultiService service;
    private final Handler main;
    private final Object lock=new Object(),transport=new Object();
    private final LinkedHashMap<PopoService,ArrayDeque<Request>> lanes=new LinkedHashMap<>();
    private final List<Request> preparing=new ArrayList<>();
    private PopoService lastPane;
    private Flight flight;
    private boolean scheduled,suspended;
    private final Runnable pumpTask=()->pump();

    public MultiGestureBroker(MultiService service,Handler main){
        if(service==null||main==null)throw new IllegalArgumentException("broker owner and handler required");
        this.service=service;this.main=main;
    }
    /** True means queued; only onActualAccepted proves a successful Android dispatch. */
    public boolean submit(PopoService pane,GestureDescription gesture,
            AccessibilityService.GestureResultCallback callback,Handler callbackHandler,
            Runnable onActualAccepted,TouchController.Guard current,boolean repeat){
        final long sourceId=SOURCE_IDS.incrementAndGet();
        if(pane==null||gesture==null)return rejected(sourceId,pane,"missing-source");
        final Request request;
        try{
            if(gesture.getStrokeCount()<1||gesture.getStrokeCount()>limit())return rejected(sourceId,pane,"stroke-count");
            request=new Request(sourceId,pane,gesture,callback,callbackHandler==null?main:callbackHandler,onActualAccepted,current,repeat);
            if(request.geometry==null||request.duration<=0||request.duration>MAX_SOURCE_MS||
                    request.duration>GestureDescription.getMaxGestureDuration()||(repeat&&request.duration>PAIR_MS))return rejected(sourceId,pane,"source-duration");
        }catch(RuntimeException invalid){return rejected(sourceId,pane,"source-invalid-"+invalid.getClass().getSimpleName());}
        synchronized(lock){
            if(suspended)return rejected(sourceId,pane,"suspended");
            ArrayDeque<Request> lane=lanes.get(pane);
            if(lane==null){lane=new ArrayDeque<>();lanes.put(pane,lane);}
            if(lane.size()>=MAX_PENDING)return rejected(sourceId,pane,"queue-full");
            lane.add(request);sourceTrace(request,"queued repeat="+repeat+" duration="+request.duration+" strokes="+request.tracks.size()+" generation="+request.generation);scheduleLocked();
        }
        return true;
    }
    /** Cleanup failure requires an explicit new start; it never silently resumes input. */
    public boolean ready(){synchronized(lock){return !suspended;}}
    public boolean reset(){synchronized(transport){synchronized(lock){if(flight!=null)return false;suspended=false;scheduleLocked();return true;}}}
    public void cancel(PopoService pane){
        List<Request> cancelled=new ArrayList<>(),notify=new ArrayList<>();
        synchronized(transport){synchronized(lock){
            ArrayDeque<Request> lane=lanes.remove(pane);if(lane!=null)cancelled.addAll(lane);
            for(Request r:preparing)if(r.pane==pane)cancelled.add(r);
            if(flight!=null)for(Request r:flight.requests)if(r.pane==pane)cancelled.add(r);
            for(Request r:cancelled)if(markFinishedLocked(r,"pane-cancel"))notify.add(r);
        }}
        for(Request r:notify)postResult(r,false);
    }
    /** Logical STOP is immediate; the bounded current chunk then lifts existing contacts. */
    public void stopAll(){
        List<Request> cancelled=new ArrayList<>(),notify=new ArrayList<>();
        synchronized(transport){synchronized(lock){
            for(ArrayDeque<Request> lane:lanes.values())cancelled.addAll(lane);lanes.clear();
            cancelled.addAll(preparing);
            if(flight!=null){flight.aborted=true;cancelled.addAll(flight.requests);}
            main.removeCallbacks(pumpTask);scheduled=false;
            for(Request r:cancelled)if(markFinishedLocked(r,"stopped"))notify.add(r);
        }}
        for(Request r:notify)postResult(r,false);
    }
    private static int limit(){return Math.min(10,GestureDescription.getMaxStrokeCount());}
    private void scheduleLocked(){if(!suspended&&flight==null&&!scheduled&&!lanes.isEmpty()){scheduled=true;main.postDelayed(pumpTask,COALESCE_MS);}}
    private void requeueLocked(Request request){
        if(request.finished)return;ArrayDeque<Request> lane=lanes.get(request.pane);
        if(lane==null){lane=new ArrayDeque<>();lanes.put(request.pane,lane);}lane.addFirst(request);
    }
    private void pump(){
        List<Request> candidates=new ArrayList<>();
        synchronized(lock){
            scheduled=false;if(flight!=null||suspended)return;
            List<PopoService> order=new ArrayList<>(lanes.keySet());int previous=order.indexOf(lastPane),size=order.size();
            for(int i=0;i<size&&candidates.size()<2;i++){
                PopoService pane=order.get((previous+1+i)%size);ArrayDeque<Request> lane=lanes.get(pane);
                if(lane!=null&&!lane.isEmpty()){candidates.add(lane.remove());if(lane.isEmpty())lanes.remove(pane);}
            }
            if(!candidates.isEmpty())lastPane=candidates.get(0).pane;preparing.addAll(candidates);
        }
        List<Request> ready=new ArrayList<>();int count=0;
        for(Request r:candidates){
            if(!valid(r)){deliver(r,false);continue;}
            if(count+r.tracks.size()>limit()){synchronized(lock){requeueLocked(r);}continue;}
            ready.add(r);count+=r.tracks.size();
        }
        if(ready.isEmpty()){synchronized(lock){preparing.clear();scheduleLocked();}return;}
        synchronized(transport){synchronized(lock){
            boolean cancelled=false;for(Request r:ready)cancelled|=r.finished;
            if(cancelled){for(Request r:ready)requeueLocked(r);preparing.clear();scheduleLocked();return;}
            preparing.clear();flight=new Flight(ready);
        }}
        advance(flight);
    }
    /** Called only on the broker Handler, and never while a physical batch is outstanding. */
    private void advance(Flight active){
        synchronized(lock){if(flight!=active||active.batch!=null)return;}
        for(Request r:new ArrayList<>(active.requests))if(!r.finished&&!valid(r))deliver(r,false);
        boolean pending=hasNonRepeatPending(active),repeatJoin=false;
        if(!active.aborted&&(pending||hasParticipatedRepeat(active))){
            Request joined=joinOtherPane(active);
            repeatJoin=joined!=null&&joined.repeat&&hasParticipatedRepeat(active);
        }
        pending=hasNonRepeatPending(active);
        if(!pending&&!repeatJoin){
            for(Request r:active.requests)if(!r.finished&&r.repeat&&r.participated)deliver(r,true);
        }
        long duration=0;boolean repeating=false;
        for(Request r:active.requests)if(!r.finished){
            if(r.repeat){repeating=true;if(!r.participated||pending||repeatJoin)duration=Math.max(duration,r.duration);}
            else for(Track t:r.tracks)duration=Math.max(duration,t.delay+t.duration-t.progress);
        }
        // Independently started combat clocks can queue their peer after the first
        // coalescing window. One shared period admits that peer and then releases
        // both callbacks together, rather than alternating single-pane flights.
        if(repeatJoin)duration=Math.max(duration,PAIR_MS);
        boolean held=hasHeld(active);
        if(duration==0&&!held){finishFlight(active);return;}
        // A late peer must be able to join even a short one-shot tap. Keep those
        // contacts continuous, but expose a bounded seam instead of dispatching
        // the whole tap or scroll before checking the other lane again. Combat
        // pairs retain their full packing window so their 95ms source still fits.
        duration=duration==0?1:Math.min(repeating?CHUNK_MS:SHORT_CHUNK_MS,duration);
        Batch batch=new Batch(duration);
        try{
            // Continuations and cleanup pointers must be the only pointers in the first sample.
            for(Request r:active.requests)for(Track t:r.tracks){
                if(r.finished){if(t.continued!=null)addRelease(batch,r,t);}
                else if(!r.repeat)addSegment(batch,r,t,held);
            }
            for(Request r:active.requests)if(!r.finished&&r.repeat){
                long phase=(PAIR_MS-(active.elapsed-r.joinedAt)%PAIR_MS)%PAIR_MS;
                for(long at=phase;at+r.duration<=duration;at+=PAIR_MS){
                    long offset=at+(held&&at==0?1:0);
                    if(offset+r.duration>duration||batch.count+r.tracks.size()>limit())break;
                    for(Track t:r.tracks)batch.add(new GestureDescription.StrokeDescription(new Path(t.screen),offset+t.start,t.duration));
                    batch.source(r);
                }
            }
            // Guard calls may acquire a TouchController monitor: they stay outside both broker locks.
            for(Request r:batch.sources)if(!valid(r)){
                deliver(r,false);advance(active);return;
            }
            if(batch.count>0&&batch.hasEvents)batch.gesture=batch.builder.build();
            boolean retry=false,accepted=false;
            synchronized(transport){
                synchronized(lock){
                    if(flight!=active||active.batch!=null)return;
                    for(Request r:batch.sources)retry|=r.finished;
                    if(!retry)active.batch=batch;
                }
                if(!retry&&batch.gesture!=null){
                    batch.finishAt=SystemClock.uptimeMillis()+batch.duration;
                    AccessibilityService.GestureResultCallback callback=new AccessibilityService.GestureResultCallback(){
                        @Override public void onCompleted(GestureDescription g){main.post(()->physicalBatchResult(active,batch,true));}
                        @Override public void onCancelled(GestureDescription g){main.post(()->physicalBatchResult(active,batch,false));}
                    };
                    try{accepted=batch.cleanupOnly?service.dispatchPhysicalCleanupGesture(batch.gesture,callback,main):service.dispatchPhysicalGesture(batch.gesture,callback,main);}
                    catch(RuntimeException rejected){accepted=false;}
                }else if(!retry)accepted=true; // A delayed or unchanged held contact can wait without dispatch.
            }
            if(retry){advance(active);return;}
            if(batch.gesture!=null&&(batch.sources.size()>1||batch.cleanupOnly||!accepted))trace("batch="+batch.id+" accepted="+accepted+" cleanup="+batch.cleanupOnly+" strokes="+batch.count+" sources="+batchSources(batch));
            if(!accepted){batchResult(active,batch,false,"physical-rejected");return;}
            for(Update update:batch.updates)update.commit(batch.gesture!=null);
            for(Request r:batch.sources){
                r.participated=true;
                boolean notify;synchronized(lock){notify=!r.accepted&&!r.finished;r.accepted=true;}
                // Publish physical proof in this main-Handler turn, before a geometry event can
                // invalidate the source. The client still checks its own run/epoch. No lock held.
                if(notify){sourceTrace(r,"accepted batch="+batch.id);if(r.onActualAccepted!=null)try{r.onActualAccepted.run();}catch(RuntimeException ignored){}}
            }
            if(batch.gesture==null){main.postDelayed(()->batchResult(active,batch,true),duration);return;}
            batch.watchdog=()->batchResult(active,batch,false,"watchdog");main.postDelayed(batch.watchdog,duration+WATCHDOG_MS);
        }catch(RuntimeException invalid){failChain(active,false,"gesture-exception-"+invalid.getClass().getSimpleName());}
    }
    private Request joinOtherPane(Flight active){
        List<PopoService> occupied=new ArrayList<>();int base=0;
        for(Request r:active.requests){
            if(!r.finished){occupied.add(r.pane);base+=r.tracks.size();}
            // A cancelled pane still needs one release stroke per held contact.
            // Reserve those before admitting its next run beside a live peer.
            else for(Track t:r.tracks)if(t.continued!=null)base++;
        }
        Request candidate=null;
        synchronized(lock){
            for(PopoService pane:new ArrayList<>(lanes.keySet()))if(!occupied.contains(pane)){
                ArrayDeque<Request> lane=lanes.get(pane);if(lane!=null&&!lane.isEmpty()&&base+lane.peek().tracks.size()<=limit()){
                    candidate=lane.remove();if(lane.isEmpty())lanes.remove(pane);preparing.add(candidate);break;
                }
            }
        }
        if(candidate==null)return null;
        if(!valid(candidate))deliver(candidate,false);
        synchronized(lock){
            preparing.remove(candidate);
            if(!candidate.finished){candidate.joinedAt=active.elapsed;active.requests.add(candidate);return candidate;}
        }
        return null;
    }
    private void addSegment(Batch batch,Request request,Track track,boolean anyHeld){
        if(track.progress>=track.duration)return;
        long delay=track.delay;
        if(track.continued==null&&anyHeld)delay=Math.max(1,delay);
        long nextDelay=Math.max(0,delay-batch.duration);
        long available=batch.duration-delay;
        if(available<=0){batch.updates.add(new Update(track,track.progress,nextDelay,track.continued,track.x,track.y));return;}
        long length=Math.min(available,track.duration-track.progress),next=track.progress+length;
        float from=track.pathLength*track.progress/track.duration,to=track.pathLength*next/track.duration;
        Path segment=new Path();
        if(!track.measure.getSegment(from,to,segment,true))segment.moveTo(track.x,track.y);
        float[] endpoint={track.x,track.y};track.measure.getPosTan(to,endpoint,null);
        boolean more=next<track.duration;
        GestureDescription.StrokeDescription stroke=track.continued==null?
                new GestureDescription.StrokeDescription(segment,delay,length,more):track.continued.continueStroke(segment,0,length,more);
        // A stationary, already-held nonfinal contact emits no Android events.
        // Keep it in mixed batches, but never dispatch a batch containing only
        // such contacts: Android rejects an empty generated event sequence.
        batch.add(stroke,track.continued==null||!more||track.pathLength>0);batch.cleanupOnly=false;batch.source(request);
        batch.updates.add(new Update(track,next,nextDelay,more?stroke:null,endpoint[0],endpoint[1]));
    }
    private void addRelease(Batch batch,Request request,Track track){
        if(!batch.releases.contains(request))batch.releases.add(request);
        Path end=new Path();end.moveTo(track.x,track.y);
        batch.add(track.continued.continueStroke(end,0,1,false));
        batch.updates.add(new Update(track,track.progress,track.delay,null,track.x,track.y));
    }
    private void physicalBatchResult(Flight active,Batch batch,boolean completed){
        synchronized(lock){
            if(flight!=active||active.batch!=batch||batch.physicalReported)return;
            batch.physicalReported=true;
        }
        // Completion follows the last generated MotionEvent. A stationary
        // continued stroke can complete immediately after DOWN while its
        // pointer remains held, so declared stroke duration is not elapsed time.
        long tail=completed?Math.max(0,batch.finishAt-SystemClock.uptimeMillis()):0;
        if(tail>0)main.postDelayed(()->batchResult(active,batch,true),tail);
        else batchResult(active,batch,completed);
    }
    private void batchResult(Flight active,Batch batch,boolean completed){batchResult(active,batch,completed,completed?"completed":"physical-cancelled");}
    private void batchResult(Flight active,Batch batch,boolean completed,String reason){
        synchronized(lock){
            if(flight!=active||active.batch!=batch)return;
            active.batch=null;if(batch.watchdog!=null)main.removeCallbacks(batch.watchdog);
        }
        if(!completed){trace("batch="+batch.id+" failed reason="+reason+" sources="+batchSources(batch));failChain(active,batch.cleanupOnly,reason);return;}
        active.elapsed+=batch.duration;
        for(Request r:active.requests)if(!r.finished&&!r.repeat&&done(r))deliver(r,true);
        advance(active);
    }
    private void failChain(Flight active,boolean cleanupFailed,String reason){
        synchronized(lock){if(flight!=active)return;active.aborted=true;}
        for(Request r:active.requests)deliver(r,false,reason);
        if(cleanupFailed){
            List<Request> cancelled=new ArrayList<>();
            synchronized(lock){suspended=true;for(ArrayDeque<Request> lane:lanes.values())cancelled.addAll(lane);lanes.clear();}
            for(Request r:cancelled)deliver(r,false,"cleanup-failed");finishFlight(active);
        }else advance(active);
    }
    private void finishFlight(Flight active){
        synchronized(lock){if(flight!=active)return;flight=null;scheduleLocked();}
    }
    private static boolean done(Request r){for(Track t:r.tracks)if(t.progress<t.duration)return false;return true;}
    private static boolean hasNonRepeatPending(Flight f){for(Request r:f.requests)if(!r.finished&&!r.repeat&&!done(r))return true;return false;}
    private static boolean hasParticipatedRepeat(Flight f){for(Request r:f.requests)if(!r.finished&&r.repeat&&r.participated)return true;return false;}
    private static boolean hasHeld(Flight f){for(Request r:f.requests)for(Track t:r.tracks)if(t.continued!=null)return true;return false;}
    private boolean valid(Request request){
        synchronized(lock){if(request.finished)return invalid(request,"finished");if(suspended)return invalid(request,"suspended");}
        try{
            // Preserve the original short-circuit order: telemetry never probes a guard twice.
            if(request.pane.generation()!=request.generation)return invalid(request,"generation");
            if(!request.geometry.equals(request.pane.geometry()))return invalid(request,"geometry");
            if(!request.pane.physicalAllowed())return invalid(request,"physical");
            if(request.current!=null&&!request.current.allowed())return invalid(request,"sourceguard");
            for(Track t:request.tracks){
                if(!request.geometry.containsCanonicalPath(t.canonical))return invalid(request,"pathblocked");
                if(!request.pane.isSafePath(t.canonical))return invalid(request,"pathblocked");
            }
            synchronized(lock){if(request.finished)return invalid(request,"finished");if(suspended)return invalid(request,"suspended");return true;}
        }catch(RuntimeException invalid){return invalid(request,"guard-exception-"+invalid.getClass().getSimpleName());}
    }
    private static boolean invalid(Request request,String reason){request.invalidReason=reason;return false;}
    private void deliver(Request request,boolean completed){deliver(request,completed,completed?"completed":request.invalidReason==null?"cancelled":request.invalidReason);}
    private void deliver(Request request,boolean completed,String reason){
        synchronized(lock){if(!markFinishedLocked(request,reason))return;}
        postResult(request,completed);
    }
    private boolean markFinishedLocked(Request request,String reason){
        if(request.finished)return false;request.finished=true;request.finishedReason=reason;return true;
    }
    private static void trace(String message){MultiDiagnostics.INSTANCE.record(SystemClock.uptimeMillis(),"broker",message);}
    private static void sourceTrace(Request request,String event){trace("source="+request.id+" slot="+request.pane.slot+" "+event);}
    private static boolean rejected(long id,PopoService pane,String reason){trace("source="+id+" slot="+(pane==null?0:pane.slot)+" rejected reason="+reason);return false;}
    private static String batchSources(Batch batch){
        StringBuilder result=new StringBuilder();
        for(Request request:batch.sources){if(result.length()>0)result.append(',');result.append(request.id).append('/').append(request.pane.slot);}
        for(Request request:batch.releases)if(!batch.sources.contains(request)){if(result.length()>0)result.append(',');result.append(request.id).append('/').append(request.pane.slot);}
        return result.toString();
    }
    private void postResult(Request request,boolean completed){
        sourceTrace(request,(completed?"completed":"cancelled")+" reason="+request.finishedReason);
        if(request.callback!=null)request.handler.post(()->{try{
            if(completed)request.callback.onCompleted(request.original);else request.callback.onCancelled(request.original);
        }catch(RuntimeException ignored){}});
    }
    private static final class Request {
        final long id;final PopoService pane;final GestureDescription original;final AccessibilityService.GestureResultCallback callback;
        final Handler handler;final Runnable onActualAccepted;final TouchController.Guard current;final boolean repeat;
        final PaneGeometry geometry;final long generation,duration;final List<Track> tracks=new ArrayList<>();
        boolean finished,accepted,participated;long joinedAt;volatile String invalidReason;String finishedReason;
        Request(long id,PopoService pane,GestureDescription gesture,AccessibilityService.GestureResultCallback callback,
                Handler handler,Runnable accepted,TouchController.Guard current,boolean repeat){
            this.id=id;this.pane=pane;original=gesture;this.callback=callback;this.handler=handler;onActualAccepted=accepted;this.current=current;this.repeat=repeat;
            geometry=pane.geometry();generation=pane.generation();long end=0;
            if(geometry==null)throw new IllegalArgumentException("pane unavailable");
            for(int i=0;i<gesture.getStrokeCount();i++){Track t=new Track(gesture.getStroke(i),geometry);tracks.add(t);end=Math.max(end,t.start+t.duration);}
            duration=end;
        }
    }
    private static final class Track {
        final Path canonical,screen;final PathMeasure measure;final float pathLength;final long start,duration;
        long progress,delay;float x,y;GestureDescription.StrokeDescription continued;
        Track(GestureDescription.StrokeDescription stroke,PaneGeometry geometry){
            canonical=new Path(stroke.getPath());screen=geometry.canonicalToScreen(canonical);measure=new PathMeasure(screen,false);pathLength=measure.getLength();
            start=stroke.getStartTime();duration=stroke.getDuration();delay=start;
            if(start<0||duration<=0||start>Long.MAX_VALUE-duration)throw new IllegalArgumentException("stroke timing");
            RectF bounds=new RectF();screen.computeBounds(bounds,true);float[] point={bounds.left,bounds.top};measure.getPosTan(0,point,null);x=point[0];y=point[1];
        }
    }
    private static final class Update {
        final Track track;final long progress,delay;final GestureDescription.StrokeDescription continued,previousContinued;final float x,y;
        Update(Track t,long p,long d,GestureDescription.StrokeDescription s,float x,float y){track=t;progress=p;delay=d;continued=s;previousContinued=t.continued;this.x=x;this.y=y;}
        void commit(boolean dispatched){track.progress=progress;track.delay=delay;track.continued=dispatched?continued:previousContinued;track.x=x;track.y=y;}
    }
    private static final class Batch {
        final long id=BATCH_IDS.incrementAndGet(),duration;final GestureDescription.Builder builder=new GestureDescription.Builder();
        final List<Update> updates=new ArrayList<>();final List<Request> sources=new ArrayList<>(),releases=new ArrayList<>();
        int count;long finishAt;boolean cleanupOnly=true,physicalReported,hasEvents;GestureDescription gesture;Runnable watchdog;
        Batch(long duration){this.duration=duration;}
        void add(GestureDescription.StrokeDescription stroke){add(stroke,true);}
        void add(GestureDescription.StrokeDescription stroke,boolean events){if(count>=limit())throw new IllegalStateException("stroke cap");builder.addStroke(stroke);count++;hasEvents|=events;}
        void source(Request request){if(!sources.contains(request))sources.add(request);cleanupOnly=false;}
    }
    private static final class Flight {
        final List<Request> requests;long elapsed;Batch batch;boolean aborted;
        Flight(List<Request> source){requests=new ArrayList<>(source);}
    }
}

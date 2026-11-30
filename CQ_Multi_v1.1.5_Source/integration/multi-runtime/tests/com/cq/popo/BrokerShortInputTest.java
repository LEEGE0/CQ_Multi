package com.cq.popo;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;
import android.graphics.Path;
import android.graphics.Rect;
import android.os.Handler;
import android.os.SystemClock;

/** Exercises the production broker at its Android dispatch boundary. */
public final class BrokerShortInputTest {
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static final class Fixture {
        final Handler handler;final MultiService host;final MultiGestureBroker broker;final PopoService a,b;
        Fixture(){
            Handler.reset();handler=new Handler();host=new MultiService();host.completeAtDuration=true;
            broker=new MultiGestureBroker(host,handler);
            a=new PopoService(new PaneGeometry(new Rect(0,0,1000,600)),1);
            b=new PopoService(new PaneGeometry(new Rect(1000,0,2000,600)),2);
        }
    }
    static GestureDescription source(long duration,boolean swipe){
        Path path=new Path();path.moveTo(200,300);if(swipe)path.lineTo(800,300);
        return new GestureDescription.Builder().addStroke(new GestureDescription.StrokeDescription(path,0,duration)).build();
    }
    static int pane(GestureDescription.StrokeDescription stroke){return stroke.getPath().points.get(0)[0]<1000?1:2;}
    static boolean simultaneousPanes(GestureDescription gesture){
        for(int i=0;i<gesture.getStrokeCount();i++)for(int j=i+1;j<gesture.getStrokeCount();j++){
            GestureDescription.StrokeDescription a=gesture.getStroke(i),b=gesture.getStroke(j);
            if(pane(a)!=pane(b)&&Math.max(a.getStartTime(),b.getStartTime())<
                    Math.min(a.getStartTime()+a.getDuration(),b.getStartTime()+b.getDuration()))return true;
        }
        return false;
    }
    static int sharedBatches(Fixture fixture){int shared=0;for(GestureDescription g:fixture.host.sent)if(simultaneousPanes(g))shared++;return shared;}
    static int starts(Fixture fixture,int slot){
        int count=0;for(GestureDescription g:fixture.host.sent)for(int i=0;i<g.getStrokeCount();i++){
            GestureDescription.StrokeDescription stroke=g.getStroke(i);if(pane(stroke)==slot&&stroke.continuedFrom==0)count++;
        }
        return count;
    }
    static final class Result extends AccessibilityService.GestureResultCallback {
        int accepted,completed,cancelled;
        @Override public void onCompleted(GestureDescription gesture){completed++;}
        @Override public void onCancelled(GestureDescription gesture){cancelled++;}
    }
    static void queue(Fixture f,PopoService pane,long duration,boolean swipe,Result result){
        check(f.broker.submit(pane,source(duration,swipe),result,f.handler,()->result.accepted++,()->true,false),"one-shot source queued");
    }
    static void originalSourcePreserved(Fixture f,int slot,long duration,boolean swipe){
        long total=0,down=-1,up=-1;int batchIndex=0;float[] first=null,last=null;
        for(GestureDescription gesture:f.host.sent){
            long dispatchedAt=f.host.sentAt.get(batchIndex++);
            check(gesture.getStrokeCount()>0&&gesture.getStrokeCount()<=10,"each physical gesture respects the Android stroke cap");
            for(int i=0;i<gesture.getStrokeCount();i++){
                GestureDescription.StrokeDescription stroke=gesture.getStroke(i);
                check(stroke.getDuration()>0,"no zero-length physical stroke");
                if(pane(stroke)!=slot)continue;
                total+=stroke.getDuration();
                if(stroke.continuedFrom==0)down=dispatchedAt+stroke.getStartTime();
                if(!stroke.willContinue())up=dispatchedAt+stroke.getStartTime()+stroke.getDuration();
                if(first==null)first=stroke.getPath().points.get(0);
                last=stroke.getPath().points.get(stroke.getPath().points.size()-1);
            }
        }
        check(starts(f,slot)==1,"one original DOWN per source; all later segments continue that contact");
        check(swipe?total==duration:up-down==duration&&total<=duration,"continuations preserve the original movement duration or actual stationary DOWN-to-UP duration; wanted="+duration+" actual="+(swipe?total:up-down));
        PaneGeometry geometry=slot==1?f.a.geometry():f.b.geometry();
        check(Math.abs(first[0]-geometry.screenX(200))<.001f&&Math.abs(first[1]-geometry.screenY(300))<.001f,"original source start retained");
        check(Math.abs(last[0]-geometry.screenX(swipe?800:200))<.001f&&Math.abs(last[1]-geometry.screenY(300))<.001f,"original source endpoint retained");
    }
    static void mixedOneShotsPreserveContacts(){
        // duration/drag pairs: short tap, long press, and scrolling swipe.
        long[][] cases={{90,0,90,0,0},{90,0,90,0,60},{1200,0,90,0,100},{1200,0,90,0,500},
                {520,1,90,0,400},{1200,0,520,1,100},{520,1,520,1,60},{1200,0,1200,0,60}};
        for(long[] sample:cases){
            Fixture f=new Fixture();Result a=new Result(),b=new Result();
            queue(f,f.a,sample[0],sample[1]!=0,a);
            f.handler.postDelayed(()->queue(f,f.b,sample[2],sample[3]!=0,b),sample[4]);
            Handler.runUntil(3000);
            check(sharedBatches(f)>0,"eligible late tap/press/swipe joins a still-live peer inside one physical gesture");
            check(a.accepted==1&&b.accepted==1&&a.completed==1&&b.completed==1&&a.cancelled==0&&b.cancelled==0,"one acceptance and completion per original source");
            originalSourcePreserved(f,1,sample[0],sample[1]!=0);originalSourcePreserved(f,2,sample[2],sample[3]!=0);
            check(f.host.sent.size()<=43,"mixed one-shot inputs have bounded dispatch work");
            check(f.host.held.isEmpty()&&f.host.replacementCancellations==0,"mixed contacts lift without replacement");
            if(sample[4]==0){GestureDescription first=f.host.sent.get(0);check(first.getStroke(0).getStartTime()==0&&first.getStroke(1).getStartTime()==0,"sources queued together start in the same physical sample");}
        }
        System.out.println("PASS short tap/long press/swipe overlap: original paths, durations, and contact counts preserved");
    }
    static void stoppingOneNonrepeatSourceKeepsPeer(){
        Fixture f=new Fixture();Result stopped=new Result(),peer=new Result();
        queue(f,f.a,1200,false,stopped);queue(f,f.b,1200,true,peer);
        f.handler.postDelayed(()->f.broker.cancel(f.a),100);Handler.runUntil(2000);
        check(stopped.accepted==1&&stopped.cancelled==1&&stopped.completed==0,"stopped source cancels once");
        check(peer.accepted==1&&peer.completed==1&&peer.cancelled==0,"peer completes after neighboring STOP");
        originalSourcePreserved(f,2,1200,true);
        check(starts(f,1)==1&&f.host.held.isEmpty()&&f.host.replacementCancellations==0,"STOP releases the original contact without another DOWN");
        check(f.host.sent.size()<=24,"STOP cleanup adds bounded dispatch work");
        System.out.println("PASS nonrepeat peer STOP: isolated cancellation, full peer swipe, all contacts released");
    }
    static void delayedSourceTimeDoesNotDispatchEmptyGestures(){
        Fixture f=new Fixture();Result result=new Result();long[] acceptedAt={-1};Path path=new Path();path.moveTo(200,300);
        GestureDescription delayed=new GestureDescription.Builder().addStroke(new GestureDescription.StrokeDescription(path,1000,20)).build();
        check(f.broker.submit(f.a,delayed,result,f.handler,()->{result.accepted++;acceptedAt[0]=SystemClock.uptimeMillis();},()->true,false),"delayed source queued");
        Handler.runUntil(2000);
        check(f.host.sent.size()==1,"contact-free source-time slices cannot emit empty physical gestures");
        GestureDescription.StrokeDescription stroke=f.host.sent.get(0).getStroke(0);
        check(acceptedAt[0]+stroke.getStartTime()==1008&&stroke.getDuration()==20,"delayed stroke retains its original start and duration after initial coalescing");
        check(result.accepted==1&&result.completed==1&&result.cancelled==0&&f.host.held.isEmpty(),"delayed source terminates once without a busy loop");
        System.out.println("PASS delayed source: no empty physical dispatch or unbounded scheduling loop");
    }
    static void shortPeerCannotSkipDelayedSourceTime(){
        Fixture f=new Fixture();Result a=new Result(),b=new Result();long[] acceptedAt={-1};
        queue(f,f.a,20,false,a);Path path=new Path();path.moveTo(200,300);
        GestureDescription delayed=new GestureDescription.Builder().addStroke(new GestureDescription.StrokeDescription(path,100,20)).build();
        check(f.broker.submit(f.b,delayed,b,f.handler,()->{b.accepted++;acceptedAt[0]=SystemClock.uptimeMillis();},()->true,false),"delayed peer queued beside a shorter contact");
        Handler.runUntil(1000);long contact=-1;
        for(GestureDescription gesture:f.host.sent)for(int i=0;i<gesture.getStrokeCount();i++){
            GestureDescription.StrokeDescription stroke=gesture.getStroke(i);if(pane(stroke)==2&&stroke.continuedFrom==0)contact=acceptedAt[0]+stroke.getStartTime();
        }
        check(contact==108,"a20ms peer cannot skip the contact-free tail before the delayed100ms source; wanted108 got"+contact);
        check(a.accepted==1&&b.accepted==1&&a.completed==1&&b.completed==1&&a.cancelled==0&&b.cancelled==0,"both unequal-timing sources complete once");
        originalSourcePreserved(f,1,20,false);originalSourcePreserved(f,2,20,false);
        check(f.host.sent.size()==2&&f.host.held.isEmpty(),"contact-free tail waits without an empty gesture or leaked pointer");
        System.out.println("PASS unequal source timing: short peer cannot advance a delayed contact early");
    }
    static void contactFreeTailHandlesStopAndDuplicateCallbacks(){
        for(boolean stop:new boolean[]{false,true}){
            Fixture f=new Fixture();Result a=new Result(),b=new Result();queue(f,f.a,20,false,a);
            Path path=new Path();path.moveTo(200,300);
            GestureDescription delayed=new GestureDescription.Builder().addStroke(new GestureDescription.StrokeDescription(path,100,20)).build();
            check(f.broker.submit(f.b,delayed,b,f.handler,()->b.accepted++,()->true,false),"delayed source queued for tail cancellation check");
            f.handler.postDelayed(()->{f.host.complete(0);f.host.cancel(0);},30);
            if(stop)f.handler.postDelayed(()->f.broker.cancel(f.b),40);
            Handler.runUntil(2000);
            check(a.accepted==1&&a.completed==1&&a.cancelled==0,"late duplicate platform results cannot reverse the first physical completion");
            check(b.accepted==(stop?0:1)&&b.completed==(stop?0:1)&&b.cancelled==(stop?1:0),"STOP during the contact-free tail cancels only its delayed source");
            check(f.host.sent.size()==(stop?1:2)&&f.host.held.isEmpty(),"deferred completion and watchdog cannot resurrect stopped or finished input");
        }
        System.out.println("PASS contact-free tail: peer STOP, duplicate results, and watchdog remain isolated");
    }
    static final class Clock {
        final Fixture fixture;final PopoService pane;boolean running=true,busy;long deadline;
        int submitted,accepted,completed,cancelled;
        Clock(Fixture fixture,PopoService pane,long start){this.fixture=fixture;this.pane=pane;fixture.handler.postDelayed(this::send,start);}
        void send(){
            if(!running||busy)return;busy=true;submitted++;
            check(fixture.broker.submit(pane,source(90,false),new AccessibilityService.GestureResultCallback(){
                @Override public void onCompleted(GestureDescription gesture){finish(true);}
                @Override public void onCancelled(GestureDescription gesture){finish(false);}
            },fixture.handler,()->{accepted++;deadline=SystemClock.uptimeMillis()+120;},()->running&&busy,false),"short source queued");
        }
        void finish(boolean success){
            check(busy,"one terminal callback per short source");busy=false;
            if(success)completed++;else cancelled++;
            if(running)fixture.handler.postDelayed(this::send,Math.max(0,deadline-SystemClock.uptimeMillis()));
        }
        void stop(){running=false;fixture.broker.cancel(pane);}
    }
    static void staggeredNonrepeatTapsOverlap(){
        Fixture f=new Fixture();Clock a=new Clock(f,f.a,0),b=new Clock(f,f.b,60);
        Handler.runUntil(1000);int shared=sharedBatches(f),physical=f.host.sent.size();
        check(shared>=5,"60ms-staggered nonrepeat90ms taps must overlap inside shared physical gestures; shared="+shared+" total="+f.host.sent.size());
        check(a.completed>=6&&b.completed>=6,"both short-input clocks retain their cadence");
        check(a.cancelled==0&&b.cancelled==0,"alignment cannot cancel live sources");
        check(starts(f,1)==a.accepted&&starts(f,2)==b.accepted,"continuations cannot create extra taps");
        check(f.host.sent.size()<=36,"one second of short input has bounded physical dispatch work");
        a.stop();b.stop();Handler.runUntil(2000);
        check(a.submitted==a.completed+a.cancelled&&b.submitted==b.completed+b.cancelled,"every queued source ends once, including a stopped source not yet accepted");
        check(f.host.held.isEmpty()&&f.host.replacementCancellations==0,"stopping clocks releases every contact without replacement");
        System.out.println("PASS staggered nonrepeat taps: "+shared+" simultaneous physical batches of "+physical+" in1000ms, accepted="+a.accepted+"/"+b.accepted);
    }
    public static void main(String[] args){staggeredNonrepeatTapsOverlap();mixedOneShotsPreserveContacts();stoppingOneNonrepeatSourceKeepsPeer();delayedSourceTimeDoesNotDispatchEmptyGestures();shortPeerCannotSkipDelayedSourceTime();contactFreeTailHandlesStopAndDuplicateCallbacks();}
}

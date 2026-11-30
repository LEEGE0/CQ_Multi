package com.cq.duel;
import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;
import android.graphics.Path;
import android.os.Handler;
import android.os.SystemClock;
import com.cq.popo.PopoService;
import com.cq.duel.core.Coordinates;
import com.cq.duel.core.TapTarget;

/** Independent A/B clicks on a dedicated scheduler, with one Android request in flight. */
public final class TouchController {
    public interface Guard { boolean allowed(); }
    public interface Monitor { void event(String message); }
    public interface Entropy { int nextInt(int bound); }
    private static final long PRESS_MS=35,CANCEL_RETRY_MS=20,WATCHDOG_MS=1500,REPEAT_WATCHDOG_MS=2600;
    private final PopoService service;
    private final Handler handler;
    private final Guard actionGuard,combatGuard;
    private final Monitor monitor;
    private final Entropy entropy;
    private boolean combat,busy;
    private int width,height,epoch,ax,ay,bx,by,intervalMs;
    private long requestId,nextCombatAt;
    private Runnable watchdog;
    private Runnable pendingAction;
    private Guard pendingGuard;
    private boolean pendingDuringCombat;
    private long pendingActionAt;
    private long actionSerial;
    public TouchController(PopoService s,Handler h,Guard g){this(s,h,g,g,null);}
    public TouchController(PopoService s,Handler h,Guard actions,Guard battle){this(s,h,actions,battle,null);}
    public TouchController(PopoService s,Handler h,Guard actions,Guard battle,Monitor m){this(s,h,actions,battle,m,new java.util.Random()::nextInt);}
    public TouchController(PopoService s,Handler h,Guard actions,Guard battle,Monitor m,Entropy e){service=s;handler=h;actionGuard=actions;combatGuard=battle;monitor=m;entropy=e;}
    public synchronized void configure(Config c,int w,int h){
        if(width!=w||height!=h)stopLocked();
        boolean changed=ax!=c.ax||ay!=c.ay||bx!=c.bx||by!=c.by||intervalMs!=Math.max(80,c.intervalMs)||width!=w||height!=h;
        ax=c.ax;ay=c.ay;bx=c.bx;by=c.by;intervalMs=Math.max(80,c.intervalMs);width=w;height=h;
        if(changed)trace("geometry="+w+"x"+h+" A="+ax+","+ay+" B="+bx+","+by+" interval="+intervalMs);
    }
    public synchronized void combat(boolean value){
        if(combat==value)return;
        if(!value){stopLocked();return;}
        clearPending();combat=true;epoch++;nextCombatAt=SystemClock.uptimeMillis();trace("combat-start");scheduleCombat();
    }
    /** Read current intent on the input thread, never apply a stale frame's boolean. */
    public void refreshCombat(){refreshCombat(null);}
    public void refreshCombat(final Runnable afterRefresh){handler.post(()->{synchronized(TouchController.this){
        combat(combatGuard.allowed());if(afterRefresh!=null)afterRefresh.run();
    }});}
    public synchronized void stop(){stopLocked();}
    private void stopLocked(){
        combat=false;busy=false;epoch++;requestId++;handler.removeCallbacks(loop);clearPending();clearWatchdog();trace("combat-stop");
    }
    private void clearPending(){actionSerial++;if(pendingAction!=null){handler.removeCallbacks(pendingAction);pendingAction=null;}pendingGuard=null;}
    private void clearWatchdog(){if(watchdog!=null){handler.removeCallbacks(watchdog);watchdog=null;}}
    private void scheduleCombat(){
        handler.removeCallbacks(loop);
        if(combat&&!busy)handler.postDelayed(loop,Math.max(0,nextCombatAt-SystemClock.uptimeMillis()));
    }
    private final Runnable loop=new Runnable(){public void run(){synchronized(TouchController.this){
        if(!combat)return;
        if(!combatGuard.allowed()){stopLocked();return;}
        if(busy)return;
        long now=SystemClock.uptimeMillis();
        if(now<nextCombatAt){scheduleCombat();return;}
        Coordinates.Point a=Coordinates.referencePoint(width,height,ax,ay);
        Coordinates.Point b=Coordinates.referencePoint(width,height,bx,by);
        nextCombatAt=now+intervalMs;
        send(new Coordinates.Point[]{a,b},true,null,null,()->true);
        // Completion schedules the next deadline. A delayed Android injection
        // cannot be cancelled by another ordinary timer tick from this app.
        if(combat&&!busy)scheduleCombat();
    }}};
    public void menu(final float x,final float y){menu(x,y,null,()->true);}
    /** onAccepted runs only after Android accepts this menu request, before completion. */
    public void menu(final float x,final float y,final Runnable onAccepted){menu(x,y,onAccepted,()->true);}
    public void menu(final float x,final float y,final Runnable onAccepted,final Guard current){
        if(!finite(x)||!finite(y))return;menu(TapTarget.point(x,y),onAccepted,current);
    }
    public synchronized void menu(final TapTarget target,final Runnable onAccepted,final Guard current){
        menu(target,onAccepted,null,current);
    }
    /** Completion runs once, only after successful delivery of this still-current menu gesture. */
    public synchronized void menu(final TapTarget target,final Runnable onAccepted,final Runnable onCompleted,final Guard current){
        menu(target,onAccepted,onCompleted,current,current);
    }
    /** A dispatched START may have a different release guard during its scene transition. */
    public synchronized void menu(final TapTarget target,final Runnable onAccepted,final Runnable onCompleted,final Guard current,final Guard completedCurrent){
        if(target==null||width<=0||height<=0||!target.inside(1170,540))return;
        queueAction(target.scale(width/1170f,height/540f),onAccepted,onCompleted,current,completedCurrent,false);
    }
    /** A verified still-visible START may be retried between A/B pairs, never over one. */
    public synchronized void menuDuringCombat(final TapTarget target,final Runnable onCompleted,final Guard current,final Guard completedCurrent){
        if(target==null||width<=0||height<=0||!target.inside(1170,540))return;
        queueAction(target.scale(width/1170f,height/540f),null,onCompleted,current,completedCurrent,true);
    }
    public void absolute(final float x,final float y){absolute(x,y,()->true);}
    public void absolute(final float x,final float y,final Guard current){
        if(!finite(x)||!finite(y))return;absolute(TapTarget.point(x,y),current);
    }
    public synchronized void absolute(final TapTarget target,final Guard current){queueAction(target,null,null,current,current,false);}
    private void queueAction(final TapTarget target,final Runnable onAccepted,final Runnable onCompleted,final Guard current,final Guard completedCurrent,final boolean duringCombat){
        if(pendingAction!=null&&pendingGuard!=null&&!pendingGuard.allowed())clearPending();
        if(target==null||!target.inside(width,height)||(!duringCombat&&(combat||busy))||duringCombat&&!combat||pendingAction!=null||!actionGuard.allowed()||!current.allowed())return;
        final int wantedEpoch=epoch;
        final long serial=++actionSerial;
        final int delay=200+entropy.nextInt(601);
        final Coordinates.Point sampled=target.isPoint()?new Coordinates.Point(target.left,target.top):
            new Coordinates.Point(sampleCoordinate(target.left,target.right),sampleCoordinate(target.top,target.bottom));
        pendingAction=()->{synchronized(TouchController.this){
            if(serial!=actionSerial||pendingAction==null)return;
            if(wantedEpoch!=epoch||!actionGuard.allowed()||!current.allowed()||duringCombat&&!combat||!duringCombat&&combat
                ||sampled.x<0||sampled.x>=width||sampled.y<0||sampled.y>=height){pendingAction=null;pendingGuard=null;return;}
            // A retry shares the existing input clock. Do not replace an Android
            // gesture that is still being delivered or awaiting its callback.
            if(busy){
                if(duringCombat)handler.postDelayed(pendingAction,CANCEL_RETRY_MS);
                else{pendingAction=null;pendingGuard=null;}
                return;
            }
            pendingAction=null;pendingGuard=null;
            send(new Coordinates.Point[]{sampled},false,onAccepted,onCompleted==null?null:()->{if(completedCurrent.allowed())onCompleted.run();},current);
            if(duringCombat&&combat&&!busy)scheduleCombat();
        }};
        pendingGuard=current;pendingDuringCombat=duringCombat;pendingActionAt=SystemClock.uptimeMillis()+delay;
        trace("action queued delay="+delay+" target="+sampled.x+","+sampled.y);
        handler.postDelayed(pendingAction,delay);
    }
    private float sampleCoordinate(float from,float to){
        int first=(int)Math.ceil(from),end=(int)Math.ceil(to);
        return end>first?first+entropy.nextInt(end-first):Math.max(from,Math.min((from+to)/2f,Math.nextAfter(to,Double.NEGATIVE_INFINITY)));
    }
    private static boolean finite(float x){return !Float.isNaN(x)&&!Float.isInfinite(x);}
    private void send(Coordinates.Point[] points,final boolean repeat,final Runnable onAccepted,final Runnable onCompleted,final Guard current){
        if(!(repeat?combatGuard:actionGuard).allowed()){if(repeat)stopLocked();return;}
        GestureDescription.Builder builder=new GestureDescription.Builder();
        for(int i=0;i<points.length;i++){
            Coordinates.Point p=points[i];Path path=new Path();path.moveTo(p.x,p.y);
            // Complete the goddess DOWN/UP before the block DOWN/UP. They must
            // not become POINTER_DOWN/POINTER_UP of one two-finger gesture.
            builder.addStroke(new GestureDescription.StrokeDescription(path,repeat?i*Math.min(60,intervalMs/2):0,PRESS_MS));
        }
        busy=true;final long id=++requestId;final int issuedEpoch=epoch;
        AccessibilityService.GestureResultCallback callback=new AccessibilityService.GestureResultCallback(){
            private void done(boolean cancelled){synchronized(TouchController.this){
                if(id!=requestId||!busy)return;
                busy=false;clearWatchdog();trace((cancelled?"cancelled ":"completed ")+id);
                if(!cancelled&&issuedEpoch==epoch&&onCompleted!=null)onCompleted.run();
                if(combat){
                    if(cancelled)nextCombatAt=SystemClock.uptimeMillis()+CANCEL_RETRY_MS;
                    if(pendingAction!=null&&pendingDuringCombat&&SystemClock.uptimeMillis()>=pendingActionAt){
                        handler.removeCallbacks(pendingAction);handler.post(pendingAction);
                    }
                    scheduleCombat();
                }
            }}
            @Override public void onCompleted(GestureDescription g){done(false);}
            @Override public void onCancelled(GestureDescription g){done(true);}
        };
        // A queued request is busy locally, but is not proof of physical input.
        // The broker evaluates this guard immediately before Android dispatch.
        Guard dispatchCurrent=()->{synchronized(TouchController.this){
            return issuedEpoch==epoch&&id==requestId&&busy&&current.allowed()&&
                (repeat?combat&&combatGuard.allowed():actionGuard.allowed());
        }};
        Runnable actualAccepted=()->{synchronized(TouchController.this){
            if(issuedEpoch!=epoch||id!=requestId||!busy)return;
            trace((repeat?"pair ":"menu ")+id+" accepted");
            if(repeat)nextCombatAt=SystemClock.uptimeMillis()+intervalMs;
            watchdog=()->{synchronized(TouchController.this){
                if(id!=requestId||!busy)return;
                busy=false;requestId++;watchdog=null;trace("callback-timeout "+id);
                if(combat){
                    nextCombatAt=SystemClock.uptimeMillis();
                    if(pendingAction!=null&&pendingDuringCombat&&SystemClock.uptimeMillis()>=pendingActionAt){
                        handler.removeCallbacks(pendingAction);handler.post(pendingAction);
                    }
                    scheduleCombat();
                }
            }};
            handler.postDelayed(watchdog,repeat?REPEAT_WATCHDOG_MS:WATCHDOG_MS);
            if(onAccepted!=null)onAccepted.run();
        }};
        boolean queued=false;
        try{queued=service.submitGesture(builder.build(),callback,handler,actualAccepted,dispatchCurrent,repeat);}
        catch(RuntimeException ex){trace("dispatch-exception "+ex.getClass().getSimpleName());}
        if(!queued&&id==requestId){busy=false;clearWatchdog();trace("rejected "+id);}
    }

    private void trace(String message){if(monitor!=null)try{monitor.event(SystemClock.uptimeMillis()+" "+message);}catch(RuntimeException ignored){}}
}

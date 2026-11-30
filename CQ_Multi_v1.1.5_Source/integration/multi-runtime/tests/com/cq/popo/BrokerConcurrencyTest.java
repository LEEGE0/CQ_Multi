package com.cq.popo;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;
import android.graphics.Path;
import android.graphics.Rect;
import android.os.Handler;
import android.os.SystemClock;

/** Live one-request-at-a-time clients, rather than two prefilled broker queues. */
public final class BrokerConcurrencyTest {
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static GestureDescription pair(){
        Path a=new Path();a.moveTo(200,300);Path b=new Path();b.moveTo(800,400);
        return new GestureDescription.Builder()
                .addStroke(new GestureDescription.StrokeDescription(a,0,35))
                .addStroke(new GestureDescription.StrokeDescription(b,60,35)).build();
    }
    static final class Fixture {
        final Handler handler;final MultiService host;final MultiGestureBroker broker;final PopoService a,b;
        Fixture(){
            Handler.reset();handler=new Handler();host=new MultiService();host.completeAtDuration=true;
            broker=new MultiGestureBroker(host,handler);
            a=new PopoService(new PaneGeometry(new Rect(0,0,1000,600)),1);
            b=new PopoService(new PaneGeometry(new Rect(1000,0,2000,600)),2);
        }
    }
    /** Matches TouchController's busy flag and 120ms deadline measured at real acceptance. */
    static final class Clock {
        final Fixture fixture;final PopoService pane;boolean running=true,busy;long deadline;
        int accepted,completed,cancelled;
        Clock(Fixture fixture,PopoService pane,long start){this.fixture=fixture;this.pane=pane;fixture.handler.postDelayed(this::send,start);}
        void send(){
            if(!running||busy)return;
            busy=true;
            check(fixture.broker.submit(pane,pair(),new AccessibilityService.GestureResultCallback(){
                @Override public void onCompleted(GestureDescription g){finish(true);}
                @Override public void onCancelled(GestureDescription g){finish(false);}
            },fixture.handler,()->{accepted++;deadline=SystemClock.uptimeMillis()+120;},()->running&&busy,true),"live source queued");
        }
        void finish(boolean success){
            check(busy,"source callback delivered once");busy=false;
            if(success)completed++;else cancelled++;
            if(running)fixture.handler.postDelayed(this::send,Math.max(0,deadline-SystemClock.uptimeMillis()));
        }
        void stop(){running=false;fixture.broker.cancel(pane);}
    }
    static boolean bothPanes(GestureDescription gesture){
        boolean a=false,b=false;
        for(int i=0;i<gesture.getStrokeCount();i++){
            float x=gesture.getStroke(i).getPath().points.get(0)[0];a|=x<1000;b|=x>=1000;
        }
        return a&&b;
    }
    static void staggeredLiveClocksSharePhysicalBatches(long peerStart){
        Fixture f=new Fixture();Clock a=new Clock(f,f.a,0),b=new Clock(f,f.b,peerStart);
        Handler.runUntil(1000);
        int shared=0;for(GestureDescription gesture:f.host.sent)if(bothPanes(gesture))shared++;
        check(shared>=5,"independent live clocks must converge to shared A/B batches; shared="+shared+" total="+f.host.sent.size());
        check(a.completed>=6&&b.completed>=6,"both panes retain their live combat cadence");
        check(a.cancelled==0&&b.cancelled==0,"alignment cannot cancel either source");
        check(f.host.replacementCancellations==0,"alignment cannot replace a held contact");
        System.out.println("PASS staggered live A/B clocks ("+peerStart+"ms): "+shared+" shared physical batches, pane completions="+a.completed+"/"+b.completed);
    }
    static GestureDescription drag(int pointers,long duration){
        GestureDescription.Builder gesture=new GestureDescription.Builder();
        for(int i=0;i<pointers;i++){
            Path path=new Path();path.moveTo(200+i*20,300);path.lineTo(800+i*20,300);
            gesture.addStroke(new GestureDescription.StrokeDescription(path,0,duration));
        }
        return gesture.build();
    }
    static final class Result extends AccessibilityService.GestureResultCallback {
        int completed,cancelled;
        @Override public void onCompleted(GestureDescription gesture){completed++;}
        @Override public void onCancelled(GestureDescription gesture){cancelled++;}
    }
    static void lateFarmDragRetainsCombatThroughEveryChunk(){
        Fixture f=new Fixture();Clock combat=new Clock(f,f.a,0);Result farm=new Result();
        f.handler.postDelayed(()->check(f.broker.submit(f.b,drag(1,1200),farm,f.handler,null,()->true,false),"late farm drag queued"),60);
        Handler.runUntil(1320);
        long duration=0;
        for(int i=1;i<=4;i++){
            GestureDescription gesture=f.host.sent.get(i);
            check(bothPanes(gesture),"late farm chunk "+i+" must keep live A/B input in the peer");
            for(int j=0;j<gesture.getStrokeCount();j++){
                GestureDescription.StrokeDescription stroke=gesture.getStroke(j);
                if(stroke.getPath().points.get(0)[0]>=1000)duration+=stroke.getDuration();
            }
        }
        check(duration==1200&&farm.completed==1&&farm.cancelled==0,"all four chunks preserve the original farm drag");
        check(combat.completed>=1&&combat.cancelled==0&&f.host.replacementCancellations==0,"combat remains independently owned during the farm drag");
        System.out.println("PASS late farm drag: full 1200ms continuation with live combat in every chunk");
    }
    static void stoppingSharedPeerLeavesCombatClockRunning(){
        Fixture f=new Fixture();Clock a=new Clock(f,f.a,0),b=new Clock(f,f.b,60);
        Handler.runUntil(150);check(bothPanes(f.host.sent.get(1)),"peer joins current live clock");
        b.stop();Handler.runUntil(150);int acceptedBeforeStop=b.accepted;
        Handler.runUntil(1000);
        check(b.cancelled==1&&b.accepted==acceptedBeforeStop,"stopped peer cannot silently repeat or receive another callback");
        check(a.completed>=6&&a.cancelled==0,"remaining pane continues after peer stop");
        System.out.println("PASS shared peer stop: stopped source cancels once, other live clock continues");
    }
    static void restartingOnePaneCannotOverflowPeerCleanup(){
        Fixture f=new Fixture();f.host.completeAtDuration=false;Result a=new Result(),b=new Result(),nextA=new Result();
        check(f.broker.submit(f.a,drag(5,1200),a,f.handler,null,()->true,false),"first pane five-pointer drag queued");
        check(f.broker.submit(f.b,drag(5,1200),b,f.handler,null,()->true,false),"peer five-pointer drag queued");
        Handler.runUntil(8);f.broker.cancel(f.a);
        check(f.broker.submit(f.a,drag(5,520),nextA,f.handler,null,()->true,false),"restarted pane queued");
        f.host.complete(0);Handler.runUntil(8);
        check(b.cancelled==0,"restarted pane must reserve cleanup stroke capacity before joining, without cancelling peer");
        f.host.complete(1);Handler.runUntil(8);
        check(bothPanes(f.host.sent.get(2)),"restarted pane joins once old contacts have lifted");
        for(int i=2;i<f.host.sent.size();i++){f.host.complete(i);Handler.runUntil(8);}
        check(a.cancelled==1&&b.completed==1&&b.cancelled==0&&nextA.completed==1,"stop/restart preserves the peer and both current completions");
        check(f.host.held.isEmpty()&&f.host.replacementCancellations==0,"all tracked contacts lift without replacement");
        System.out.println("PASS pane restart at Android stroke cap: release reservation preserves the peer");
    }
    public static void main(String[] args){
        staggeredLiveClocksSharePhysicalBatches(10);staggeredLiveClocksSharePhysicalBatches(60);staggeredLiveClocksSharePhysicalBatches(100);
        lateFarmDragRetainsCombatThroughEveryChunk();stoppingSharedPeerLeavesCombatClockRunning();restartingOnePaneCannotOverflowPeerCleanup();
    }
}

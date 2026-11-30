package com.cq.popo;
import android.accessibilityservice.GestureDescription;
import android.os.SystemClock;
import com.cq.popo.core.Action;

/** Deterministic failure injection at Android's dispatch/result callback boundary. */
public final class TownGestureRuntimeTest {
    private static int assertions;
    private static void check(boolean value,String message){assertions++;if(!value)throw new AssertionError(message);}
    private static PopoService service(){SystemClock.set(10000);return new PopoService();}
    private static Action request(PopoService s,PopoTownGesture town,boolean left){
        Action a=Action.town(left);
        if(left)s.controller.leftSearchDrags++;else s.controller.rightSearchDrags++;
        check(town.onAction(s.gate.token(),a,s.bounds,768,355),"town action must be consumed");return a;
    }
    private static void missingCallbackRecovers(){
        PopoService s=service();PopoTownGesture town=new PopoTownGesture(s);request(s,town,true);
        check(s.gestures.size()==1,"exactly one swipe dispatched");
        s.handler.runUntil(12199);check(s.schedules==0,"watchdog must wait for stroke plus grace");
        s.handler.runUntil(12200);
        check(s.schedules==1&&s.scheduledDelay==300,"lost result callback must automatically queue fresh capture");
        check(s.controller.leftSearchDrags==0&&s.controller.cancellations==1,"lost swipe must not consume left search count");
        request(s,town,true);check(s.gestures.size()==2,"next town frame retries without resume button");
        s.callbacks.get(0).onCompleted(s.gestures.get(0));
        check(s.schedules==1&&s.controller.cancellations==1,"late old result cannot finish or rollback successor");
        s.callbacks.get(1).onCompleted(s.gestures.get(1));
        check(s.schedules==2&&s.scheduledDelay==1500,"successful retry preserves original post-swipe delay");
        check(s.controller.leftSearchDrags==1,"one completed scan is counted");
    }
    private static void rejectedCancelledAndThrownRecover(){
        for(int failure=0;failure<3;failure++){
            PopoService s=service();s.reject=failure==0;s.throwDispatch=failure==2;
            PopoTownGesture town=new PopoTownGesture(s);request(s,town,false);
            if(failure==1)s.callbacks.get(0).onCancelled(s.gestures.get(0));
            check(s.schedules==1&&s.scheduledDelay==300,"dispatch failure must resume automatically: "+failure);
            check(s.controller.rightSearchDrags==0&&s.controller.cancellations==1,"failed right scan rolled back: "+failure);
            if(!s.callbacks.isEmpty())s.callbacks.get(0).onCancelled(s.gestures.get(0));
            s.handler.runUntil(14000);check(s.schedules==1&&s.controller.cancellations==1,"failure settles exactly once: "+failure);
        }
    }
    private static void completedOncePreservesGeometry(){
        PopoService s=service();PopoTownGesture town=new PopoTownGesture(s);request(s,town,true);
        GestureDescription.StrokeDescription stroke=s.gestures.get(0).strokes.get(0);
        check(stroke.duration==1200&&stroke.start==0,"original town stroke duration preserved");
        check(stroke.path.x==808&&stroke.path.y==365,"town start mapped into game viewport");
        check(Math.abs(stroke.path.x2-1314.88f)<.01f&&stroke.path.y2==365,"original town end mapped into game viewport");
        s.callbacks.get(0).onCompleted(s.gestures.get(0));
        s.callbacks.get(0).onCancelled(s.gestures.get(0));s.handler.runUntil(14000);
        check(s.schedules==1&&s.scheduledDelay==1500,"completion schedules once with original delay");
        check(s.controller.leftSearchDrags==1&&s.controller.cancellations==0,"completed gesture is not rolled back");
    }
    private static void guardRejectionsResume(){
        for(int guard=0;guard<4;guard++){
            PopoService s=service();PopoTownGesture town=new PopoTownGesture(s);
            if(guard==0)s.foreground="settings";
            if(guard==1)s.power.interactive=false;
            if(guard==2)s.lock.locked=true;
            if(guard==3)s.bounds.right=0;
            request(s,town,true);
            check(s.gestures.isEmpty(),"guard blocks town dispatch: "+guard);
            check(s.schedules==1&&s.controller.leftSearchDrags==0,"guard schedules fresh capture and undoes scan: "+guard);
        }
    }
    private static void staleGenerationAndResetCannotResume(){
        PopoService s=service();PopoTownGesture town=new PopoTownGesture(s);request(s,town,true);
        town.reset();check(s.controller.leftSearchDrags==0,"reset rolls back outstanding scan");
        s.gate.restart();s.controller.leftSearchDrags=7;
        s.callbacks.get(0).onCompleted(s.gestures.get(0));s.handler.runUntil(14000);
        check(s.schedules==0&&s.controller.leftSearchDrags==7,"reset result cannot affect new session");
        request(s,town,false);s.gate.restart();s.controller.rightSearchDrags=6;s.handler.runUntil(16200);
        check(s.schedules==0&&s.controller.rightSearchDrags==6,"stale timeout cannot rollback or schedule new generation");
    }
    private static void newSessionReplacesOldPending(){
        PopoService s=service();PopoTownGesture town=new PopoTownGesture(s);request(s,town,true);
        s.gate.restart();s.controller.leftSearchDrags=0;
        request(s,town,false);
        check(s.gestures.size()==2,"new session must not be swallowed by previous session pending swipe");
        check(s.controller.rightSearchDrags==1,"new session scan remains pending");
        s.callbacks.get(1).onCompleted(s.gestures.get(1));
        s.callbacks.get(0).onCancelled(s.gestures.get(0));
        check(s.schedules==1&&s.controller.rightSearchDrags==1,"old result cannot interfere with replacement");
    }
    private static void nonTownActionPassesThrough(){
        PopoService s=service();PopoTownGesture town=new PopoTownGesture(s);
        check(!town.onAction(s.gate.token(),new Action("rail",20,20,60,20),s.bounds,768,355),"farm rail swipe remains on original pipeline");
        check(s.gestures.isEmpty()&&s.schedules==0,"town adapter leaves ordinary actions untouched");
    }
    public static void main(String[] args){
        missingCallbackRecovers();rejectedCancelledAndThrownRecover();completedOncePreservesGeometry();
        guardRejectionsResume();staleGenerationAndResetCannotResume();newSessionReplacesOldPending();nonTownActionPassesThrough();
        System.out.println("TownGestureRuntimeTest: "+assertions+" assertions passed");
    }
}

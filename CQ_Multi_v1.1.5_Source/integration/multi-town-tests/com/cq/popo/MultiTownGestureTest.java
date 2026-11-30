package com.cq.popo;
import android.accessibilityservice.GestureDescription;
import android.graphics.Rect;
import android.os.SystemClock;
import com.cq.popo.core.Action;
import com.cq.popo.core.Observation;

/** Real production adapter driven through delayed broker-boundary admission. */
public final class MultiTownGestureTest {
    private static int assertions;
    private static void check(boolean value,String message){assertions++;if(!value)throw new AssertionError(message);}
    private static PopoService service(){SystemClock.set(10000);return new PopoService();}
    private static Action request(PopoService s,PopoTownGesture town,boolean left){
        Action a=Action.town(left);if(left)s.controller.leftSearchDrags++;else s.controller.rightSearchDrags++;
        check(town.onAction(s.gate.token(),a,s.bounds,768,355),"town action consumed");return a;
    }
    private static void resetDropsQueuedSwipe(){
        PopoService s=service();PopoTownGesture town=new PopoTownGesture(s);request(s,town,true);
        check(s.queued()==1&&s.gestures.isEmpty()&&town.active(),"town waits in shared queue");
        town.reset();check(!town.active()&&s.controller.leftSearchDrags==0,"reset releases pending scan exactly once");
        s.drain();s.handler.runUntil(14000);
        check(s.gestures.isEmpty()&&s.dropped==1,"reset queued swipe must never reach physical dispatch");
        check(s.schedules==0&&s.controller.cancellations==1,"stale queued callback cannot reschedule reset run");
    }
    private static void duelTakeoverRevokesQueuedSwipe(){
        PopoService s=service();PopoTownGesture town=new PopoTownGesture(s);request(s,town,false);
        s.duel=true;s.ownership++;s.controller.rightSearchDrags=7;
        s.drain();s.handler.runUntil(14000);
        check(s.gestures.isEmpty()&&s.dropped==1&&!town.active(),"duel takeover prevents stale town physical input");
        check(s.controller.rightSearchDrags==7&&s.controller.cancellations==0,"stale cancellation does not mutate duel-owned controller");
        check(s.schedules==0,"stale town result cannot schedule duel-owned pane");
    }
    private static void paneAndOwnershipFences(){
        for(int mutation=0;mutation<6;mutation++){
            PopoService s=service();PopoTownGesture town=new PopoTownGesture(s);request(s,town,true);
            if(mutation==0)s.paneGeneration++;
            if(mutation==1)s.ownership++;
            if(mutation==2)s.bounds=new Rect(105,0,1065,540);
            if(mutation==3)s.physical=false;
            if(mutation==4)s.gate.stop();
            if(mutation==5)s.duel=true;
            s.drain();s.handler.runUntil(14000);
            check(s.gestures.isEmpty()&&s.dropped==1,"pre-physical fence: "+mutation);
            check(!town.active(),"dropped swipe releases its pane: "+mutation);
            if(mutation!=3)check(s.controller.cancellations==0,"stale owner cannot rollback counters: "+mutation);
        }
    }
    private static void completionOnceAndCanonicalGeometry(){
        PopoService s=service();PopoTownGesture town=new PopoTownGesture(s);request(s,town,true);s.drain();
        check(s.gestures.size()==1&&town.active(),"accepted swipe remains pending until Android callback");
        GestureDescription.StrokeDescription stroke=s.gestures.get(0).strokes.get(0);
        check(stroke.duration==1200&&stroke.start==0,"original stroke timing retained");
        check(Math.abs(stroke.path.x-585f)<.01f&&Math.abs(stroke.path.y-270f)<.01f,"canonical start retained");
        check(Math.abs(stroke.path.x2-971.1f)<.01f&&Math.abs(stroke.path.y2-270f)<.01f,"canonical end retained");
        s.callbacks.get(0).onCompleted(s.gestures.get(0));s.callbacks.get(0).onCompleted(s.gestures.get(0));
        s.callbacks.get(0).onCancelled(s.gestures.get(0));s.handler.runUntil(14000);
        check(!town.active()&&s.schedules==1&&s.scheduledDelay==1500,"duplicate results settle once with original capture delay");
        check(s.controller.leftSearchDrags==1&&s.controller.cancellations==0,"delivered scan counted once");
    }
    private static void sceneChangeAndDuplicateCapture(){
        PopoService s=service();PopoTownGesture town=new PopoTownGesture(s);request(s,town,true);
        request(s,town,true);
        check(s.queued()==1&&s.controller.leftSearchDrags==1,"second capture cannot queue or count another scan");
        check(town.onObservation(Observation.Screen.TOWN)&&town.active(),"town capture keeps pending swipe");
        check(town.onObservation(Observation.Screen.REGION)&&!town.active(),"fresh changed scene releases pending swipe");
        s.drain();s.handler.runUntil(14000);
        check(s.gestures.isEmpty()&&s.controller.leftSearchDrags==0,"old town swipe cannot cross scene boundary");
        check(s.schedules==1&&s.controller.cancellations==2,"duplicate and source scan rollback once each");
    }
    private static void missingCallbackAndQueueFailure(){
        PopoService s=service();PopoTownGesture town=new PopoTownGesture(s);request(s,town,true);s.drain();
        s.handler.runUntil(12199);check(town.active()&&s.schedules==0,"watchdog waits stroke duration plus grace");
        s.handler.runUntil(12200);check(!town.active()&&s.schedules==1&&s.controller.cancellations==1,"missing Android callback releases town scan");
        s.callbacks.get(0).onCompleted(s.gestures.get(0));check(s.schedules==1,"late callback cannot resettle watchdog");
        for(int failure=0;failure<2;failure++){
            s=service();s.reject=failure==0;s.throwDispatch=failure==1;town=new PopoTownGesture(s);request(s,town,false);
            check(!town.active()&&s.schedules==1&&s.controller.rightSearchDrags==0,"queue failure recovers: "+failure);
            s.handler.runUntil(14000);check(s.schedules==1&&s.gestures.isEmpty(),"queue failure result once: "+failure);
        }
    }
    private static void acceptedWatchdogStartsAfterQueueWait(){
        PopoService s=service();PopoTownGesture town=new PopoTownGesture(s);request(s,town,true);
        s.handler.runUntil(11500);check(town.active()&&s.gestures.isEmpty(),"other pane can hold physical dispatcher before town acceptance");
        s.drain();s.handler.runUntil(12200);
        check(town.active()&&s.schedules==0,"queue waiting must not consume accepted stroke callback grace");
        s.handler.runUntil(13699);check(town.active(),"accepted watchdog waits own full stroke duration plus grace");
        s.handler.runUntil(13700);check(!town.active()&&s.schedules==1,"accepted watchdog expires from physical acceptance");
    }
    private static void abandonedQueueHasBoundedOwnership(){
        PopoService s=service();PopoTownGesture town=new PopoTownGesture(s);request(s,town,true);
        s.handler.runUntil(14199);check(town.active()&&s.schedules==0,"queued deadline allows other pane's full delivery");
        s.handler.runUntil(14200);
        check(!town.active()&&s.schedules==1&&s.controller.leftSearchDrags==0,"abandoned queue releases scan and schedules fresh capture");
        s.drain();s.handler.runUntil(16000);
        check(s.gestures.isEmpty()&&s.schedules==1&&s.controller.cancellations==1,"queue deadline fences a late broker drain exactly once");
    }
    private static void ordinaryActionPassesThrough(){
        PopoService s=service();PopoTownGesture town=new PopoTownGesture(s);
        check(!town.onAction(s.gate.token(),new Action("rail",20,20,60,20),s.bounds,768,355),"ordinary farm rail stays outside town adapter");
        check(!town.active()&&s.queued()==0&&s.gestures.isEmpty(),"ordinary action does not reserve town ownership");
    }
    private static void sessionsAndPanesIndependent(){
        PopoService a=service(),b=new PopoService();PopoTownGesture left=new PopoTownGesture(a),right=new PopoTownGesture(b);
        request(a,left,true);request(b,right,false);a.gate.restart();a.controller.leftSearchDrags=9;
        a.drain();b.drain();
        check(a.gestures.isEmpty()&&b.gestures.size()==1,"one stopped pane cannot block another pane's swipe");
        b.callbacks.get(0).onCompleted(b.gestures.get(0));a.handler.runUntil(14000);b.handler.runUntil(14000);
        check(a.controller.leftSearchDrags==9&&a.schedules==0,"stale pane cannot mutate replacement session");
        check(b.controller.rightSearchDrags==1&&b.schedules==1,"second pane completion remains independent");
    }
    public static void main(String[] args){
        if(args.length==0||"all".equals(args[0])){
            resetDropsQueuedSwipe();duelTakeoverRevokesQueuedSwipe();paneAndOwnershipFences();
            completionOnceAndCanonicalGeometry();sceneChangeAndDuplicateCapture();missingCallbackAndQueueFailure();acceptedWatchdogStartsAfterQueueWait();abandonedQueueHasBoundedOwnership();ordinaryActionPassesThrough();sessionsAndPanesIndependent();
        }else if("reset".equals(args[0]))resetDropsQueuedSwipe();else throw new AssertionError("unknown scenario");
        System.out.println("MultiTownGestureTest: "+assertions+" assertions passed");
    }
}

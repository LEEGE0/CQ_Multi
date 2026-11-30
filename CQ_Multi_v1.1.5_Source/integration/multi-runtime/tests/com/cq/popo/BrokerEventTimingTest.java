package com.cq.popo;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;
import android.graphics.Path;
import android.graphics.Rect;
import android.os.Handler;
import android.os.SystemClock;

/** AOSP event-tail timing, including early stationary holds and empty continuations. */
public final class BrokerEventTimingTest {
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static final class Fixture {
        final Handler handler;final MultiService host;final MultiGestureBroker broker;final PopoService a,b;
        Fixture(){Handler.reset();handler=new Handler();host=new MultiService();host.eventTailTiming=true;
            broker=new MultiGestureBroker(host,handler);a=new PopoService(new PaneGeometry(new Rect(0,0,1000,600)),1);b=new PopoService(new PaneGeometry(new Rect(1000,0,2000,600)),2);}
    }
    static final class Result extends AccessibilityService.GestureResultCallback {
        int accepted,done,cancelled;long acceptedAt=-1,endedAt=-1;
        @Override public void onCompleted(GestureDescription gesture){done++;endedAt=SystemClock.uptimeMillis();}
        @Override public void onCancelled(GestureDescription gesture){cancelled++;endedAt=SystemClock.uptimeMillis();}
    }
    static GestureDescription source(long duration,boolean moving){Path path=new Path();path.moveTo(200,300);if(moving)path.lineTo(800,300);return new GestureDescription.Builder().addStroke(new GestureDescription.StrokeDescription(path,0,duration)).build();}
    static void submit(Fixture f,PopoService pane,long duration,boolean moving,Result result){check(f.broker.submit(pane,source(duration,moving),result,f.handler,()->{result.accepted++;result.acceptedAt=SystemClock.uptimeMillis();},()->true,false),"source queued");}
    static int slot(GestureDescription.StrokeDescription stroke){return stroke.getPath().points.get(0)[0]<1000?1:2;}
    static long contactTime(Fixture f,int pane,boolean down){
        long at=-1;for(int i=0;i<f.host.sent.size();i++)for(GestureDescription.StrokeDescription stroke:f.host.sent.get(i).strokes){
            if(slot(stroke)!=pane)continue;
            if(down&&stroke.continuedFrom==0){check(at<0,"one original DOWN, no extra tap");at=f.host.sentAt.get(i)+stroke.getStartTime();}
            else if(!down&&!stroke.willContinue())at=f.host.sentAt.get(i)+stroke.getStartTime()+stroke.getDuration();
        }return at;
    }
    static void earlyStationaryCompletionCannotShortenTap(){
        Fixture f=new Fixture();Result result=new Result();submit(f,f.a,90,false,result);Handler.runUntil(1000);
        long held=contactTime(f,1,false)-contactTime(f,1,true);
        check(held==90,"early continued-stroke callback cannot shorten original90ms tap; actual="+held);
        check(result.done==1&&result.cancelled==0&&result.endedAt-result.acceptedAt>=90,"source completion waits for its real duration");
        check(f.host.eventlessRejections==0&&f.host.held.isEmpty(),"tap finishes with a real UP");
        System.out.println("PASS AOSP stationary90ms tap: exact DOWN-to-UP duration despite immediate first callback");
    }
    static void stationaryHoldDoesNotDispatchEmptyContinuations(){
        Fixture f=new Fixture();Result result=new Result();submit(f,f.a,1200,false,result);Handler.runUntil(2000);
        check(result.done==1&&result.cancelled==0,"stationary hold cannot be cancelled by an empty middle continuation");
        check(contactTime(f,1,false)-contactTime(f,1,true)==1200,"virtual middle slices preserve the full stationary hold");
        check(f.host.eventlessRejections==0&&f.host.sent.size()==2,"hold uses only original DOWN and final UP dispatches");
        check(f.host.held.isEmpty()&&f.host.replacementCancellations==0,"final UP uses the last accepted continuation ID");
        System.out.println("PASS AOSP stationary1200ms hold: idle slices keep the accepted contact without empty dispatch");
    }
    static void unequalStationaryPeersKeepTheirOwnUpTimes(){
        for(long[] durations:new long[][]{{1200,90},{300,1200},{1200,520}}){
            Fixture f=new Fixture();Result a=new Result(),b=new Result();submit(f,f.a,durations[0],false,a);submit(f,f.b,durations[1],false,b);Handler.runUntil(2000);
            check(contactTime(f,1,false)-contactTime(f,1,true)==durations[0]&&contactTime(f,2,false)-contactTime(f,2,true)==durations[1],"short peer UP cannot shorten the longer stationary contact");
            check(a.accepted==1&&b.accepted==1&&a.done==1&&b.done==1&&a.cancelled==0&&b.cancelled==0,"each stationary owner accepts and completes once");
            check(f.host.eventlessRejections==0&&f.host.held.isEmpty()&&f.host.replacementCancellations==0,"multiple virtual holds keep accepted IDs through each real peer UP");
            check(f.host.sent.size()<=4,"stationary holds do not add repeated physical dispatch work");
        }
        System.out.println("PASS unequal stationary peers: independent actual UP times and accepted IDs");
    }
    static void latePeerJoinsAfterSeveralVirtualSlices(){
        Fixture f=new Fixture();Result a=new Result(),b=new Result();submit(f,f.a,1200,false,a);
        f.handler.postDelayed(()->submit(f,f.b,90,false,b),150);Handler.runUntil(2000);
        long down=contactTime(f,2,true),up=contactTime(f,2,false);boolean merged=false;
        for(GestureDescription gesture:f.host.sent)merged|=gesture.getStrokeCount()==2;
        check(merged&&down>=150&&down<=211,"late peer joins the next bounded seam in the same physical gesture as the held owner");
        check(up-down==90&&contactTime(f,1,false)-contactTime(f,1,true)==1200,"late peer and existing owner retain their original wall-time holds");
        check(a.accepted==1&&b.accepted==1&&a.done==1&&b.done==1&&a.cancelled==0&&b.cancelled==0,"virtual waiting creates no extra acceptance or terminal callbacks");
        check(f.host.eventlessRejections==0&&f.host.held.isEmpty()&&f.host.replacementCancellations==0,"real late-peer batch continues the last accepted IDs");
        System.out.println("PASS late peer after virtual waits: physical overlap, held1200ms and peer90ms");
    }
    static void stopDuringVirtualWaitKeepsPeerHeld(){
        Fixture f=new Fixture();Result stopped=new Result(),peer=new Result();submit(f,f.a,1200,false,stopped);submit(f,f.b,520,false,peer);
        f.handler.postDelayed(()->f.broker.cancel(f.a),100);Handler.runUntil(2000);
        check(stopped.accepted==1&&stopped.cancelled==1&&stopped.done==0&&stopped.endedAt==100,"STOP is logically immediate during virtual waiting");
        check(contactTime(f,1,false)<=161,"STOP physically releases the held contact at the bounded next seam");
        check(peer.accepted==1&&peer.done==1&&peer.cancelled==0&&contactTime(f,2,false)-contactTime(f,2,true)==520,"peer hold survives neighboring STOP with its full original duration");
        check(f.host.eventlessRejections==0&&f.host.held.isEmpty()&&f.host.replacementCancellations==0,"STOP cleanup does not lose or replace either accepted pointer ID");
        System.out.println("PASS STOP inside virtual hold: immediate owner cancellation and independent peer UP");
    }
    static void earlyNominalAndLateCallbacksNeverSpendTimeEarly(){
        for(long delay:new long[]{0,4,60,120}){
            Fixture f=new Fixture();f.host.callbackDelay=delay;Result result=new Result();submit(f,f.a,90,false,result);
            f.handler.postDelayed(()->{f.host.complete(0);f.host.cancel(0);},300);Handler.runUntil(1000);
            long held=contactTime(f,1,false)-contactTime(f,1,true);
            check(held==90+Math.max(0,delay-60),"early/late callback timing cannot shorten hold or add a second declared delay");
            check(result.accepted==1&&result.done==1&&result.cancelled==0&&result.endedAt>=contactTime(f,1,false),"duplicate old results cannot resurrect or reverse a completed source");
            check(f.host.eventlessRejections==0&&f.host.held.isEmpty(),"all callback timings release their original contact");
        }
        Fixture nominal=new Fixture();nominal.host.eventTailTiming=false;nominal.host.completeAtDuration=true;Result result=new Result();submit(nominal,nominal.a,90,false,result);Handler.runUntil(1000);
        check(result.done==1&&contactTime(nominal,1,false)-contactTime(nominal,1,true)==90,"nominal duration callbacks retain the same original hold");
        System.out.println("PASS callback timing: early, declared-duration, late, and duplicate results remain bounded");
    }
    static void virtualWaitCannotClaimPhysicalAcceptedBatch(){
        Fixture f=new Fixture();Result a=new Result(),b=new Result();MultiDiagnostics.INSTANCE.record(0,"broker","virtual-log-proof-start");
        submit(f,f.a,600,false,a);submit(f,f.b,600,false,b);Handler.runUntil(1000);
        String report;try{report=BrokerDiagnosticsTest.report();}catch(Exception error){throw new AssertionError(error);}
        String operations=report.substring(report.indexOf("Operations ("),report.indexOf("Events ("));
        operations=operations.substring(operations.indexOf("virtual-log-proof-start"));int logged=0,physical=0;
        for(String line:operations.split("\n"))if(line.contains("broker: batch=")&&line.contains("accepted=true")&&line.contains("strokes=2"))logged++;
        for(GestureDescription gesture:f.host.sent)if(gesture.getStrokeCount()==2)physical++;
        check(physical==2&&logged==physical,"only actual shared GestureDescription dispatches may claim accepted physical batches; physical="+physical+" logged="+logged);
        System.out.println("PASS virtual wait telemetry: accepted shared batches describe only physical dispatches");
    }
    public static void main(String[]args){if(args.length>0&&args[0].equals("hold")){stationaryHoldDoesNotDispatchEmptyContinuations();return;}earlyStationaryCompletionCannotShortenTap();stationaryHoldDoesNotDispatchEmptyContinuations();unequalStationaryPeersKeepTheirOwnUpTimes();latePeerJoinsAfterSeveralVirtualSlices();stopDuringVirtualWaitKeepsPeerHeld();earlyNominalAndLateCallbacksNeverSpendTimeEarly();virtualWaitCannotClaimPhysicalAcceptedBatch();}
}

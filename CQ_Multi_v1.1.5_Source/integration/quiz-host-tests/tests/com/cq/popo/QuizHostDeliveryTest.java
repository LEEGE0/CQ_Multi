package com.cq.popo;
import android.graphics.Rect;
import android.os.SystemClock;
import com.cq.popo.core.Observation;
import kr.cq.common.quiz.QuizVision;
import java.lang.reflect.Constructor;
import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;
import android.widget.LinearLayout;
import example.quiz.QuizIntegration;

/** Real Android host/coordinator: quiz detection must release the duel before any answer. */
public final class QuizHostDeliveryTest {
    private static int checks;
    private static void check(boolean value,String message){if(!value)throw new AssertionError(message);checks++;}
    private static QuizSnapshot snapshot(QuizVision.Observation found,long at,Rect viewport)throws Exception{
        Constructor<QuizSnapshot> c=QuizSnapshot.class.getDeclaredConstructor(QuizVision.Observation.class,long.class,Rect.class,int.class,int.class,QuizCaptureSession.Token.class);
        c.setAccessible(true);
        return c.newInstance(found,at,viewport,viewport.width(),viewport.height(),QuizSnapshot.captureToken(7,viewport,null));
    }
    private static Observation strong(long at,Rect bounds)throws Exception{
        double[] scores={.1,.95,.1,.1};Observation o=new Observation();
        o.quiz=snapshot(new QuizVision.Observation(true,3,scores,new double[]{290,338,386,434},42,"fixture"),at,bounds);return o;
    }
    private static QuizVision.Observation question(){return new QuizVision.Observation(true,3,new double[]{.1,.95,.1,.1},new double[]{290,338,386,434},42,"fixture");}
    private static QuizVision.Observation unknown(){return new QuizVision.Observation(true,0,new double[0],new double[0],42,"unknown fixture");}
    private static QuizVision.Observation none(){return new QuizVision.Observation(false,0,new double[0],new double[0],0,"no quiz fixture");}
    private static final class Entropy implements PopoQuizBridge.Entropy {
        final int delay,jx,jy;int axis;
        Entropy(int delay,int jx,int jy){this.delay=delay;this.jx=jx;this.jy=jy;}
        public int nextInt(int bound){if(bound==PopoQuizBridge.TAP_DELAY_SPAN_MS)return delay-PopoQuizBridge.TAP_DELAY_MIN_MS;if(bound==5)return (axis++%2==0?jx:jy)+2;throw new AssertionError("unexpected entropy bound "+bound);}
    }
    private static final class Flow {
        final PopoService service=new PopoService();final PopoQuizBridge bridge;
        Flow(int delay,int jx,int jy){SystemClock.set(10000);bridge=new PopoQuizBridge(service,new Entropy(delay,jx,jy));}
        boolean frame(long at,QuizVision.Observation found)throws Exception{
            service.handler.runUntil(at);Observation o=new Observation();o.quiz=snapshot(found,at,service.bounds);return bridge.onFrame(7,o,service.bounds);
        }
        void until(long at){service.handler.runUntil(at);}
        float x(){return service.last.strokes.get(0).path.x;}float y(){return service.last.strokes.get(0).path.y;}
        void done(long at,boolean delivered){until(at);service.complete(delivered);until(at);}
    }
    private static final class Completion implements QuizIntegration.Completion {
        int calls;boolean delivered;
        public void completed(boolean value){calls++;delivered=value;}
    }
    private static void bounded(Flow f,float left,float top,float right,float bottom,String message){
        check(f.x()>=left&&f.x()<=right&&f.y()>=top&&f.y()<=bottom,message);
        check(f.service.last.strokes.size()==1&&f.service.last.strokes.get(0).duration==45,"quiz input remains one45ms click");
        int at=f.service.events.lastIndexOf("dispatch");check(at>0&&"pause".equals(f.service.events.get(at-1)),"duel is paused synchronously immediately before actual quiz dispatch");
    }
    public static void main(String[] args)throws Exception{
        SystemClock.set(10000);PopoService service=new PopoService();PopoQuizBridge bridge=new PopoQuizBridge(service);
        check(bridge.onFrame(7,strong(10000,service.bounds),service.bounds),"quiz detection blocks ordinary farming");
        check(service.pauses>0,"quiz detection must synchronously pause duel input before answer dispatch");
        check(service.attempts==0,"quiz answer must observe random delay minimum rather than dispatch immediately");

        Flow ordinary=new Flow(200,0,0);
        check(!ordinary.frame(10000,none()),"ordinary game frame is not claimed by quiz");
        ordinary.bridge.suspend();ordinary.bridge.reset();
        check(ordinary.service.pauses==0&&ordinary.service.duelArmed,"ordinary capture gap suspend/reset must preserve armed loading input");
        check(ordinary.frame(10300,question()),"confirmed quiz claims input before its answer is queued");
        check(ordinary.service.pauses>0&&!ordinary.service.duelArmed,"confirmed quiz takes input ownership away from duel");ordinary.bridge.reset();

        Flow minimum=new Flow(60,-2,2);minimum.frame(10000,question());minimum.until(10059);
        check(minimum.service.attempts==0&&minimum.bridge.touchBusy(),"minimum60ms wait is pending without dispatching or reporting completion");
        minimum.until(10060);check(minimum.service.attempts==1,"minimum60ms endpoint dispatches exactly at deadline");
        bounded(minimum,355,366,359,370,"answer jitter stays within2canonical pixels of verified rank3 button");
        check(minimum.x()==355&&minimum.y()==370,"negative/positive jitter endpoints are actually used");
        minimum.done(10105,true);check(!minimum.bridge.touchBusy(),"actual completed click releases host busy state");
        minimum.frame(10300,question());minimum.until(11000);check(minimum.service.attempts==1,"successful delivery does not submit a duplicate answer");minimum.bridge.reset();

        Flow maximum=new Flow(180,2,-2);maximum.frame(10000,question());maximum.frame(10100,question());maximum.until(10179);
        check(maximum.service.attempts==0&&maximum.bridge.touchBusy(),"maximum180ms delay survives fresh same-question captures");
        maximum.until(10180);check(maximum.service.attempts==1,"maximum180ms endpoint dispatches with fresh compatible evidence");
        bounded(maximum,355,366,359,370,"maximum-delay answer remains within verified button");
        maximum.done(10225,false);check(!maximum.bridge.touchBusy(),"actual cancellation releases host busy state");
        maximum.frame(10300,question());maximum.frame(10600,question());maximum.frame(10900,question());maximum.until(11100);
        check(maximum.service.attempts==2,"cancelled quiz answer retries with new random wait and no manual resume");maximum.bridge.reset();

        // A ready answer whose capture has aged waits for the next fresh frame instead of failing.
        Flow stale=new Flow(180,0,0);stale.frame(10000,unknown());Completion staleDone=new Completion();stale.until(10500);
        stale.bridge.tap(357,368,45,new QuizIntegration.Guard(){public boolean allowed(){return true;}},staleDone);stale.until(10700);
        check(stale.service.attempts==0&&stale.bridge.touchBusy()&&staleDone.calls==0,"a680ms-old capture is never used; the answer waits for a fresh frame");
        stale.until(12000);check(stale.service.attempts==0&&!stale.bridge.touchBusy()&&staleDone.calls==1&&!staleDone.delivered,"without a fresh frame the wait ends once with failure");stale.bridge.reset();
        Flow refreshed=new Flow(180,0,0);refreshed.frame(10000,unknown());Completion refreshedDone=new Completion();refreshed.until(10500);
        refreshed.bridge.tap(357,368,45,new QuizIntegration.Guard(){public boolean allowed(){return true;}},refreshedDone);refreshed.until(10700);
        refreshed.frame(10800,unknown());refreshed.until(10800+PopoQuizBridge.FRESH_FRAME_POLL_MS);
        check(refreshed.service.attempts==1&&refreshedDone.calls==0,"the next fresh frame releases the waiting answer");refreshed.bridge.reset();
        Flow boundary=new Flow(180,0,0);boundary.frame(10000,unknown());boundary.until(10420);
        boundary.bridge.tap(357,368,45,new QuizIntegration.Guard(){public boolean allowed(){return true;}},new Completion());boundary.until(10600);
        check(boundary.service.attempts==1,"freshness accepts exactly600ms");boundary.bridge.reset();
        Flow tooOld=new Flow(180,0,0);tooOld.frame(10000,unknown());tooOld.until(10421);
        tooOld.bridge.tap(357,368,45,new QuizIntegration.Guard(){public boolean allowed(){return true;}},new Completion());tooOld.until(10601);
        check(tooOld.service.attempts==0,"freshness rejects601ms instead of relaxing the600ms limit");tooOld.bridge.reset();

        Flow conflict=new Flow(180,0,0);conflict.frame(10000,question());
        conflict.frame(10100,new QuizVision.Observation(true,0,new double[0],new double[0],42,"conflicting ordered quartet",true));
        check(!conflict.bridge.touchBusy(),"questionConflict invalidates the pending answer immediately");conflict.until(10800);
        check(conflict.service.attempts==0,"old answer cannot dispatch after a same-target question conflict");conflict.bridge.reset();
        Flow targetChanged=new Flow(180,0,0);targetChanged.frame(10000,question());
        targetChanged.frame(10100,new QuizVision.Observation(true,3,new double[]{.1,.95,.1,.1},new double[]{290,338,386,434},-1L,"different target"));targetChanged.until(10800);
        check(targetChanged.service.attempts==0,"a different target cancels the old queued answer");targetChanged.bridge.reset();

        Flow covered=new Flow(60,0,0);covered.frame(10000,question());covered.service.panel=new LinearLayout();
        covered.service.panel.visibility=0;covered.service.panel.x=350;covered.service.panel.y=360;covered.service.panel.width=20;covered.service.panel.height=20;
        covered.until(10060);check(covered.service.attempts==0,"an overlay appearing during the wait blocks actual dispatch");covered.bridge.reset();
        Flow changedBounds=new Flow(60,0,0);changedBounds.frame(10000,question());changedBounds.service.bounds=new Rect(10,0,778,432);changedBounds.until(10060);
        check(changedBounds.service.attempts==0,"viewport change during the wait blocks old coordinates");changedBounds.bridge.reset();
        Flow locked=new Flow(60,0,0);locked.frame(10000,question());locked.service.lock.locked=true;locked.until(10060);
        check(locked.service.attempts==0,"screen locking during delay blocks actual dispatch");locked.bridge.reset();
        Flow foreground=new Flow(60,0,0);foreground.frame(10000,question());foreground.service.gate.active=false;foreground.until(10060);
        check(foreground.service.attempts==0,"foreign application/session during delay blocks actual dispatch");foreground.bridge.reset();

        Flow direct=new Flow(200,0,0);direct.frame(10000,unknown());Completion completed=new Completion();
        direct.bridge.tap(357,368,45,new QuizIntegration.Guard(){public boolean allowed(){return true;}},completed);direct.until(10200);
        check(direct.service.attempts==1&&completed.calls==0,"queue acceptance is never reported as gesture completion");
        AccessibilityService.GestureResultCallback originalCallback=direct.service.callback;GestureDescription originalGesture=direct.service.last;
        direct.done(10245,true);originalCallback.onCompleted(originalGesture);originalCallback.onCancelled(originalGesture);
        check(completed.calls==1&&completed.delivered,"actual completion and duplicate callbacks report exactly once");direct.bridge.reset();

        Flow resetQueued=new Flow(800,0,0);resetQueued.frame(10000,unknown());Completion resetCompletion=new Completion();
        resetQueued.bridge.tap(357,368,45,new QuizIntegration.Guard(){public boolean allowed(){return true;}},resetCompletion);resetQueued.until(10100);resetQueued.bridge.reset();resetQueued.until(11000);
        check(resetQueued.service.attempts==0&&resetCompletion.calls==1&&!resetCompletion.delivered,"reset removes pending timer and reports an untransmitted request as failed exactly once");
        Flow suspendQueued=new Flow(800,0,0);suspendQueued.frame(10000,unknown());Completion suspendCompletion=new Completion();
        suspendQueued.bridge.tap(357,368,45,new QuizIntegration.Guard(){public boolean allowed(){return true;}},suspendCompletion);suspendQueued.until(10100);suspendQueued.bridge.suspend();suspendQueued.until(11000);
        check(suspendQueued.service.attempts==0&&suspendCompletion.calls==1&&!suspendCompletion.delivered,"suspend removes pending timer and reports failure exactly once");

        Flow oldCallback=new Flow(200,0,0);oldCallback.frame(10000,unknown());Completion oldCompletion=new Completion();
        oldCallback.bridge.tap(357,368,45,new QuizIntegration.Guard(){public boolean allowed(){return true;}},oldCompletion);oldCallback.until(10200);
        AccessibilityService.GestureResultCallback old=oldCallback.service.callback;GestureDescription oldGesture=oldCallback.service.last;
        oldCallback.bridge.reset();oldCallback.frame(10300,unknown());Completion newCompletion=new Completion();
        oldCallback.bridge.tap(357,368,45,new QuizIntegration.Guard(){public boolean allowed(){return true;}},newCompletion);oldCallback.until(10500);
        old.onCompleted(oldGesture);old.onCancelled(oldGesture);
        check(oldCompletion.calls==1&&!oldCompletion.delivered,"an old delivered callback cannot commit an answer after reset");
        check(oldCallback.bridge.touchBusy()&&newCompletion.calls==0,"old callback cannot clear a newer pending gesture");
        oldCallback.done(10545,true);check(newCompletion.calls==1&&newCompletion.delivered,"the newer request still receives its own actual completion");oldCallback.bridge.reset();

        Flow rejected=new Flow(200,0,0);rejected.service.accepts=false;rejected.frame(10000,question());rejected.until(10200);
        check(rejected.service.attempts==1&&!rejected.bridge.touchBusy(),"dispatch rejection completes failure rather than leaving host busy");
        rejected.service.accepts=true;rejected.frame(10300,question());rejected.until(10500);check(rejected.service.attempts==2,"rejected quiz dispatch retries automatically with a fresh frame");rejected.bridge.reset();

        Flow replay=new Flow(200,2,-2);replay.frame(10000,unknown());replay.frame(19000,unknown());replay.until(19200);
        check(replay.service.attempts==1,"unconfirmed quiz still requests automatic replay after9s");bounded(replay,588,366,592,370,"replay jitter stays inside its own verified button");replay.bridge.reset();
        Flow confirm=new Flow(200,-2,2);confirm.frame(10000,QuizVision.Observation.result(true));confirm.frame(10200,QuizVision.Observation.result(true));confirm.until(10400);
        check(confirm.service.attempts==1,"two confirmed result frames preserve confirmation input");bounded(confirm,382,348,386,352,"confirmation jitter stays inside its own verified button");confirm.bridge.reset();

        Flow ultrawide=new Flow(200,2,-2);ultrawide.service.bounds=new Rect(0,0,2340,1080);ultrawide.frame(10000,question());ultrawide.until(10200);
        // Existing inverse mapping preserves pixel centres: x=210+(357+.5)*2.5-.5.
        bounded(ultrawide,1098.25f,915.75f,1108.25f,925.75f,"ultrawide jitter uses centred16:9 inverse mapping rather than full-width scaling");ultrawide.bridge.reset();
        Flow closed=new Flow(200,0,0);closed.frame(10000,question());closed.until(10200);closed.done(10245,true);
        closed.frame(10300,none());closed.frame(10600,none());check(!closed.frame(10900,none()),"three fresh missing frames release established quiz blocking");
        int beforePause=closed.service.pauses;closed.service.duelArmed=true;closed.bridge.suspend();
        check(closed.service.pauses==beforePause&&closed.service.duelArmed,"after confirmed quiz closure an ordinary capture gap cannot pause resumed duel");closed.bridge.reset();
        Flow unverified=new Flow(200,0,0);unverified.frame(10000,unknown());Completion unknownTarget=new Completion();
        unverified.bridge.tap(370,368,45,new QuizIntegration.Guard(){public boolean allowed(){return true;}},unknownTarget);unverified.until(11000);
        check(unverified.service.attempts==0&&unknownTarget.calls==1&&!unknownTarget.delivered,"unverified button centre is not given blind random jitter or dispatched");unverified.bridge.reset();
        Flow missing=new Flow(60,0,0);missing.frame(10000,question());missing.until(10200);
        AccessibilityService.GestureResultCallback missingCallback=missing.service.callback;GestureDescription missingGesture=missing.service.last;
        for(long at:new long[]{10300,10600,10900,11200,11500})missing.frame(at,question());missing.until(11559);
        check(missing.bridge.touchBusy()&&missing.service.attempts==1,"missing callback remains in flight before1500ms delivery watchdog");
        missing.until(11560);check(!missing.bridge.touchBusy()&&missing.service.attempts==1,"missing callback watchdog fails request instead of stalling quiz indefinitely");
        missing.frame(11800,question());missing.until(11859);check(missing.service.attempts==1,"watchdog recovery retains new60ms random-delay minimum");
        missing.until(11860);check(missing.service.attempts==2,"missing callback recovers with an automatic fresh answer retry");
        missingCallback.onCompleted(missingGesture);missingCallback.onCancelled(missingGesture);
        check(missing.bridge.touchBusy(),"late callback after watchdog cannot release newer answer request");
        missing.done(11905,true);check(!missing.bridge.touchBusy(),"recovered request receives its own real completion");missing.bridge.reset();
        Flow missingDirect=new Flow(200,0,0);missingDirect.frame(10000,unknown());Completion timedOut=new Completion();
        missingDirect.bridge.tap(357,368,45,new QuizIntegration.Guard(){public boolean allowed(){return true;}},timedOut);missingDirect.until(10200);
        AccessibilityService.GestureResultCallback timedOutCallback=missingDirect.service.callback;GestureDescription timedOutGesture=missingDirect.service.last;
        missingDirect.until(11700);check(timedOut.calls==1&&!timedOut.delivered,"delivery watchdog reports one failure rather than successful completion");
        timedOutCallback.onCompleted(timedOutGesture);timedOutCallback.onCancelled(timedOutGesture);
        check(timedOut.calls==1,"watchdog and late callbacks together still complete exactly once");missingDirect.bridge.reset();
        for(int jitter=-2;jitter<=2;jitter++){
            Flow sample=new Flow(200,jitter,-jitter);sample.frame(10000,question());sample.until(10200);
            check(sample.x()==357+jitter&&sample.y()==368-jitter,"bounded random position can vary across verified button interior"+jitter);sample.bridge.reset();
        }
        System.out.println("PASS QuizHostDeliveryTest: "+checks+" assertions");
    }
}

package com.cq.popo;
import android.graphics.Rect;
import android.os.SystemClock;
import com.cq.popo.core.Observation;
import java.lang.reflect.Constructor;
import kr.cq.common.quiz.QuizVision;

/** Real PopoQuizBridge timing: short answer jitter, waiting for a fresh frame, fast quiz captures. */
public final class QuizTimingTest {
    private static int checks;
    private static void check(boolean ok,String message){if(!ok)throw new AssertionError(message);checks++;}
    private static final class Entropy implements PopoQuizBridge.Entropy {
        final int delay;Entropy(int delay){this.delay=delay;}
        public int nextInt(int bound){
            if(bound==PopoQuizBridge.TAP_DELAY_SPAN_MS)return delay-PopoQuizBridge.TAP_DELAY_MIN_MS;
            if(bound==5)return 2;
            throw new AssertionError("unexpected entropy bound "+bound);
        }
    }
    private static QuizVision.Observation question(){return new QuizVision.Observation(true,3,new double[]{.1,.95,.1,.1},new double[]{290,338,386,434},42,"fixture");}
    private static QuizVision.Observation conflict(){return new QuizVision.Observation(true,0,new double[0],new double[0],42,"conflicting quartet",true);}
    private static final class Flow {
        final PopoService service=new PopoService();final PopoQuizBridge bridge;
        Flow(int delay){SystemClock.set(10000);bridge=new PopoQuizBridge(service,new Entropy(delay));}
        /** A capture taken at capturedAt whose recognition reaches the main Handler at deliveredAt. */
        boolean frame(long capturedAt,long deliveredAt,QuizVision.Observation found)throws Exception{
            service.handler.runUntil(deliveredAt);
            Constructor<QuizSnapshot> c=QuizSnapshot.class.getDeclaredConstructor(QuizSnapshot.Recognition.class,QuizVision.Observation.class,
                    long.class,Rect.class,int.class,int.class,QuizCaptureSession.Token.class);
            c.setAccessible(true);
            Observation o=new Observation();
            o.quiz=c.newInstance(service.recognition,found,capturedAt,service.bounds,service.bounds.width(),service.bounds.height(),
                    service.recognition.captureToken(7,service.bounds,null));
            return bridge.onFrame(7,o,service.bounds);
        }
        void until(long at){service.handler.runUntil(at);}
    }
    public static void main(String[] args)throws Exception{
        check(PopoQuizBridge.TAP_DELAY_MIN_MS==60&&PopoQuizBridge.TAP_DELAY_MIN_MS+PopoQuizBridge.TAP_DELAY_SPAN_MS-1==180,"answer jitter is 60~180ms");

        Flow minimum=new Flow(60);check(minimum.frame(10000,10000,question()),"strong quiz answer blocks farming");
        minimum.until(10059);check(minimum.service.dispatchedAt.isEmpty(),"jitter minimum is respected");
        minimum.until(10060);check(minimum.service.dispatchedAt.size()==1&&minimum.service.dispatchedAt.get(0)==10060,"answer dispatches at 60ms");
        check(minimum.service.last.strokes.get(0).path.x>=355&&minimum.service.last.strokes.get(0).path.x<=359,"answer stays on rank 3 button");
        check(!minimum.service.quizSchedules.isEmpty()&&minimum.service.quizSchedules.get(0)==PopoQuizBridge.QUIZ_CAPTURE_DELAY_MS
                &&minimum.service.legacySchedules==0,"quiz frames request the fast capture path");
        minimum.bridge.reset();

        Flow maximum=new Flow(180);maximum.frame(10000,10000,question());maximum.until(10179);
        check(maximum.service.dispatchedAt.isEmpty(),"no dispatch before jitter maximum");
        maximum.until(10180);check(maximum.service.dispatchedAt.size()==1,"answer dispatches at 180ms");maximum.bridge.reset();

        // Recognition delivered 500ms after capture: the old 200~800ms wait expired this frame and failed the answer.
        Flow late=new Flow(180);late.frame(10000,10500,question());late.until(11000);
        check(late.service.dispatchedAt.isEmpty()&&late.bridge.touchBusy(),"an aged frame is never used; the answer waits instead of failing");
        late.frame(10950,11100,question());late.until(11100+PopoQuizBridge.FRESH_FRAME_POLL_MS);
        check(late.service.dispatchedAt.size()==1,"the next fresh compatible frame dispatches the waiting answer");
        long at=late.service.dispatchedAt.get(0);check(at>=11100&&at<=11100+PopoQuizBridge.FRESH_FRAME_POLL_MS,"waiting answer goes out within one poll of the fresh frame");
        late.bridge.reset();

        Flow lost=new Flow(180);lost.frame(10000,10500,question());lost.until(13000);
        check(lost.service.dispatchedAt.isEmpty()&&!lost.bridge.touchBusy(),"without a fresh frame the wait ends and nothing is sent");lost.bridge.reset();

        Flow changed=new Flow(180);changed.frame(10000,10500,question());changed.until(10900);
        changed.frame(10950,11100,conflict());changed.until(12000);
        check(changed.service.dispatchedAt.isEmpty(),"a conflicting fresh frame cancels the waiting answer");changed.bridge.reset();

        Flow locked=new Flow(180);locked.frame(10000,10500,question());locked.service.lock.locked=true;
        locked.frame(10950,11100,question());locked.until(12000);
        check(locked.service.dispatchedAt.isEmpty(),"screen lock during the wait blocks dispatch");locked.bridge.reset();

        System.out.println("PASS QuizTimingTest: "+checks+" assertions");
    }
}

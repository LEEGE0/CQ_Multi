package example.quiz;

import com.cq.popo.QuizCaptureSession;
import kr.cq.common.quiz.QuizVision;

/** External worker recognition must reset at exactly the coordinator's lifecycle seams. */
public final class QuizRecognitionResetTest {
    private static int checks;
    private static final class Host implements QuizIntegration.Host {
        long now=1000;QuizIntegration.Completion completion;
        public long nowMillis(){return now;}
        public boolean gameActive(){return true;}
        public boolean touchBusy(){return false;}
        public void releaseNormalGesture(){}
        public void tap(float x,float y,long duration,QuizIntegration.Guard guard,QuizIntegration.Completion c){
            check(guard.allowed(),"replay guard accepts a fresh frame");completion=c;
        }
    }
    public static void main(String[]args){
        Host h=new Host();final QuizCaptureSession worker=new QuizCaptureSession(new QuizVision());
        QuizIntegration quiz=new QuizIntegration(h,new Runnable(){public void run(){worker.reset();}});
        QuizCaptureSession.Token token=worker.capture(1,new int[]{1});quiz.reset();
        check(!worker.current(token,1),"coordinator reset invalidates worker capture provenance");
        token=worker.capture(1,new int[]{1});quiz.suspend();
        check(!worker.current(token,1),"coordinator suspend invalidates worker capture provenance");
        token=worker.capture(1,new int[]{1});
        QuizVision.Observation unknown=new QuizVision.Observation(true,0,new double[0],new double[0],42,"unknown");
        QuizIntegration.Coordinates xy=new CenteredCropCoordinates(768,432,0,0,768,432);
        quiz.onObservation(unknown,h.now,xy);h.now+=9000;quiz.onObservation(unknown,h.now,xy);
        check(h.completion!=null,"automatic replay is preserved");
        check(worker.current(token,1),"queuing replay alone does not reset the captured question");
        h.completion.completed(true);
        check(!worker.current(token,1),"actual replay completion clears external resumed search");
        System.out.println("QuizRecognitionResetTest: "+checks+" checks passed");
    }
    private static void check(boolean ok,String message){checks++;if(!ok)throw new AssertionError(message);}
}

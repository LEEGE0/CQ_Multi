package example.quiz;
import kr.cq.common.quiz.QuizVision;

/** A slow observation can start a timer, but only a fresh screen can authorize input. */
public final class QuizFreshnessDeadlineTest {
    private static final class Host implements QuizIntegration.Host {
        long now=1300;int taps;float x;
        public long nowMillis(){return now;}
        public boolean gameActive(){return true;}
        public boolean touchBusy(){return false;}
        public void releaseNormalGesture(){}
        public void tap(float x,float y,long duration,QuizIntegration.Guard guard,QuizIntegration.Completion done){
            if(!guard.allowed())throw new AssertionError("recovery must use a fresh screen");
            taps++;this.x=x;
        }
    }
    public static void main(String[] args){
        Host host=new Host();QuizIntegration q=new QuizIntegration(host);
        QuizIntegration.Coordinates xy=new CenteredCropCoordinates(768,432,0,0,768,432);
        QuizVision.Observation uncertain=new QuizVision.Observation(true,0,new double[0],new double[0],42,"timed out");
        q.onObservation(uncertain,0,xy);
        if(host.taps!=0)throw new AssertionError("stale observation must never dispatch");
        host.now=5000;q.onObservation(uncertain,3700,xy);
        if(host.taps!=0)throw new AssertionError("repeated stale work must never dispatch");
        // The bounded, inexpensive presence path supplies a new screenshot before 10 seconds.
        host.now=9300;q.onObservation(uncertain,9250,xy);
        if(host.taps!=1||host.x!=590)throw new AssertionError("fresh recovery must retain first detection's 9s deadline");
        System.out.println("QuizFreshnessDeadlineTest: 3 checks passed");
    }
}

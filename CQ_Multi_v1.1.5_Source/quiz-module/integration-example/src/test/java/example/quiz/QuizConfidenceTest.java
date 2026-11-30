package example.quiz;

import kr.cq.common.quiz.QuizVision;

/** Real coordinator/Gate tests for one-frame colour aliases and bounded decisions. */
public final class QuizConfidenceTest {
    private static int checks;
    private static final QuizIntegration.Coordinates XY=new CenteredCropCoordinates(768,432,0,0,768,432);
    private static final class Host implements QuizIntegration.Host {
        long now=1000;int taps;float x;QuizIntegration.Completion completion;
        public long nowMillis(){return now;}
        public boolean gameActive(){return true;}
        public boolean touchBusy(){return false;}
        public void releaseNormalGesture(){}
        public void tap(float x,float y,long duration,QuizIntegration.Guard guard,QuizIntegration.Completion completion){
            check(guard.allowed(),"fresh guarded input");taps++;this.x=x;this.completion=completion;
        }
    }
    private static QuizVision.Observation question(int rank,double best,double second,long hash){
        double[] scores={.1,.1,.1,.1};scores[4-rank]=best;scores[(5-rank)%4]=second;
        return new QuizVision.Observation(true,rank,scores,new double[]{290,338,386,434},hash,"fixture");
    }
    private static void check(boolean ok,String reason){if(!ok)throw new AssertionError(reason);checks++;}
    public static void main(String[] args){
        Host h=new Host();QuizIntegration q=new QuizIntegration(h);
        check(q.onObservation(question(2,.69,.57,42),h.now,XY),"medium frame blocks normal input");
        check(h.taps==0,"one moderate-confidence frame must not answer");
        h.now+=300;q.onObservation(question(2,.71,.56,42),h.now,XY);
        check(h.taps==1&&h.x==260,"two consistent fresh frames confirm the rank");h.completion.completed(true);
        q.reset();int before=h.taps;h.now+=300;
        q.onObservation(question(3,.95,.2,99),h.now,XY);
        check(h.taps==before+1&&h.x==357,"very clear first frame still answers immediately");h.completion.completed(true);
        q.reset();before=h.taps;h.now+=300;q.onObservation(question(1,.69,.57,42),h.now,XY);
        h.now+=300;q.onObservation(question(4,.70,.57,42),h.now,XY);
        check(h.taps==before,"conflicting candidates cannot accumulate a vote");
        h.now+=300;q.onObservation(question(4,.70,.57,42),h.now,XY);
        check(h.taps==before+1&&h.x==455,"agreement after conflict can answer");h.completion.completed(true);
        q.reset();before=h.taps;h.now+=300;q.onObservation(question(1,.70,.57,0),h.now,XY);
        h.now+=300;q.onObservation(question(1,.71,.57,-1L),h.now,XY);
        check(h.taps==before,"different question appearance cannot reuse a vote");
        q.reset();h.now+=300;q.onObservation(question(1,.76,.73,42),h.now,XY);
        h.now+=300;q.onObservation(question(1,.76,.73,42),h.now,XY);
        check(h.taps==before,"ambiguous portraits are not guessed even after repeated frames");
        q.reset();h.now+=300;q.onObservation(question(1,.69,.57,42),h.now,XY);
        q.suspend();h.now+=300;q.onObservation(question(1,.69,.57,42),h.now,XY);
        check(h.taps==before,"suspend clears provisional confidence");
        q.reset();long start=h.now+300;h.now=start;
        QuizVision.Observation unknown=new QuizVision.Observation(true,0,new double[0],new double[0],42,"unknown");
        q.onObservation(unknown,h.now,XY);h.now=start+8999;q.onObservation(unknown,h.now,XY);
        check(h.taps==before,"inconclusive question gets a bounded evidence window");
        h.now=start+9000;q.onObservation(unknown,h.now,XY);
        check(h.taps==before+1&&h.x==590,"9s deadline requests replay, never a random answer");
        System.out.println("QuizConfidenceTest: "+checks+" checks passed");
    }
}

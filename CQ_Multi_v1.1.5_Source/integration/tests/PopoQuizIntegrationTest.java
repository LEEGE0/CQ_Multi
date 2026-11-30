package example.quiz;

import java.lang.reflect.Method;
import java.lang.reflect.InvocationTargetException;
import kr.cq.common.quiz.QuizVision;

/** Real Gate tests for worker observations, without an Android runtime. */
public final class PopoQuizIntegrationTest {
    private static int checks;
    private static Method entry;
    private static final QuizIntegration.Coordinates XY =
        new CenteredCropCoordinates(768,432,0,0,768,432);
    private static final class Host implements QuizIntegration.Host {
        long now=1000; boolean active=true,busy; int taps;
        float x,y; QuizIntegration.Guard guard; QuizIntegration.Completion callback;
        public long nowMillis(){return now;}
        public boolean gameActive(){return active;}
        public boolean touchBusy(){return busy;}
        public void releaseNormalGesture(){}
        public void tap(float x,float y,long duration,QuizIntegration.Guard g,
                QuizIntegration.Completion c){
            check(duration==45,"45ms gesture; no random wait");
            this.x=x;this.y=y;this.guard=g;this.callback=c;taps++;
        }
    }
    private static QuizVision.Observation question(int rank){
        double[] scores=rank==0?new double[0]:new double[]{.1,.1,.1,.1};
        if(rank>0)scores[4-rank]=.95;
        return new QuizVision.Observation(true,rank,scores,new double[]{290,338,386,434},42L,"test");
    }
    private static QuizVision.Observation none(){
        return new QuizVision.Observation(false,0,new double[0],new double[0],0L,"none");
    }
    private static boolean frame(QuizIntegration q,QuizVision.Observation o,long at) throws Exception{
        try{return (Boolean)entry.invoke(q,o,at,XY);}
        catch(InvocationTargetException e){throw new AssertionError(e.getCause());}
    }
    private static void check(boolean ok,String message){
        if(!ok)throw new AssertionError(message);checks++;
    }
    public static void main(String[] args) throws Exception{
        try{entry=QuizIntegration.class.getMethod("onObservation",QuizVision.Observation.class,
                long.class,QuizIntegration.Coordinates.class);}
        catch(NoSuchMethodException expected){}
        check(entry!=null,"missing worker-observation entry point");
        Host h=new Host(); QuizIntegration q=new QuizIntegration(h);
        check(!frame(q,none(),1000),"ordinary fresh screenshot allows original controller");
        for(int rank=1;rank<=4;rank++){
            q.reset();h.now+=10;int before=h.taps;
            check(frame(q,question(rank),h.now),"quiz blocks original controller");
            check(h.taps==before+1 && h.guard.allowed(),"first confident answer dispatches immediately");
            check(h.x==new int[]{0,162,260,357,455}[rank] && h.y==368,"rank mapping");
            h.callback.completed(true);h.now+=10;before=h.taps;
            check(frame(q,question(5-rank),h.now) && h.taps==before,
                    "completed answer does not change to another rank");
        }
        q.reset();h.now=2000;frame(q,question(2),h.now);
        QuizIntegration.Completion old=h.callback;
        old.completed(false);h.now+=10;frame(q,question(4),h.now);
        check(h.x==260,"cancelled input retries original answer");
        QuizIntegration.Completion current=h.callback;
        old.completed(true);h.now+=10;int before=h.taps;
        frame(q,question(4),h.now);
        check(h.taps==before,"duplicate old callback cannot finish a new request");
        current.completed(false);h.now+=10;frame(q,question(4),h.now);
        check(h.taps==before+1,"new request retains its own callback identity");
        h.callback.completed(true);
        h.now=3000;check(frame(q,none(),h.now),"first absent frame still blocks");
        h.now=3300;check(frame(q,none(),h.now),"second absent frame still blocks");
        h.now=3600;check(!frame(q,none(),h.now),"confirmed quiz close resumes automatically");
        q.reset();h.now=5000;before=h.taps;
        check(frame(q,question(1),3799)&&h.taps==before,"stale screenshot cannot touch");
        check(frame(q,question(1),5001)&&h.taps==before,"future screenshot cannot touch");
        h.busy=true;frame(q,question(3),5000);check(h.taps==before,"busy host defers");
        h.busy=false;h.now=5010;frame(q,question(1),h.now);
        check(h.x==357,"deferred answer retains first confident rank");
        QuizIntegration.Guard oldGuard=h.guard;old=h.callback;q.reset();
        check(!oldGuard.allowed(),"stop/restart invalidates old guard");old.completed(true);
        h.now=5020;check(!frame(q,none(),h.now),"late callback cannot revive reset quiz");
        q.reset();h.now=6000;frame(q,question(0),h.now);h.now=15000;before=h.taps;
        frame(q,question(0),h.now);check(h.taps==before+1&&h.x==590,"unrecognized quiz replays automatically");
        h.callback.completed(true);q.reset();
        h.now=16000;before=h.taps;frame(q,QuizVision.Observation.result(true),h.now);
        check(h.taps==before,"result confirmation needs its existing vote window");
        h.now=16180;frame(q,QuizVision.Observation.result(true),h.now);
        check(h.taps==before+1&&h.x==384&&h.y==350,"success confirmation callback path");
        h.callback.completed(true);h.now=16200;frame(q,QuizVision.Observation.result(true),h.now);
        check(h.taps==before+1,"no repeated confirmation before retry window");
        h.active=false;oldGuard=h.guard;frame(q,none(),h.now);
        check(!oldGuard.allowed(),"wrong game invalidates input");
        System.out.println("PopoQuizIntegrationTest: "+checks+" checks passed");
    }
}

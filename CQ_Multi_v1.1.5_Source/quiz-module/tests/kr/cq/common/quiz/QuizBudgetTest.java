package kr.cq.common.quiz;

import java.lang.reflect.Method;

/** Expired work budgets keep a cheap, fresh quiz-presence path alive. */
public final class QuizBudgetTest {
    public static void main(String[] args)throws Exception{
        Method inspect=null;try{inspect=QuizVision.class.getMethod("inspect",Frame.class,long.class);}catch(NoSuchMethodException expected){}
        if(inspect==null)throw new AssertionError("bounded vision entry point missing");
        int[] pixels=new int[768*432];java.util.Arrays.fill(pixels,0xffeeeeee);
        Method paint=QuizModuleTest.class.getDeclaredMethod("paintAnchor",int[].class,QuizTemplates.Anchor.class,boolean.class);paint.setAccessible(true);
        paint.invoke(null,pixels,QuizTemplates.TITLE,false);paint.invoke(null,pixels,QuizTemplates.QUESTION,false);
        Frame frame=new Frame(pixels);QuizVision vision=new QuizVision();
        long start=System.nanoTime();QuizVision.Observation first=(QuizVision.Observation)inspect.invoke(vision,frame,0L);
        if(!first.present||first.rank!=0)throw new AssertionError("no-budget path must report presence without guessing");
        if(System.nanoTime()-start>600_000_000L)throw new AssertionError("cheap presence path must fit freshness budget on this JVM");
        QuizVision.Observation second=(QuizVision.Observation)inspect.invoke(vision,frame,0L);
        if(second!=first)throw new AssertionError("unchanged uncertain screen should reuse the cheap observation");
        int[] difficult=new int[768*432];java.util.Random noise=new java.util.Random(20261023L);
        for(int i=0;i<difficult.length;i++)difficult[i]=0xff000000|noise.nextInt(1<<24);
        int[] box={260,254,342,339};double[] centers={285,335,385,435};
        PortraitMatcher.Result expired=PortraitMatcher.match(difficult,box,centers,1L);
        if(expired.colorConsistent)throw new AssertionError("expired partial comparison cannot claim consistency");
        for(double score:expired.scores)if(score!=-1)throw new AssertionError("partial ranks must be discarded on timeout");
        start=System.nanoTime();PortraitMatcher.Result bounded=PortraitMatcher.match(difficult,box,centers);
        double elapsedMs=(System.nanoTime()-start)/1e6;
        if(elapsedMs>600)throw new AssertionError("maximum-sized fixture exceeded this JVM's freshness budget: "+elapsedMs);
        for(double score:bounded.scores)if(!Double.isFinite(score))throw new AssertionError("bounded scores remain finite");
        System.out.println("QuizBudgetTest: 7 checks passed; maximum-size stress_ms="+elapsedMs);
    }
}

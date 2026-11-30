package kr.cq.common.quiz;

import java.lang.reflect.Method;

public final class QuizFrameCacheTest {
    private static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    public static void main(String[] args)throws Exception{
        Class<?> type=null;try{type=Class.forName("kr.cq.common.quiz.QuizFrameCache");}catch(ClassNotFoundException expected){}
        check(type!=null,"stable-question cache is missing");
        Object cache=type.getDeclaredConstructor().newInstance();
        Method get=type.getDeclaredMethod("get",Frame.class,long.class);
        Method put=type.getDeclaredMethod("put",Frame.class,QuizVision.Observation.class,long.class);
        Frame frame=new Frame(new int[768*432]);
        QuizVision.Observation q=new QuizVision.Observation(true,3,new double[]{.1,.95,.1,.1},new double[]{290,338,386,434},42,"test");
        check(get.invoke(cache,frame,1L)==null,"empty cache");
        put.invoke(cache,frame,q,1L);
        check(get.invoke(cache,frame,100L)==q,"unchanged question reuses completed comparison");
        frame.pixels[20*768+20]=0xff778899;
        check(get.invoke(cache,frame,101L)==q,"scenery outside portrait regions is irrelevant");
        frame.pixels[280*768+300]=0xff778899;
        check(get.invoke(cache,frame,102L)==null,"changed target invalidates cached answer");
        frame.pixels[280*768+300]=0;frame.pixels[150*768+338]=0xff123456;
        check(get.invoke(cache,frame,103L)==null,"changed candidate invalidates cached answer");
        frame.pixels[150*768+338]=0;
        check(get.invoke(cache,frame,1_000_000_002L)==null,"completed answer expires after one second");
        System.out.println("QuizFrameCacheTest: 7 checks passed");
    }
}

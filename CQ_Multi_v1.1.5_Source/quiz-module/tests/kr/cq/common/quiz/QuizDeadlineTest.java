package kr.cq.common.quiz;
public final class QuizDeadlineTest {
    public static void main(String[] args){
        QuizVision.Observation unknown=new QuizVision.Observation(true,0,new double[0],new double[0],42,"unknown");
        QuizGate gate=new QuizGate();gate.step(unknown,1000,1000,true);
        if(gate.step(unknown,7000,7000,true).replay)throw new AssertionError("must retain the 9s evidence window");
        if(gate.step(unknown,9999,9999,true).replay)throw new AssertionError("deadline not yet reached");
        if(!gate.step(unknown,10000,10000,true).replay)throw new AssertionError("9s deadline must replay without guessing");
        System.out.println("QuizDeadlineTest: 3 checks passed");
    }
}

package example.quiz;

import kr.cq.common.quiz.QuizVision;

/** Confidence checks over distinct fresh frames, before committing an immutable answer. */
final class QuizEvidence {
    private int candidate,streak;
    private long lastAt=-1,lastHash;
    private double[] centers;

    void reset(){candidate=0;streak=0;lastAt=-1;lastHash=0;centers=null;}

    QuizVision.Observation filter(QuizVision.Observation input,long at){
        if(!input.present||input.result){reset();return input;}
        if(input.questionConflict){reset();return pending(input,input.reason);}
        if(input.rank==0){reset();return input;}
        int index=4-input.rank;
        double best=input.scores.length==4?input.scores[index]:Double.NaN,second=-1;
        if(input.scores.length==4)for(int i=0;i<4;i++)if(i!=index)second=Math.max(second,input.scores[i]);
        if(!Double.isFinite(best)||!Double.isFinite(second)||best<.58||best-second<.10){
            reset();return pending(input,"용사 차이 재확인 중");
        }
        if(best>=.84&&best-second>=.16){reset();return input;}
        boolean same=candidate==input.rank&&lastAt>=0&&at-lastAt>=0&&at-lastAt<=1500&&
                input.targetHash!=0&&Long.bitCount(input.targetHash^lastHash)<=10&&
                stableCenters(centers,input.centers);
        // Keep the first qualifying frame as the anchor until80ms has elapsed.
        // A fast agreeing stream must not restart the wait on every new frame.
        // Incompatible frames still replace the anchor immediately below.
        if(same&&at-lastAt<80)return pending(input,"용사 후보 · 연속 화면 확인 중");
        streak=same?streak+1:1;candidate=input.rank;lastAt=at;lastHash=input.targetHash;
        centers=input.centers.clone();
        return streak>=2?input:pending(input,"용사 후보 · 연속 화면 확인 중");
    }

    static boolean sameQuestion(QuizVision.Observation source,QuizVision.Observation current){
        if(source==null||current==null||!current.present||current.result||current.questionConflict)return false;
        if(source.targetHash!=0&&current.targetHash!=0)
            return Long.bitCount(source.targetHash^current.targetHash)<=10;
        return source.targetHash==0&&current.targetHash==0&&source.rank>0&&current.rank==source.rank;
    }

    private static boolean stableCenters(double[] before,double[] after){
        if(before==null||before.length!=4||after.length!=4)return false;
        for(int i=0;i<4;i++)if(!Double.isFinite(after[i])||Math.abs(before[i]-after[i])>5)return false;
        return true;
    }

    private static QuizVision.Observation pending(QuizVision.Observation input,String reason){
        return new QuizVision.Observation(true,0,input.scores,input.centers,input.targetHash,reason,input.questionConflict);
    }
}

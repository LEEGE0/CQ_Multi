package com.cq.popo;

import com.cq.popo.core.Controller;

/** Saved IDs 1..3 retain their original meanings; 4..6 add the east region. */
public final class ChallengeStages {
    public static final int COUNT=6;
    private ChallengeStages(){}
    public static boolean east(int id){return id>=4&&id<=6;}
    public static int coreStage(int id){return east(id)?id-3:id;}
    public static String name(int id){
        if(id==4)return "혼란한 동부 삼국 · 첩첩산중";
        if(id==5)return "혼란한 동부 삼국 · 아수라장";
        if(id==6)return "혼란한 동부 삼국 · 능곡지변";
        return Controller.stageName(id);
    }
}

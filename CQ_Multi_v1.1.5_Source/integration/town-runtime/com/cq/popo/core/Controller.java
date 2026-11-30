package com.cq.popo.core;
/** Mirrors the original Controller cancellation boundary; legacy test executes the real Smali. */
public final class Controller {
    public int leftSearchDrags,rightSearchDrags,cancellations;
    public void onActionCancelled(Action action){
        cancellations++;
        if("town_scroll".equals(action.target)){
            if(action.x2>action.x&&leftSearchDrags>0)leftSearchDrags--;
            if(action.x2<action.x&&rightSearchDrags>0)rightSearchDrags--;
        }
    }
}

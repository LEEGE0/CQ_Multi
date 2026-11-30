package com.cq.duel.core;

/** Verified inner rectangles in the game's 1170x540 menu coordinate system. */
public final class MenuTargets {
    private MenuTargets(){}
    public static TapTarget forAction(DuelEngine.Action action){
        switch(action){
            case OPEN_MODE:return new TapTarget(399,307,419,331);
            case OPEN_DUEL:return new TapTarget(303,270,327,294);
            case ENTER:case READY:return new TapTarget(808,458,832,478);
            case START:return new TapTarget(879,478,901,496);
            case NEXT:return new TapTarget(679,448,704,466);
            case RETURN_VILLAGE:return new TapTarget(468,442,492,462);
            default:return null;
        }
    }
}

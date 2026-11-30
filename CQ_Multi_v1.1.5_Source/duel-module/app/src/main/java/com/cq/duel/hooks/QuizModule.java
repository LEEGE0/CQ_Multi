package com.cq.duel.hooks;
/** Future quiz source goes here; currently performs no guesses or gestures. */
public final class QuizModule implements ExternalModule {
    public boolean isConnected(){return false;}
    public Result onFrame(FrameContext frame){return Result.NOT_CONNECTED;}
    public void onExit(){}
}

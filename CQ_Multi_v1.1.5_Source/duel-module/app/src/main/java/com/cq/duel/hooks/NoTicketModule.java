package com.cq.duel.hooks;
/** Future ticket-zero branch source goes here; currently performs no gestures. */
public final class NoTicketModule implements ExternalModule {
    public boolean isConnected(){return false;}
    public Result onFrame(FrameContext frame){return Result.NOT_CONNECTED;}
    public void onExit(){}
}

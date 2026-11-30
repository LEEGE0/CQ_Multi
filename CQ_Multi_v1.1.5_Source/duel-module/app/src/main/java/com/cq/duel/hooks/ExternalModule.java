package com.cq.duel.hooks;

/** Replaceable SOURCE adapter. No dynamic code loading or network service is used. */
public interface ExternalModule {
    enum Result { NOT_CONNECTED, RUNNING, COMPLETE }
    boolean isConnected();
    Result onFrame(FrameContext frame);
    void onExit();
}

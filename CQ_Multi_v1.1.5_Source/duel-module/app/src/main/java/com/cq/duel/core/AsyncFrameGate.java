package com.cq.duel.core;

/** Fences asynchronous evidence across app departure, display changes and destruction. */
public final class AsyncFrameGate {
    private int epoch;
    private boolean closed;
    public synchronized int token(){return epoch;}
    public synchronized boolean current(int value){return !closed&&value==epoch;}
    public synchronized void invalidate(){epoch++;}
    public synchronized boolean isOpen(){return !closed;}
    public synchronized void close(){closed=true;epoch++;}
}

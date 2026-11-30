package com.cq.popo.core;
public final class SessionGate {
    public int session=7;public boolean active=true;
    public synchronized int token(){return session;}
    public synchronized boolean running(){return active;}
}

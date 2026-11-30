package com.cq.popo.core;
public final class SessionGate {
    private int generation=1;private boolean running=true;
    public int token(){return generation;}
    public boolean running(){return running;}
    public boolean accepts(int token,String foreground){return running&&token==generation&&"game".equals(foreground);}
    public void restart(){generation++;running=true;}
    public void stop(){generation++;running=false;}
}

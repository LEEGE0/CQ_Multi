package com.cq.duel.core;

/** All times use Android uptimeMillis, including ScreenshotResult.getTimestamp(). */
public final class InputLease {
    private long captureAt=-1,generation;
    private Object module;
    private static boolean recent(long timestamp,long now){return timestamp>0&&now>=timestamp&&now-timestamp<1800;}
    public synchronized boolean acceptFrame(long timestamp,long now){
        if(!recent(timestamp,now)){invalidate();return false;}
        captureAt=timestamp;return true;
    }
    public synchronized boolean fresh(long now){return recent(captureAt,now);}
    public synchronized long activate(Object value){if(value!=module){generation++;module=value;}return generation;}
    public synchronized boolean permits(long token,long frameTimestamp,long now){return module!=null&&token==generation&&fresh(now)&&recent(frameTimestamp,now);}
    public synchronized void endModule(){module=null;generation++;}
    public synchronized void invalidate(){captureAt=-1;endModule();}
}

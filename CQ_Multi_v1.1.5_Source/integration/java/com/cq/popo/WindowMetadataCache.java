package com.cq.popo;

/** Worker-published window metadata; input guards read without making Binder calls. */
public final class WindowMetadataCache<T> {
    private static final long MAX_AGE_MS=1200L;
    private long epoch,capturedAt;
    private T value;

    public WindowMetadataCache(){}

    /** Capture this before starting a metadata query. */
    public synchronized long epoch(){return epoch;}

    /** Revoke the snapshot and any in-progress query from the previous epoch. */
    public synchronized void invalidate(){
        epoch++;
        value=null;
        capturedAt=0;
    }

    /** An old worker cannot restore metadata after a window or session change. */
    public synchronized boolean publish(T next,long time,long expectedEpoch){
        if(expectedEpoch!=epoch)return false;
        value=next;
        capturedAt=time;
        return true;
    }

    /** Missing, future-dated and older-than-1200ms snapshots cannot authorize input. */
    public synchronized T fresh(long now){
        return capturedAt>0&&capturedAt<=now&&now-capturedAt<=MAX_AGE_MS?value:null;
    }
}

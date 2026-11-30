package com.cq.popo;

import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/** Slow discovery is attached only to an uninterrupted live window observation. */
public final class WindowIdentityCache<T> {
    private static final long REFRESH_CONTINUITY_MS=1200L;
    public static final class Key {
        public final int id,type,left,top,right,bottom;
        public Key(int id,int type,int left,int top,int right,int bottom){
            this.id=id;this.type=type;this.left=left;this.top=top;this.right=right;this.bottom=bottom;
        }
        private boolean same(Key other){
            return other!=null&&id==other.id&&type==other.type&&left==other.left&&top==other.top&&right==other.right&&bottom==other.bottom;
        }
    }
    public static final class Job {
        public final Key key;
        private final long epoch,sequence;
        private Job(Key key,long epoch,long sequence){this.key=key;this.epoch=epoch;this.sequence=sequence;}
    }
    private static final class Entry<T> {
        final Key key;T value;long pending,retryAt,refreshUntil;
        Entry(Key key){this.key=key;}
    }
    private final Map<Integer,Entry<T>> live=new HashMap<>();
    // Physical Binder work may outlive the logical entry/epoch which requested it.
    private final Map<Integer,Job> inFlight=new HashMap<>();
    private long epoch,sequence;
    public synchronized long epoch(){return epoch;}
    public synchronized void invalidate(){epoch++;live.clear();}
    public synchronized void invalidateWindow(int id){
        Entry<T> entry=live.get(id);if(entry!=null)live.put(id,new Entry<T>(entry.key));
    }
    /** Identification evidence only; this never supplies fresh input authorization. */
    public synchronized T known(int id){Entry<T> entry=live.get(id);return entry==null?null:entry.value;}
    /** A known same-package state event may verify its root without faking removal. */
    public synchronized void refreshWindow(int id,long now){
        Entry<T> entry=live.get(id);
        if(entry!=null&&entry.value!=null){
            if(entry.refreshUntil==0)entry.refreshUntil=now+REFRESH_CONTINUITY_MS;
            // A root read started before this event cannot verify its new client
            // geometry. Keep its physical reservation, but revoke publication.
            entry.pending=0;
        }
    }
    /** A stale scanner cannot repopulate the new service epoch. */
    public synchronized boolean reconcile(List<Key> windows,long expectedEpoch){
        if(expectedEpoch!=epoch)return false;
        Set<Integer> present=new HashSet<>();
        for(Key key:windows){
            present.add(key.id);Entry<T> old=live.get(key.id);
            if(old==null||!old.key.same(key))live.put(key.id,new Entry<T>(key));
        }
        live.keySet().retainAll(present);return true;
    }
    public synchronized T get(Key key){Entry<T> entry=live.get(key.id);return entry!=null&&entry.key.same(key)&&entry.refreshUntil==0?entry.value:null;}
    /** Only pane continuity may consume this value; it must never enter eligible candidates. */
    public synchronized T refreshing(Key key,long now){
        Entry<T> entry=live.get(key.id);
        return entry!=null&&entry.key.same(key)&&entry.refreshUntil>now?entry.value:null;
    }
    public synchronized long refreshDeadline(Key key){Entry<T> entry=live.get(key.id);return entry!=null&&entry.key.same(key)?entry.refreshUntil:0;}
    /** One reservation per live window; failed roots retry without a tight loop. */
    public synchronized Job begin(Key key,long now){
        Entry<T> entry=live.get(key.id);
        if(entry==null||!entry.key.same(key)||entry.value!=null&&entry.refreshUntil==0||inFlight.containsKey(key.id)||now<entry.retryAt)return null;
        entry.pending=++sequence;Job job=new Job(entry.key,epoch,entry.pending);inFlight.put(key.id,job);return job;
    }
    private Entry<T> current(Job job){
        Entry<T> entry=live.get(job.key.id);
        return job.epoch==epoch&&entry!=null&&entry.key.same(job.key)&&entry.pending==job.sequence?entry:null;
    }
    public synchronized boolean complete(Job job,T value,long now){
        if(inFlight.get(job.key.id)!=job)return false;inFlight.remove(job.key.id);
        Entry<T> entry=current(job);if(entry==null)return false;
        entry.pending=0;entry.value=value;entry.refreshUntil=0;entry.retryAt=value==null?now+500:0;return true;
    }
    /** No queued root work: an executor rejection relinquishes this reservation. */
    public synchronized boolean abandon(Job job){
        if(inFlight.get(job.key.id)!=job)return false;inFlight.remove(job.key.id);
        Entry<T> entry=current(job);if(entry==null)return false;entry.pending=0;return true;
    }
}

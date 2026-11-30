package com.cq.popo;
import java.util.*;
public final class WindowIdentityCacheTest {
    static int checks;
    static void check(boolean ok,String message){checks++;if(!ok)throw new AssertionError(message);}
    static WindowIdentityCache.Key key(int id,int type,int bottom){return new WindowIdentityCache.Key(id,type,0,0,709,bottom);}
    static void newestRefreshOwnsPublication(){
        WindowIdentityCache<String> cache=new WindowIdentityCache<>();WindowIdentityCache.Key key=key(7,1,680);
        cache.reconcile(Arrays.asList(key),cache.epoch());WindowIdentityCache.Job first=cache.begin(key,99);
        check(cache.complete(first,"root A",99),"initial root establishes the known window");
        cache.refreshWindow(7,100);WindowIdentityCache.Job old=cache.begin(key,100);long deadline=cache.refreshDeadline(key);
        cache.refreshWindow(7,101);
        check(cache.begin(key,101)==null,"a newer event cannot duplicate the old physical root lookup");
        check(!cache.complete(old,"root A",102),"root read before the latest same-package event cannot restore stale client geometry");
        check(cache.get(key)==null&&"root A".equals(cache.refreshing(key,102)),"stale completion preserves only the non-authorizing binding hold");
        check(cache.refreshDeadline(key)==deadline&&deadline==1300,"a repeated event cannot renew the original continuity deadline");
        WindowIdentityCache.Job current=cache.begin(key,102);
        check(current!=null&&cache.complete(current,"root B",103),"the newest root lookup may start only after the obsolete physical lookup exits");
        check("root B".equals(cache.get(key))&&cache.refreshing(key,103)==null,"only the newest verified root becomes eligible");
    }
    public static void main(String[] args){
        newestRefreshOwnsPublication();
        WindowIdentityCache<String> cache=new WindowIdentityCache<>();
        WindowIdentityCache.Key a=key(7,1,680),b=key(11,1,1448);
        long epoch=cache.epoch();check(cache.reconcile(Arrays.asList(a,b),epoch),"current scan establishes uninterrupted live windows");
        WindowIdentityCache.Job slow=cache.begin(a,10000),fast=cache.begin(b,10000);
        check(slow!=null&&fast!=null,"different windows discover independently");
        check(cache.begin(a,10001)==null,"same window has at most one discovery in flight");
        check(cache.complete(fast,"clone",11000),"other identity completes while first is blocked");
        check("clone".equals(cache.get(b))&&cache.get(a)==null,"blocked first identity does not hide known second identity");
        check(cache.reconcile(Arrays.asList(a,b),epoch),"unchanged live snapshot accepted");
        check("clone".equals(cache.get(b)),"continuous same outer identity survives arbitrary query delay");
        check(cache.begin(b,20000)==null,"known identity does not repeatedly query package/root");
        check(cache.complete(slow,"original",20000),"first discovery may finish later while continuously present");
        check("original".equals(cache.get(a)),"late continuous-window identity usable only through a new live scan");
        WindowIdentityCache.Key changed=key(7,1,681);
        cache.reconcile(Arrays.asList(changed,b),epoch);
        check(cache.get(a)==null&&cache.get(changed)==null,"outer bounds change revokes old root/client identity");
        WindowIdentityCache.Job obsolete=cache.begin(changed,21000);
        cache.reconcile(Arrays.asList(b),epoch);
        check(!cache.complete(obsolete,"removed",21500),"removed window cannot be restored by delayed root");
        cache.reconcile(Arrays.asList(changed,b),epoch);
        check(cache.get(changed)==null,"reappearing same ID requires new discovery");
        WindowIdentityCache.Job reused=cache.begin(changed,22000);
        WindowIdentityCache.Key otherType=key(7,4,681);
        cache.reconcile(Arrays.asList(otherType,b),epoch);
        check(!cache.complete(reused,"old type",22001),"type change rejects old discovery");
        check(cache.get(otherType)==null,"same numeric ID with new type does not inherit identity");
        WindowIdentityCache.Job beforeReconnect=cache.begin(otherType,23000);
        cache.invalidate();
        check(!cache.reconcile(Arrays.asList(otherType,b),epoch),"old scanner cannot recreate entries after reconnect");
        check(!cache.complete(beforeReconnect,"old service",23001),"reconnect invalidates discovery token");
        long next=cache.epoch();cache.reconcile(Arrays.asList(a,b),next);
        WindowIdentityCache.Job failed=cache.begin(a,24000);
        check(cache.complete(failed,null,24001),"unreadable root completes without approving identity");
        check(cache.get(a)==null&&cache.begin(a,24500)==null,"failed root is conservative and retry cadence is bounded");
        WindowIdentityCache.Job retry=cache.begin(a,24501);
        check(retry!=null,"failed discovery retries after bounded delay");
        check(cache.abandon(retry),"rejected no-queue executor submission releases reservation");
        WindowIdentityCache.Job submitted=cache.begin(a,24501);
        check(submitted!=null,"later fast scan can submit rejected window again");
        check(!cache.complete(retry,"rejected job",24502),"abandoned job cannot publish over its replacement");
        check(cache.complete(submitted,"current",24502),"replacement job publishes");
        cache.reconcile(Arrays.asList(a,b),next);
        check("current".equals(cache.get(new WindowIdentityCache.Key(7,1,0,0,709,680))),"keys compare values, not instances");
        WindowIdentityCache<String> physical=new WindowIdentityCache<>();long physicalEpoch=physical.epoch();
        physical.reconcile(Arrays.asList(a,b),physicalEpoch);WindowIdentityCache.Job blocked=physical.begin(a,30000);
        physical.reconcile(Arrays.asList(changed,b),physicalEpoch);
        check(physical.begin(changed,30001)==null,"changed live entry must not launch a second physical root for the same blocked window ID");
        WindowIdentityCache.Job peer=physical.begin(b,30001);
        check(peer!=null&&physical.complete(peer,"peer",30002),"blocked old mapping leaves another window's discovery independent");
        check(!physical.complete(blocked,"old mapping",30003),"old mapping completion is rejected while releasing its physical reservation");
        WindowIdentityCache.Job refreshed=physical.begin(changed,30003);
        check(refreshed!=null,"current mapping can discover after old physical root actually exits");
        physical.invalidate();physical.reconcile(Arrays.asList(changed,b),physical.epoch());
        check(physical.begin(changed,30004)==null,"reconnect cannot duplicate an unfinished physical root for the same ID");
        check(!physical.abandon(refreshed),"abandoned previous-epoch job is never eligible to publish");
        check(physical.begin(changed,30005)!=null,"physical reservation is released even when its publication epoch was revoked");
        System.out.println("WindowIdentityCacheTest: "+checks+" assertions passed");
    }
}

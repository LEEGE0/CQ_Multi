package com.cq.popo;
import java.lang.reflect.*;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.atomic.AtomicReference;

/** Runs the production cache through its public contract; no Android/Binder dependency. */
public final class WindowMetadataCacheTest {
    private static int assertions;
    private static void check(boolean value,String message){assertions++;if(!value)throw new AssertionError(message);}
    /** Reflection allows the first red run to assert the not-yet-created production feature. */
    private static final class Cache {
        final Object actual;final Method epoch,invalidate,publish,fresh;
        Cache(){
            try{
                Class<?> type=Class.forName("com.cq.popo.WindowMetadataCache");
                actual=type.getConstructor().newInstance();epoch=type.getMethod("epoch");
                invalidate=type.getMethod("invalidate");publish=type.getMethod("publish",Object.class,long.class,long.class);
                fresh=type.getMethod("fresh",long.class);
            }catch(Exception missing){throw new AssertionError("WindowMetadataCache public production contract is missing",missing);}
        }
        Object call(Method m,Object...args){try{return m.invoke(actual,args);}catch(Exception e){throw new AssertionError("production cache call failed",e);}}
        long epoch(){return (Long)call(epoch);}
        void invalidate(){call(invalidate);}
        boolean publish(Object value,long at,long expected){return (Boolean)call(publish,value,at,expected);}
        Object fresh(long now){return call(fresh,now);}
    }
    private static final class Reader {
        int queries;Object read(){queries++;return new Object();}
    }
    private static void repeatedReadsDoNotQueryReader(){
        Cache cache=new Cache();Reader reader=new Reader();Object metadata=reader.read();long e=cache.epoch();
        check(cache.publish(metadata,10000,e),"current worker publishes metadata");
        for(int i=0;i<1000;i++){
            Object value=cache.fresh(10000+i);
            if(value==null)value=reader.read();
            check(value==metadata,"cache hit preserves published identity "+i);
        }
        check(reader.queries==1,"1000 input guard reads must cause no additional metadata query");
    }
    private static void freshnessBoundaries(){
        Cache cache=new Cache();Object value=new Object();long e=cache.epoch();
        check(cache.fresh(10000)==null,"empty cache is unavailable");
        cache.publish(value,10000,e);
        check(cache.fresh(10000)==value,"capture instant is fresh");
        check(cache.fresh(11200)==value,"1200ms age is inclusive");
        check(cache.fresh(11201)==null,"older metadata cannot authorize input");
        check(cache.fresh(9999)==null,"future stamp cannot authorize input");
        cache.publish(value,0,e);check(cache.fresh(1)==null,"zero stamp is unavailable");
        cache.publish(value,-1,e);check(cache.fresh(1)==null,"negative stamp is unavailable");
    }
    private static void invalidationFencesLateWorker(){
        Cache cache=new Cache();Object old=new Object(),next=new Object();long before=cache.epoch();
        cache.publish(old,10000,before);cache.invalidate();long after=cache.epoch();
        check(after>before,"invalidation advances metadata epoch");
        check(cache.fresh(10000)==null,"invalidation immediately removes previous metadata");
        check(!cache.publish(old,10001,before),"late worker cannot republish invalidated metadata");
        check(cache.fresh(10001)==null,"rejected late publication leaves cache unavailable");
        check(cache.publish(next,10002,after),"new worker can publish current epoch");
        check(cache.fresh(10002)==next,"new metadata is usable");
        check(!cache.publish(old,10003,before)&&cache.fresh(10003)==next,"old callback cannot replace newer metadata");
        cache.invalidate();check(cache.fresh(10003)==null,"repeated invalidation clears latest publication");
    }
    private static void concurrentInvalidationFencesWorker() throws Exception {
        final Cache cache=new Cache();final long before=cache.epoch();final Object old=new Object();
        final CountDownLatch captured=new CountDownLatch(1),release=new CountDownLatch(1);
        final AtomicReference<Throwable> failure=new AtomicReference<Throwable>();
        Thread worker=new Thread(()->{try{captured.countDown();release.await();
            if(cache.publish(old,10000,before))failure.set(new AssertionError("concurrent stale worker published"));
        }catch(Throwable t){failure.set(t);}},"metadata-test-worker");
        worker.start();captured.await();cache.invalidate();release.countDown();worker.join();
        check(failure.get()==null,"synchronized publication fences concurrent invalidation");
        check(cache.fresh(10000)==null,"no stale snapshot escapes after invalidation");
    }
    public static void main(String[] args) throws Exception {
        repeatedReadsDoNotQueryReader();freshnessBoundaries();invalidationFencesLateWorker();concurrentInvalidationFencesWorker();
        System.out.println("WindowMetadataCacheTest: "+assertions+" assertions passed");
    }
}

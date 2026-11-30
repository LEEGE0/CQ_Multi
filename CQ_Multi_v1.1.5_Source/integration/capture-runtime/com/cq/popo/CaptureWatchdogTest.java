package com.cq.popo;
import android.os.SystemClock;
public final class CaptureWatchdogTest {
    static int checks;
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);checks++;}
    static final class World {
        final PopoService host=new PopoService();final PopoCaptureWatchdog watchdog;
        World(){SystemClock.set(10000);watchdog=new PopoCaptureWatchdog(host);}
        PopoCaptureWatchdog.Request begin(){host.processing=true;return watchdog.begin(host.gate.session);}
        void until(long at){host.handler.runUntil(at);}
    }
    public static void main(String[] args){
        World missing=new World();PopoCaptureWatchdog.Request lost=missing.begin();missing.until(15999);
        check(missing.host.processing&&missing.host.retries==0,"accepted request retains bounded ownership before deadline");
        missing.until(16000);check(!missing.host.processing&&missing.host.retries==1&&missing.host.delay==450,"missing callback releases processing and retries automatically at6000ms");
        check(missing.host.duelArmed,"capture retry does not revoke an armed duel clock");
        check(!lost.current()&&!lost.finish(),"late success/failure is fenced after timeout");missing.until(18000);
        check(missing.host.retries==1,"one lost callback schedules exactly one retry");

        World completed=new World();PopoCaptureWatchdog.Request delivered=completed.begin();completed.until(10100);
        check(delivered.current()&&delivered.finish(),"current successful result may enter the main dispatcher");
        completed.until(18000);check(completed.host.retries==0,"completion cancels watchdog retry");
        check(!delivered.finish(),"duplicate callbacks cannot finish twice");

        World replacement=new World();PopoCaptureWatchdog.Request older=replacement.begin();replacement.until(10100);PopoCaptureWatchdog.Request newer=replacement.begin();
        check(!older.current()&&!older.finish()&&newer.current(),"same-session request identity prevents old result from owning replacement");
        replacement.until(16000);check(replacement.host.processing&&replacement.host.processingWrites==0,"old deadline cannot clear newer processing latch");
        replacement.until(16100);check(!replacement.host.processing&&replacement.host.retries==1,"replacement retains its independent timeout");

        World stop=new World();PopoCaptureWatchdog.Request stopped=stop.begin();stop.host.gate.active=false;stop.host.gate.session++;
        stop.until(18000);check(stop.host.retries==0&&stop.host.processingWrites==0&&!stopped.finish(),"stopped session cannot retry or change processing");

        World restart=new World();PopoCaptureWatchdog.Request prior=restart.begin();restart.until(10100);restart.host.gate.session++;PopoCaptureWatchdog.Request current=restart.begin();
        check(!prior.finish()&&current.current(),"late prior-session result cannot invalidate current session request");
        restart.until(16000);check(restart.host.processingWrites==0,"prior session timeout cannot clear current capture");
        restart.until(16100);check(restart.host.retries==1,"new session still recovers its own missing callback");

        World threw=new World();PopoCaptureWatchdog.Request failed=threw.begin();threw.watchdog.cancel();threw.until(19000);
        check(!failed.current()&&!failed.finish()&&threw.host.retries==0,"submission exception cancellation cannot duplicate the host retry");

        World worker=new World();PopoCaptureWatchdog.Request started=worker.begin();check(started.current(),"worker may begin current recognition");worker.until(16000);PopoCaptureWatchdog.Request following=worker.begin();
        check(!started.finish()&&following.current()&&worker.host.processing,"recognition completing after timeout cannot release a newer request");
        System.out.println("PASS capture watchdog "+checks+" checks");
    }
}

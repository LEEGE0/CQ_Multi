package com.cq.popo;
import android.os.Handler;
import com.cq.popo.core.SessionGate;
/** Capture scheduling boundary; the watchdog is production code. */
public final class PopoService {
    public final Handler handler=new Handler();
    public final SessionGate gate=new SessionGate();
    public boolean processing=true,duelArmed=true;
    public int retries,processingWrites,delay;
    static Handler access$4(PopoService s){return s.handler;}
    static SessionGate access$5(PopoService s){return s.gate;}
    static void access$6(PopoService s,boolean value){s.processing=value;s.processingWrites++;}
    static void access$8(PopoService s,String status,int delay){s.retries++;s.delay=delay;}
}

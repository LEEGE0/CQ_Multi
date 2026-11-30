package com.cq.popo;

import android.os.Handler;
import android.util.Log;

/** A screenshot request may own the capture loop only until its bounded deadline. */
public final class PopoCaptureWatchdog {
    private static final long TIMEOUT_MS=6000;
    private final PopoService service;
    private final Handler handler;
    private Request active;
    private long sequence,lastTimedOut;

    public PopoCaptureWatchdog(PopoService service){
        this.service=service;
        handler=PopoService.access$4(service);
    }

    /** Main Handler, immediately before submitting the screenshot request. */
    public synchronized Request begin(int session){
        cancel();
        active=new Request(session,++sequence);
        if(lastTimedOut!=0){
            Log.i("CQ_Capture","retry id="+active.id+" session="+session+" after-timeout="+lastTimedOut);
            lastTimedOut=0;
        }
        handler.postDelayed(active,TIMEOUT_MS);
        return active;
    }

    /** A synchronous submission exception already follows the host's retry path. */
    public synchronized void cancel(){
        if(active!=null){handler.removeCallbacks(active);active=null;}
    }

    public final class Request implements Runnable {
        private final int session;
        private final long id;
        private Request(int session,long id){this.session=session;this.id=id;}
        /** Worker admission check; main delivery is independently checked by finish(). */
        public boolean current(){synchronized(PopoCaptureWatchdog.this){
            return active==this&&PopoService.access$5(service).running()&&
                PopoService.access$5(service).token()==session;
        }}
        /** Main Handler: exactly one result or timeout may release this request. */
        public boolean finish(){synchronized(PopoCaptureWatchdog.this){
            if(active!=this)return false;
            boolean current=current();
            handler.removeCallbacks(this);active=null;
            return current;
        }}
        @Override public void run(){
            if(!finish())return;
            synchronized(PopoCaptureWatchdog.this){lastTimedOut=id;}
            Log.w("CQ_Capture","timeout id="+id+" session="+session);
            PopoService.access$6(service,false);
            // This existing path revokes stale menus, while an armed duel clock continues.
            PopoService.access$8(service,"화면 캡처 응답 대기 · 자동 재시도",450);
        }
    }
}

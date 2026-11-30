package com.cq.popo;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;
import android.app.KeyguardManager;
import android.graphics.Path;
import android.graphics.Rect;
import android.os.Handler;
import android.os.PowerManager;
import com.cq.popo.core.Action;
import com.cq.popo.core.Observation;

/** Main-Handler delivery for the original controller's town search swipe only. */
public final class PopoTownGesture {
    private final PopoService service;
    private Pending active;

    public PopoTownGesture(PopoService service){this.service=service;}

    /** False leaves every farm/purchase action on the original gesture pipeline. */
    public boolean onAction(int token,Action action,Rect bounds,float width,float height){
        if(action.kind!=Action.Kind.SWIPE||!"town_scroll".equals(action.target))return false;
        if(active!=null&&(active.token!=token||!sameRun(active.token)))active.finish(false,false);
        if(active!=null){
            // Controller.next has already counted this newly proposed scan.
            // A second capture must not overlap or consume another scan.
            if(sameRun(token))PopoService.access$9(service).onActionCancelled(action);
            return true;
        }
        Pending next=new Pending(token,action,bounds,width,height);
        active=next;
        next.dispatch();
        return true;
    }

    /** Called before session changes and when quiz/duel input takes ownership. */
    public void reset(){if(active!=null)active.finish(false,false);}

    public boolean active(){return active!=null;}
    /** Continue captures during a swipe without advancing Controller.next a second time. */
    public boolean onObservation(Observation.Screen screen){
        Pending pending=active;if(pending==null)return false;
        if(screen!=Observation.Screen.TOWN)pending.finish(false,true);
        return true;
    }
    private boolean sameRun(int token){
        return PopoService.access$5(service).running()&&PopoService.access$5(service).token()==token;
    }

    private final class Pending {
        final int token;
        final Action action;
        final Rect bounds;
        final float width,height;
        final Handler handler=PopoService.access$4(service);
        final long generation=service.generation(),ownership=service.farmOwnership();
        final Runnable watchdog=new Runnable(){public void run(){finish(false,true);}};
        boolean finished;

        Pending(int token,Action action,Rect bounds,float width,float height){
            this.token=token;this.action=action;this.bounds=new Rect(bounds);
            this.width=width;this.height=height;
        }

        boolean current(){return active==this&&!finished&&sameRun(token)&&generation==service.generation()&&ownership==service.farmOwnership()&&!service.duelIsActive()&&bounds.equals(service.quizCurrentBounds());}
        void dispatch(){
            try {
                if(!current()||!PopoService.access$5(service).accepts(token,PopoService.access$7(service))||
                        !validDimensions()||!bounds.equals(service.quizCurrentBounds())){
                    finish(false,true);return;
                }
                PowerManager power=(PowerManager)service.getSystemService("power");
                KeyguardManager lock=(KeyguardManager)service.getSystemService("keyguard");
                if(power==null||lock==null||!power.isInteractive()||lock.isKeyguardLocked()){
                    finish(false,true);return;
                }
                float x=screenX(action.x),y=screenY(action.y),x2=screenX(action.x2),y2=screenY(action.y2);
                if(!safeSegment(x,y,x2,y2)){finish(false,true);return;}
                Path path=new Path();path.moveTo(x,y);path.lineTo(x2,y2);
                GestureDescription gesture=new GestureDescription.Builder().addStroke(
                        new GestureDescription.StrokeDescription(path,0,action.duration)).build();
                AccessibilityService.GestureResultCallback callback=new AccessibilityService.GestureResultCallback(){
                    public void onCompleted(GestureDescription g){finish(true,true);}
                    public void onCancelled(GestureDescription g){finish(false,true);}
                };
                // Acceptance is not completion. Some Android/service failure paths
                // never deliver a result; that must not own the capture loop forever.
                handler.postDelayed(watchdog,(long)action.duration+3000L);
                if(!service.submitGesture(gesture,callback,handler,()->{
                    if(current()){handler.removeCallbacks(watchdog);handler.postDelayed(watchdog,(long)action.duration+1000L);}
                },()->current()&&service.physicalAllowed(),false))finish(false,true);
            } catch(RuntimeException failure){finish(false,true);}
        }

        boolean validDimensions(){
            return !bounds.isEmpty()&&finite(width)&&finite(height)&&width>0&&height>0&&action.duration>0;
        }
        float screenX(float x){return bounds.left+x*bounds.width()/width;}
        float screenY(float y){return bounds.top+y*bounds.height()/height;}
        boolean safeSegment(float x,float y,float x2,float y2){
            if(!finite(x)||!finite(y)||!finite(x2)||!finite(y2)||
                    x<bounds.left||x>=bounds.right||x2<bounds.left||x2>=bounds.right||
                    y<bounds.top||y>=bounds.bottom||y2<bounds.top||y2>=bounds.bottom)return false;
            return true;
        }
        boolean finite(float value){return !Float.isNaN(value)&&!Float.isInfinite(value);}

        void finish(boolean delivered,boolean resume){
            if(finished)return;
            boolean owns=current();finished=true;handler.removeCallbacks(watchdog);
            if(active!=this)return;
            active=null;
            if(!owns)return;
            if(!delivered)PopoService.access$9(service).onActionCancelled(action);
            if(resume){
                if(!delivered)PopoService.access$10(service,"마을 스크롤 재시도 · 자동으로 계속");
                PopoService.access$11(service,delivered?action.delay:300);
            }
        }
    }
}

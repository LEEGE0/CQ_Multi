package com.cq.popo;
import android.accessibilityservice.*;
import android.graphics.Rect;
import android.os.*;
import android.app.KeyguardManager;
import android.widget.LinearLayout;
import com.cq.popo.core.*;
import java.util.*;
/** Private boundary model: admission queues, drain revalidates, physical calls stay observable. */
public final class PopoService extends AccessibilityService {
    public interface Guard { boolean allowed(); }
    public final Handler handler=new Handler();public final SessionGate gate=new SessionGate();
    public final Controller controller=new Controller();public final PowerManager power=new PowerManager();
    public final KeyguardManager lock=new KeyguardManager();public final LinearLayout panel=new LinearLayout();
    public Rect bounds=new Rect(0,0,1170,540);public String foreground="game",status="";
    public int schedules,scheduledDelay=-1,dropped;public long scheduledAt,paneGeneration=1,ownership=1;
    public boolean reject,throwDispatch,duel,physical=true;
    public final List<GestureResultCallback> callbacks=new ArrayList<GestureResultCallback>();
    public final List<GestureDescription> gestures=new ArrayList<GestureDescription>();
    private final List<Queued> queued=new ArrayList<Queued>();
    private static final class Queued {
        final GestureDescription gesture;final GestureResultCallback callback;final Handler handler;
        final Runnable accepted;final Guard guard;
        Queued(GestureDescription g,GestureResultCallback c,Handler h,Runnable a,Guard guard){gesture=g;callback=c;handler=h;accepted=a;this.guard=guard;}
    }
    public boolean submitGesture(GestureDescription g,GestureResultCallback callback,Handler h,Runnable accepted,Guard current,boolean repeat){
        if(throwDispatch)throw new IllegalStateException("queue disconnected");
        if(reject)return false;
        queued.add(new Queued(g,callback,h,accepted,current));return true;
    }
    public int queued(){return queued.size();}
    public void drain(){
        List<Queued> snapshot=new ArrayList<Queued>(queued);queued.clear();
        for(Queued q:snapshot){
            if(!q.guard.allowed()){dropped++;q.callback.onCancelled(q.gesture);continue;}
            if(dispatchGesture(q.gesture,q.callback,q.handler)&&q.accepted!=null)q.accepted.run();
        }
    }
    public boolean dispatchGesture(GestureDescription g,GestureResultCallback callback,Handler h){gestures.add(g);callbacks.add(callback);return true;}
    public long generation(){return paneGeneration;}
    public long farmOwnership(){return ownership;}
    public boolean duelIsActive(){return duel;}
    public boolean physicalAllowed(){return physical;}
    public Object getSystemService(String name){if("power".equals(name))return power;if("keyguard".equals(name))return lock;return null;}
    public Rect quizCurrentBounds(){return new Rect(bounds);}
    public static Handler access$4(PopoService s){return s.handler;}
    public static SessionGate access$5(PopoService s){return s.gate;}
    public static String access$7(PopoService s){return s.foreground;}
    public static Controller access$9(PopoService s){return s.controller;}
    public static LinearLayout access$2(PopoService s){return s.panel;}
    public static void access$10(PopoService s,String message){s.status=message;}
    public static void access$11(PopoService s,int delay){s.schedules++;s.scheduledDelay=delay;s.scheduledAt=SystemClock.uptimeMillis()+delay;}
}

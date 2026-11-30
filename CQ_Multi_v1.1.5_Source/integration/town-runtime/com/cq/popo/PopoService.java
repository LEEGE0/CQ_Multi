package com.cq.popo;
import android.accessibilityservice.*;
import android.graphics.Rect;
import android.os.*;
import android.app.KeyguardManager;
import android.widget.LinearLayout;
import com.cq.popo.core.*;
import java.util.*;
/** Immediate broker/Android boundary: PopoTownGesture is the production Java source.
 * Delayed shared-broker admission is covered separately by test_multi_town.py. */
public final class PopoService extends AccessibilityService {
    public interface Guard { boolean allowed(); }
    public final Handler handler=new Handler();public final SessionGate gate=new SessionGate();
    public final Controller controller=new Controller();public final PowerManager power=new PowerManager();
    public final KeyguardManager lock=new KeyguardManager();public final LinearLayout panel=new LinearLayout();
    public Rect bounds=new Rect(40,10,1576,720);public String foreground="game",status="";
    public int schedules,scheduledDelay=-1;public long scheduledAt,paneGeneration=1,ownership=1;
    public boolean reject,throwDispatch,duel,physical=true;
    public final List<GestureResultCallback> callbacks=new ArrayList<>();
    public final List<GestureDescription> gestures=new ArrayList<>();
    public boolean submitGesture(GestureDescription g,GestureResultCallback callback,Handler h,
            Runnable accepted,Guard current,boolean repeat){
        if(!current.allowed()){callback.onCancelled(g);return false;}
        boolean dispatched=dispatchGesture(g,callback,h);
        if(dispatched&&accepted!=null)accepted.run();
        return dispatched;
    }
    public boolean dispatchGesture(GestureDescription g,GestureResultCallback callback,Handler h){
        if(throwDispatch)throw new IllegalStateException("dispatch service disconnected");
        gestures.add(g);callbacks.add(callback);return !reject;
    }
    public long generation(){return paneGeneration;}
    public long farmOwnership(){return ownership;}
    public boolean duelIsActive(){return duel;}
    public boolean physicalAllowed(){return physical&&gate.running();}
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

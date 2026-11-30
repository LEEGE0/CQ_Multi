package com.cq.popo;
import android.accessibilityservice.*;
import android.app.KeyguardManager;
import android.os.*;
import android.graphics.Rect;
import android.widget.LinearLayout;
import com.cq.popo.core.*;
import java.util.ArrayList;
/** The Android/service boundary only; the production bridge and coordinator remain real. */
public final class PopoService extends AccessibilityService {
    public final Handler handler=new Handler();public final SessionGate gate=new SessionGate();public final Controller controller=new Controller();
    public final PowerManager power=new PowerManager();public final KeyguardManager lock=new KeyguardManager();
    public Rect bounds=new Rect(0,0,768,432);public LinearLayout panel;
    public final ArrayList<String> events=new ArrayList<String>();public int attempts,pauses,schedules;public boolean accepts=true,duelArmed=true;
    public GestureDescription last;public GestureResultCallback callback;private Handler callbackHandler;
    public static LinearLayout access$2(PopoService s){return s.panel;}public static Handler access$4(PopoService s){return s.handler;}
    public static SessionGate access$5(PopoService s){return s.gate;}public static String access$7(PopoService s){return "game";}
    public static Controller access$9(PopoService s){return s.controller;}public static void access$10(PopoService s,String message){}
    public static void access$11(PopoService s,int delay){s.schedules++;}
    public void duelPauseForQuiz(){events.add("pause");pauses++;duelArmed=false;}
    public Rect quizCurrentBounds(){return new Rect(bounds);}
    @Override public Object getSystemService(String name){return "power".equals(name)?power:"keyguard".equals(name)?lock:null;}
    @Override public boolean dispatchGesture(GestureDescription gesture,GestureResultCallback result,Handler h){events.add("dispatch");attempts++;if(!accepts)return false;last=gesture;callback=result;callbackHandler=h;return true;}
    public void complete(boolean delivered){final GestureResultCallback c=callback;final GestureDescription g=last;callback=null;if(c!=null)callbackHandler.post(()->{if(delivered)c.onCompleted(g);else c.onCancelled(g);});}
}

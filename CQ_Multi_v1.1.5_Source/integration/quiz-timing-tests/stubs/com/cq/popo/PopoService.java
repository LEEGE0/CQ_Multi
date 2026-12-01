package com.cq.popo;
import android.accessibilityservice.*;
import android.app.KeyguardManager;
import android.os.*;
import android.graphics.Rect;
import android.widget.LinearLayout;
import com.cq.duel.TouchController;
import com.cq.popo.core.*;
import java.util.ArrayList;
/** Android/service boundary only; PopoQuizBridge, QuizIntegration and QuizEvidence stay real. */
public final class PopoService extends AccessibilityService {
    public final Handler handler=new Handler();public final SessionGate gate=new SessionGate();public final Controller controller=new Controller();
    public final PowerManager power=new PowerManager();public final KeyguardManager lock=new KeyguardManager();
    public final QuizSnapshot.Recognition recognition=new QuizSnapshot.Recognition();
    public Rect bounds=new Rect(0,0,768,432);public LinearLayout panel;
    public final ArrayList<Long> dispatchedAt=new ArrayList<Long>();public final ArrayList<Integer> quizSchedules=new ArrayList<Integer>();
    public int legacySchedules;
    public GestureDescription last;public GestureResultCallback callback;private Handler callbackHandler;
    public static LinearLayout access$2(PopoService s){return s.panel;}public static Handler access$4(PopoService s){return s.handler;}
    public static SessionGate access$5(PopoService s){return s.gate;}public static String access$7(PopoService s){return "game";}
    public static Controller access$9(PopoService s){return s.controller;}public static void access$10(PopoService s,String message){}
    public static void access$11(PopoService s,int delay){s.legacySchedules++;}
    public QuizSnapshot.Recognition quizRecognition(){return recognition;}
    void scheduleQuizCapture(int delay){quizSchedules.add(delay);}
    public void duelPauseForQuiz(){}
    public Rect quizCurrentBounds(){return new Rect(bounds);}
    @Override public Object getSystemService(String name){return "power".equals(name)?power:"keyguard".equals(name)?lock:null;}
    @Override public boolean dispatchGesture(GestureDescription g,GestureResultCallback c,Handler h){throw new AssertionError("quiz uses submitGesture");}
    public boolean submitGesture(GestureDescription gesture,GestureResultCallback result,Handler h,Runnable accepted,TouchController.Guard guard,boolean repeat){
        if(!guard.allowed())return false;
        dispatchedAt.add(SystemClock.uptimeMillis());last=gesture;callback=result;callbackHandler=h;if(accepted!=null)accepted.run();return true;
    }
    public void complete(boolean delivered){final GestureResultCallback c=callback;final GestureDescription g=last;callback=null;if(c!=null)callbackHandler.post(()->{if(delivered)c.onCompleted(g);else c.onCancelled(g);});}
}

package com.cq.popo;
import android.accessibilityservice.AccessibilityService;
import android.graphics.Rect;
import android.os.Handler;
import android.widget.LinearLayout;
import com.cq.popo.core.Controller;
import com.cq.popo.core.SessionGate;
/** Compile-only original APK API. NEVER package this class. */
public abstract class PopoService extends AccessibilityService {
    public static PopoService instance;
    public void duelPauseForQuiz(){}
    public boolean duelIsActive(){return false;}
    public void stopRun(){}
    public void stopAndHidePanel(){}
    static LinearLayout access$2(PopoService s){return null;}
    static Handler access$4(PopoService s){return null;}
    static SessionGate access$5(PopoService s){return null;}
    static void access$6(PopoService s,boolean processing){}
    static String access$7(PopoService s){return null;}
    static void access$8(PopoService s,String message,int delay){}
    static Controller access$9(PopoService s){return null;}
    static void access$10(PopoService s,String message){}
    static void access$11(PopoService s,int delay){}
    public Rect quizCurrentBounds(){return null;}
}

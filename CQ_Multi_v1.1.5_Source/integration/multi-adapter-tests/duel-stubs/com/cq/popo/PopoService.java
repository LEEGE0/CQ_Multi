package com.cq.popo;
import android.accessibilityservice.AccessibilityService;import android.content.res.AssetManager;import android.os.*;import android.app.KeyguardManager;import android.graphics.Rect;import android.view.*;import android.view.accessibility.*;import android.widget.LinearLayout;import com.cq.popo.core.*;import java.util.*;
public class PopoService extends AccessibilityService {
 public boolean submitGesture(android.accessibilityservice.GestureDescription g,GestureResultCallback c,Handler h,Runnable accepted,com.cq.duel.TouchController.Guard valid,boolean repeat){if(!valid.allowed()){h.post(()->c.onCancelled(g));return true;}boolean sent=dispatchGesture(g,c,h);if(sent&&accepted!=null)accepted.run();if(!sent)h.post(()->c.onCancelled(g));return true;}
 public boolean windowVisible(){probeThread();for(AccessibilityWindowInfo w:windows)if(w.getId()==1&&w.getRoot()!=null&&"game".contentEquals(w.getRoot().getPackageName()))return true;return false;}
 public int windowId(){return 1;}

 public boolean attached,enabled;public final Handler handler=new Handler(Looper.getMainLooper());public final SessionGate gate=new SessionGate();public final Controller controller=new Controller();public final LinearLayout panel=new LinearLayout();public final PowerManager power=new PowerManager();public final KeyguardManager lock=new KeyguardManager();public final Display display=new Display();public Rect gameBounds=new Rect(0,0,1170,540);public String foreground="game",status="";public int scheduled=-1;public List<AccessibilityWindowInfo> windows=new ArrayList<>();
 public PopoService(){windows.add(new AccessibilityWindowInfo(1,"game"));}
 private void attached(){if(!attached)throw new AssertionError("Context API before service attach");}
 public Object getSystemService(String key){attached();if(key.equals("power"))return power;if(key.equals("keyguard"))return lock;if(key.equals("window"))return (WindowManager)()->display;return null;}
 public AssetManager getAssets(){attached();return new AssetManager();}
 public int foregroundQueries;
 private void probeThread(){if(!ControlledExecutor.executing)throw new AssertionError("foreground Binder probe ran outside its executor");foregroundQueries++;}
 public List<AccessibilityWindowInfo> getWindows(){attached();probeThread();return windows;}public AccessibilityNodeInfo getRootInActiveWindow(){attached();probeThread();return windows.isEmpty()?null:windows.get(0).getRoot();}
 public Rect canonicalOverlay(){return panel.visibility==0?new Rect(panel.x,panel.y,panel.x+panel.width,panel.y+panel.height):new Rect();}
 public Rect quizCurrentBounds(){return new Rect(gameBounds);}
 public static LinearLayout access$2(PopoService s){return null;}public static Handler access$4(PopoService s){return s.handler;}public static SessionGate access$5(PopoService s){return s.gate;}public static String access$7(PopoService s){return s.foreground;}public static Controller access$9(PopoService s){return s.controller;}public static void access$10(PopoService s,String text){s.status=text;}public static void access$11(PopoService s,int delay){s.scheduled=delay;}
}

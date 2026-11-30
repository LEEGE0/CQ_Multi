package com.cq.popo;
import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;
import android.os.Handler;
import com.cq.duel.TouchController;
/** Boundary model: submission succeeds before actual Android acceptance. */
public class PopoService extends AccessibilityService {
 public final boolean deferred;public PopoService(){this(true);}public PopoService(boolean deferred){this.deferred=deferred;}
 public GestureDescription queued; public GestureResultCallback queuedCallback;public Handler queuedHandler;public Runnable accepted;public TouchController.Guard current;public int submissions;
 public boolean submitGesture(GestureDescription g,GestureResultCallback c,Handler h,Runnable a,TouchController.Guard valid,boolean repeat){submissions++;if(!deferred){if(!valid.allowed())return false;boolean sent=dispatchGesture(g,c,h);if(sent&&a!=null)a.run();return sent;}queued=g;queuedCallback=c;queuedHandler=h;accepted=a;current=valid;return true;}
 public void inject(){GestureDescription g=queued;GestureResultCallback c=queuedCallback;Handler h=queuedHandler;Runnable a=accepted;TouchController.Guard valid=current;queued=null;if(valid.allowed()){if(dispatchGesture(g,c,h)&&a!=null)a.run();}else c.onCancelled(g);}
}

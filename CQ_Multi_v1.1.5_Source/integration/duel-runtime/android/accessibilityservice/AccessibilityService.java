package android.accessibilityservice;
import android.os.Handler;
import android.os.SystemClock;
import java.util.ArrayList;
/** Models accepted in-flight requests and cancellation when another is injected. */
public class AccessibilityService extends android.content.Context {
    public final ArrayList<GestureResultCallback> callbacks=new ArrayList<GestureResultCallback>();
    public final ArrayList<GestureDescription> gestures=new ArrayList<GestureDescription>();
    public final ArrayList<Long> attemptTimes=new ArrayList<Long>(),acceptedTimes=new ArrayList<Long>();
    public int attempts,overlapCancellations;public boolean accepts=true,inFlight;
    public GestureDescription last;public GestureResultCallback callback;private Handler callbackHandler;
    public Runnable onDispatch;
    public boolean dispatchGesture(GestureDescription gesture,GestureResultCallback result,Handler handler){
        attempts++;attemptTimes.add(SystemClock.uptimeMillis());
        if(!accepts)return false;
        if(inFlight){overlapCancellations++;finish(false);}
        last=gesture;callback=result;callbackHandler=handler;inFlight=true;
        callbacks.add(result);gestures.add(gesture);acceptedTimes.add(SystemClock.uptimeMillis());
        if(onDispatch!=null)onDispatch.run();
        return true;
    }
    public static class GestureResultCallback {
        public void onCompleted(GestureDescription g){}
        public void onCancelled(GestureDescription g){}
    }
    private void finish(boolean completed){
        final GestureResultCallback result=callback;final GestureDescription gesture=last;Handler handler=callbackHandler;
        inFlight=false;callback=null;callbackHandler=null;
        if(result==null)return;
        Runnable notification=()->{if(completed)result.onCompleted(gesture);else result.onCancelled(gesture);};
        if(handler==null)notification.run();else handler.post(notification);
    }
    /** Native UP occurred but Android lost only the result callback. */
    public void completeWithoutCallback(){inFlight=false;callback=null;callbackHandler=null;}
    public void complete(){finish(true);}
    public void cancel(){finish(false);}
}

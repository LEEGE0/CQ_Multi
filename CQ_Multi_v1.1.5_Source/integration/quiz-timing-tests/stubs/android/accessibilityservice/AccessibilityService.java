package android.accessibilityservice;
import android.os.Handler;
public abstract class AccessibilityService {
    public Object getSystemService(String name){return null;}
    public abstract boolean dispatchGesture(GestureDescription gesture,GestureResultCallback callback,Handler handler);
    public static class GestureResultCallback {public void onCompleted(GestureDescription g){}public void onCancelled(GestureDescription g){}}
}

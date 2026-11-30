package android.accessibilityservice;import android.os.Handler;
public class AccessibilityService {public static class GestureResultCallback {public void onCompleted(GestureDescription g){}public void onCancelled(GestureDescription g){}}public boolean dispatchGesture(GestureDescription g,GestureResultCallback c,Handler h){return false;}}

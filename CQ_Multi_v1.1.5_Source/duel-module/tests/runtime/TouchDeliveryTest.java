import com.cq.duel.*;
import android.os.Handler;
import android.os.SystemClock;
import android.accessibilityservice.*;
import android.graphics.Path;
import java.util.*;

/** AOSP-derived pointer rules distinguish independent taps from multi-touch. */
public final class TouchDeliveryTest {
    private static int assertions;
    private static void check(boolean value,String label){if(!value)throw new AssertionError(label);assertions++;}
    private static List<String> actions(GestureDescription gesture){
        TreeSet<Long> times=new TreeSet<Long>();
        for(GestureDescription.StrokeDescription s:gesture.strokes){times.add(s.start);times.add(s.start+s.duration);}
        ArrayList<Integer> active=new ArrayList<Integer>();ArrayList<String> out=new ArrayList<String>();
        // MotionEventInjector processes end-of-path before start-of-path at each time.
        for(long time:times){
            for(int i=0;i<gesture.strokes.size();i++){
                GestureDescription.StrokeDescription s=gesture.strokes.get(i);
                if(s.start+s.duration==time && active.contains(i)){
                    out.add((active.size()==1?"UP":"POINTER_UP")+"("+i+")");active.remove(Integer.valueOf(i));
                }
            }
            for(int i=0;i<gesture.strokes.size();i++)if(gesture.strokes.get(i).start==time){
                out.add((active.isEmpty()?"DOWN":"POINTER_DOWN")+"("+i+")");active.add(i);
            }
        }
        return out;
    }
    private static GestureDescription.StrokeDescription stroke(long start){Path p=new Path();p.moveTo(1,1);return new GestureDescription.StrokeDescription(p,start,35);}
    public static void main(String[] args){
        GestureDescription simultaneous=new GestureDescription.Builder().addStroke(stroke(0)).addStroke(stroke(0)).build();
        check(actions(simultaneous).equals(Arrays.asList("DOWN(0)","POINTER_DOWN(1)","POINTER_UP(0)","UP(1)")),"control proves simultaneous A has no standalone UP");
        for(int interval:new int[]{80,120,2000}){
            SystemClock.reset();Handler handler=new Handler();AccessibilityService service=new AccessibilityService();Config config=new Config();config.intervalMs=interval;
            TouchController touch=new TouchController(service,handler,()->true);touch.configure(config,2340,1080);touch.combat(true);handler.runUntil(0);
            GestureDescription g=service.last;
            check(g!=null && g.strokes.size()==2,"both points are in the accepted gesture");
            check(g.strokes.get(0).start==0 && g.strokes.get(1).start==Math.min(60,interval/2),"A and B have distinct scheduled phases");
            check(g.strokes.get(0).duration==35 && g.strokes.get(1).duration==35,"each tap retains a 35ms press");
            check(g.strokes.get(0).start+35<g.strokes.get(1).start,"A fully releases before B starts");
            check(g.strokes.get(1).start+35<interval,"B releases before the next normal cycle");
            check(g.strokes.get(1).start+35<=95,"accepted pair has at most95ms of scheduled work even at a long interval");
            check(actions(g).equals(Arrays.asList("DOWN(0)","UP(0)","DOWN(1)","UP(1)")),"both points receive independent DOWN and UP");
            check(Math.round(g.strokes.get(0).path.x)==config.ax && Math.round(g.strokes.get(1).path.y)==config.by,"settings map to the display without swapping points");
            touch.stop();
        }
        System.out.println("PASS TouchDeliveryTest: "+assertions+" assertions");
    }
}

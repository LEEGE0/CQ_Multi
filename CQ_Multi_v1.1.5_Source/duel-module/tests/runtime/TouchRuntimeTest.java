import com.cq.duel.*;
import android.os.Handler;
import android.os.SystemClock;
import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;

/** Executes the real controller against timed Android request/callback boundaries. */
public final class TouchRuntimeTest {
    private static int assertions;
    private static void check(boolean value,String label){if(!value)throw new AssertionError(label);assertions++;}
    private static TouchController controller(AccessibilityService service,Handler handler,TouchController.Guard guard){
        return new TouchController(service,handler,guard,guard,null,bound->0);
    }
    public static void main(String[] args){
        SystemClock.reset();Handler h=new Handler();AccessibilityService s=new AccessibilityService();Config c=new Config();
        TouchController touch=controller(s,h,()->true);touch.configure(c,2340,1080);int[] accepted={0};
        touch.menu(820,468,()->accepted[0]++);
        check(accepted[0]==0 && s.attempts==0,"accepted action waits for actual dispatch");h.runUntil(199);
        check(s.attempts==0,"menu does not dispatch before the random-delay minimum");h.runUntil(200);
        check(s.attempts==1 && accepted[0]==1,"accepted menu reports exactly once");
        check(s.last.strokes.size()==1 && Math.round(s.last.strokes.get(0).path.x)==1640,"menu maps independently of combat viewport");
        h.runUntil(235);s.complete();h.runUntil(235);check(accepted[0]==1,"completion does not report acceptance twice");
        s.accepts=false;touch.menu(820,468,()->accepted[0]++);h.runUntil(435);
        check(s.attempts==2 && accepted[0]==1,"rejected dispatch cannot report accepted START");touch.stop();

        SystemClock.reset();Handler staleHandler=new Handler();AccessibilityService staleService=new AccessibilityService();TouchController stale=controller(staleService,staleHandler,()->true);stale.configure(c,2340,1080);
        int[] staleAccepted={0};stale.menu(820,468,()->staleAccepted[0]++);stale.stop();staleHandler.runUntil(1000);
        check(staleService.attempts==0 && staleAccepted[0]==0,"stop fences queued menu and its START callback");

        SystemClock.reset();Handler startHandler=new Handler();AccessibilityService startService=new AccessibilityService();TouchController start=controller(startService,startHandler,()->true);start.configure(c,2340,1080);int[] starts={0};
        start.menu(890,486,()->{starts[0]++;start.combat(true);});startHandler.runUntil(200);
        check(starts[0]==1 && startService.attempts==1,"accepted START can arm pre-taps immediately");
        startHandler.runUntil(234);check(startService.attempts==1,"START and first combat pair cannot overlap");
        startHandler.runUntil(235);startService.complete();startHandler.runUntil(235);
        check(startService.attempts==2,"first combat pair follows START completion without a loading capture");
        check(startService.overlapCancellations==0,"arming at START acceptance does not cancel START");start.stop();

        SystemClock.reset();Handler raceHandler=new Handler();AccessibilityService raceService=new AccessibilityService();TouchController race=controller(raceService,raceHandler,()->true);race.configure(c,2340,1080);int[] raceAccepted={0};
        raceService.onDispatch=()->race.stop();race.menu(890,486,()->raceAccepted[0]++);raceHandler.runUntil(200);
        check(raceService.attempts==1 && raceAccepted[0]==0,"epoch change during dispatch fences accepted callback");raceHandler.runUntil(2000);
        check(raceService.attempts==1,"stale accepted START cannot rearm a stopped controller");

        SystemClock.reset();Handler oldHandler=new Handler();AccessibilityService oldService=new AccessibilityService();TouchController old=controller(oldService,oldHandler,()->true);old.configure(c,2340,1080);
        old.combat(true);oldHandler.runUntil(0);AccessibilityService.GestureResultCallback oldCallback=oldService.callbacks.get(0);GestureDescription oldGesture=oldService.gestures.get(0);
        old.stop();old.combat(true);oldHandler.runUntil(0);int before=oldService.attempts;
        oldCallback.onCompleted(oldGesture);oldCallback.onCancelled(oldGesture);oldHandler.runUntil(120);
        check(oldService.attempts==before,"late callbacks cannot release a newer in-flight request");
        old.stop();oldHandler.runUntil(5000);check(oldService.attempts==before,"stop removes retry and watchdog work");

        SystemClock.reset();Handler guardHandler=new Handler();AccessibilityService guardService=new AccessibilityService();int[] checks={0};boolean[] unstable={true};
        TouchController guarded=controller(guardService,guardHandler,()->{checks[0]++;return !unstable[0] || checks[0]==1;});guarded.configure(c,2340,1080);
        guarded.combat(true);guardHandler.runUntil(0);check(guardService.attempts==0,"guard reversal before dispatch sends no gesture");
        unstable[0]=false;guarded.combat(true);guardHandler.runUntil(0);check(guardService.attempts==1,"fresh valid authorization can rearm after guard reversal");guarded.stop();

        SystemClock.reset();Handler boundsHandler=new Handler();AccessibilityService boundsService=new AccessibilityService();TouchController bounds=controller(boundsService,boundsHandler,()->true);bounds.configure(c,2340,1080);
        bounds.absolute(-1,100);bounds.absolute(2340,100);bounds.absolute(100,1080);boundsHandler.runUntil(0);
        check(boundsService.attempts==0,"external module coordinates must remain inside display");
        bounds.absolute(120,240);boundsHandler.runUntil(200);check(boundsService.attempts==1,"valid external module tap still works");bounds.stop();
        System.out.println("PASS TouchRuntimeTest: "+assertions+" assertions");
    }
}

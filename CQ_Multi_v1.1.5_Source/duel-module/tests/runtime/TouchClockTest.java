import com.cq.duel.*;
import com.cq.duel.core.*;
import android.os.Handler;
import android.os.SystemClock;
import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;

/** Backpressure is tested as delivery state, not as unlimited dispatch attempts. */
public final class TouchClockTest {
    private static int assertions;
    private static void check(boolean value,String label){if(!value)throw new AssertionError(label);assertions++;}
    private static TouchController controller(AccessibilityService s,Handler h){TouchController t=new TouchController(s,h,()->true);t.configure(new Config(),2340,1080);return t;}
    public static void main(String[] args){
        SystemClock.reset();Handler h=new Handler();AccessibilityService s=new AccessibilityService();TouchController touch=controller(s,h);
        touch.combat(true);h.runUntil(0);check(s.attempts==1,"loading starts first pair immediately");
        for(int i=0;i<20;i++){
            long at=i*120L;h.runUntil(at+95);s.complete();h.runUntil(at+95);
            check(s.attempts==i+1,"early completion waits only for the original cadence deadline");
            touch.refreshCombat();h.runUntil(at+119);check(s.attempts==i+1,"refreshing the same combat intent does not restart the timer");
            h.runUntil(at+120);check(s.attempts==i+2,"normal next pair remains at absolute 120ms cadence");
        }
        check(s.overlapCancellations==0,"normal cadence never cancels its previous pair");touch.stop();

        SystemClock.reset();Handler delayedHandler=new Handler();AccessibilityService delayedService=new AccessibilityService();
        CombatInputGate gate=new CombatInputGate();gate.begin();gate.observeForeground(CombatInputGate.Foreground.GAME);gate.updateGeometry(2340,1080);gate.arm(DuelEngine.Screen.LOADING);
        InputLease lease=new InputLease();lease.acceptFrame(1,1);
        TouchController delayed=new TouchController(delayedService,delayedHandler,()->gate.commandsAllowed()&&lease.fresh(SystemClock.uptimeMillis()),()->gate.combatAllowed());delayed.configure(new Config(),2340,1080);delayed.combat(true);delayedHandler.runUntil(0);
        lease.invalidate();gate.observeForeground(CombatInputGate.Foreground.UNKNOWN);delayedHandler.runUntil(200);
        check(delayedService.attempts==1,"unfinished system request cannot be cancelled by the 120ms timer");
        // No BATTLE observation has happened: the only metadata is UNKNOWN,
        // and the command capture is invalid. Completion alone advances input.
        delayedService.complete();delayedHandler.runUntil(200);
        check(delayedService.attempts==2,"overdue next pair resumes at200 while still UNKNOWN without a valid capture");
        delayedHandler.runUntil(200);check(delayedService.attempts==2,"overdue completion emits one pair without a catch-up burst");
        delayedHandler.runUntil(250);gate.arm(DuelEngine.Screen.BATTLE);delayed.refreshCombat();delayedHandler.runUntil(250);
        check(delayedService.attempts==2,"later battle recognition refreshes intent without replacing the accepted pair");
        delayedHandler.runUntil(295);delayedService.complete();delayedHandler.runUntil(319);
        check(delayedService.attempts==2,"battle refresh does not pull the original320ms deadline forward");
        delayedHandler.runUntil(320);check(delayedService.attempts==3,"battle refresh does not postpone the original320ms deadline");
        check(delayedService.overlapCancellations==0,"handoff backpressure causes no self cancellation");
        delayed.stop();gate.stop();

        SystemClock.reset();Handler cancelledHandler=new Handler();AccessibilityService cancelledService=new AccessibilityService();TouchController cancelled=controller(cancelledService,cancelledHandler);cancelled.combat(true);cancelledHandler.runUntil(0);
        cancelledHandler.runUntil(40);cancelledService.cancel();cancelledHandler.runUntil(40);
        cancelledHandler.runUntil(59);check(cancelledService.attempts==1,"cancel retry has a short bounded delay");
        cancelledHandler.runUntil(60);check(cancelledService.attempts==2,"cancelled pair retries after 20ms without screen classification");
        check(cancelledService.overlapCancellations==0,"cancel retry starts after the old request ended");cancelled.stop();

        SystemClock.reset();Handler rejectedHandler=new Handler();AccessibilityService rejectedService=new AccessibilityService();rejectedService.accepts=false;TouchController rejected=controller(rejectedService,rejectedHandler);rejected.combat(true);
        rejectedHandler.runUntil(120L*39);check(rejectedService.attempts==40,"rejected requests retry at interval without exhaustion");rejected.stop();int rejectedBefore=rejectedService.attempts;rejectedHandler.advance(5000);
        check(rejectedService.attempts==rejectedBefore,"explicit stop ends rejected-request retries");

        SystemClock.reset();Handler lostHandler=new Handler();AccessibilityService lostService=new AccessibilityService();TouchController lost=controller(lostService,lostHandler);lost.combat(true);lostHandler.runUntil(0);
        AccessibilityService.GestureResultCallback oldest=lostService.callbacks.get(0);GestureDescription oldestGesture=lostService.gestures.get(0);
        lostHandler.runUntil(1499);check(lostService.attempts==1,"ordinary backpressure does not expire before watchdog");
        lostHandler.runUntil(1600);check(lostService.attempts==2,"missing callback recovers at the bounded watchdog");
        oldest.onCompleted(oldestGesture);oldest.onCancelled(oldestGesture);lostHandler.runUntil(2000);
        check(lostService.attempts==2,"expired request callbacks cannot release current watchdog request");
        for(int i=0;i<5;i++){lostHandler.advance(1600);check(lostService.attempts>=i+3,"lost callbacks retry without an exhaustion count");}
        lost.stop();int lostBefore=lostService.attempts;lostHandler.advance(10000);check(lostService.attempts==lostBefore,"watchdog cannot revive stopped combat");

        SystemClock.reset();Handler copiedHandler=new Handler();AccessibilityService copiedService=new AccessibilityService();Config copiedConfig=new Config();int originalAx=copiedConfig.ax;TouchController copied=new TouchController(copiedService,copiedHandler,()->true);copied.configure(copiedConfig,2340,1080);copied.combat(true);copiedHandler.runUntil(0);copiedConfig.ax=900;
        copiedHandler.runUntil(95);copiedService.complete();copiedHandler.runUntil(120);
        check(Math.round(copiedService.last.strokes.get(0).path.x)==originalAx,"running controller keeps copied coordinate settings");copied.stop();

        SystemClock.reset();Handler wrongHandler=new Handler();AccessibilityService wrongService=new AccessibilityService();boolean[] allowed={true};TouchController wrong=new TouchController(wrongService,wrongHandler,()->allowed[0]);wrong.configure(new Config(),2340,1080);wrong.combat(true);wrongHandler.runUntil(0);
        wrongHandler.runUntil(95);wrongService.complete();wrongHandler.runUntil(95);allowed[0]=false;wrongHandler.runUntil(120);
        check(wrongService.attempts==1,"actual authorization loss prevents the next combat request");
        wrongHandler.advance(3000);check(wrongService.attempts==1,"authorization loss cannot be undone by a timer");wrong.stop();
        // Queue a refresh while unarmed, then let LOADING establish intent before
        // the input handler runs. A caller-thread boolean snapshot would lose it.
        SystemClock.reset();Handler refreshHandler=new Handler();AccessibilityService refreshService=new AccessibilityService();
        CombatInputGate refreshGate=new CombatInputGate();refreshGate.begin();refreshGate.observeForeground(CombatInputGate.Foreground.GAME);refreshGate.updateGeometry(2340,1080);
        TouchController refresh=new TouchController(refreshService,refreshHandler,()->true,()->refreshGate.combatAllowed());refresh.configure(new Config(),2340,1080);
        check(!refreshGate.combatAllowed(),"refresh race begins with unarmed intent");refresh.refreshCombat();
        check(refreshService.attempts==0,"queued refresh does not dispatch on its caller thread");
        refreshGate.arm(DuelEngine.Screen.LOADING);refreshHandler.runUntil(0);
        check(refreshService.attempts==1,"queued false-time refresh sees the newer loading arm on execution");
        refreshHandler.runUntil(30);refresh.refreshCombat();refreshGate.endCombat();refreshHandler.runUntil(30);
        check(refreshHandler.pending()==0,"queued true-time refresh sees newer exit and removes pending scheduler work immediately");
        refreshHandler.runUntil(95);refreshService.complete();refreshHandler.runUntil(2000);
        check(refreshService.attempts==1,"newer exit remains final despite the accepted pair's old completion");refresh.stop();
        System.out.println("PASS TouchClockTest: "+assertions+" assertions");
    }
}

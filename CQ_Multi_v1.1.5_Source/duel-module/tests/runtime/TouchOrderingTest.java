import com.cq.duel.*;
import com.cq.duel.core.*;
import android.os.Handler;
import android.os.SystemClock;
import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;

/** Service ordering: refresh latest combat intent before queueing a fenced menu/hook action. */
public final class TouchOrderingTest {
    private static int assertions;
    private static void check(boolean value,String label){if(!value)throw new AssertionError(label);assertions++;}
    private static TouchController controller(AccessibilityService service,Handler handler,TouchController.Guard actions,TouchController.Guard battle){
        return new TouchController(service,handler,actions,battle,null,bound->0);
    }
    private static CombatInputGate ready(){
        CombatInputGate gate=new CombatInputGate();gate.begin();gate.observeForeground(CombatInputGate.Foreground.GAME);gate.updateGeometry(2340,1080);return gate;
    }
    public static void main(String[] args){
        // The old refresh(); menu() ordering dropped NEXT while combat was still
        // true on the caller thread. The transaction must queue it after stopping.
        SystemClock.reset();Handler h=new Handler();AccessibilityService service=new AccessibilityService();CombatInputGate gate=ready();
        TouchController touch=controller(service,h,()->gate.commandsAllowed(),()->gate.combatAllowed());touch.configure(new Config(),2340,1080);
        gate.arm(DuelEngine.Screen.LOADING);touch.refreshCombat();h.runUntil(0);
        check(service.attempts==1,"loading begins one accepted pair");
        AccessibilityService.GestureResultCallback oldPairCallback=service.callbacks.get(0);GestureDescription oldPair=service.gestures.get(0);
        h.runUntil(10);gate.observeScene(DuelEngine.Screen.RESULT,10);
        touch.refreshCombat(()->touch.menu(691,457,null,()->true));
        check(service.attempts==1,"result action is queued on the input thread");h.runUntil(209);
        check(service.attempts==1,"NEXT observes the required200ms random-delay minimum");h.runUntil(210);
        check(service.attempts==2,"NEXT dispatches after result combat refresh without a cooldown retry");
        check(service.last.strokes.size()==1,"result action is one menu click, not another combat pair");
        check(Math.round(service.last.strokes.get(0).path.x)==1382 && Math.round(service.last.strokes.get(0).path.y)==914,"NEXT uses normalized menu coordinates");
        oldPairCallback.onCompleted(oldPair);touch.menu(820,468);h.runUntil(210);
        check(service.attempts==2,"old combat completion cannot release the current NEXT gesture");touch.stop();

        // Current-frame guards are checked again after the ordered refresh and
        // after menu() posts its own dispatch task.
        SystemClock.reset();Handler menuHandler=new Handler();AccessibilityService menuService=new AccessibilityService();TouchController menu=controller(menuService,menuHandler,()->true,()->false);menu.configure(new Config(),2340,1080);
        boolean[] current={true};int[] accepted={0};
        menu.menu(890,486,()->accepted[0]++,()->current[0]);current[0]=false;menuHandler.runUntil(200);
        check(menuService.attempts==0 && accepted[0]==0,"stale frame guard drops queued START and acceptance callback");
        current[0]=true;menu.refreshCombat(()->menu.menu(890,486,()->accepted[0]++,()->current[0]));
        check(menuHandler.next(),"ordered transaction is queued");
        current[0]=false;menuHandler.runUntil(400);
        check(menuService.attempts==0 && accepted[0]==0,"guard invalidation between refresh and posted menu dispatch drops START");
        menu.stop();current[0]=true;menu.refreshCombat(()->menu.menu(691,457,null,()->current[0]));
        menuHandler.next();menu.stop();menuHandler.runUntil(600);
        check(menuService.attempts==0,"explicit stop fences a menu posted by the transaction");

        // Neither acceptance nor completion starts combat before loading is seen.
        SystemClock.reset();Handler startHandler=new Handler();AccessibilityService startService=new AccessibilityService();CombatInputGate startGate=ready();
        TouchController start=controller(startService,startHandler,()->startGate.commandsAllowed(),()->startGate.combatAllowed());start.configure(new Config(),2340,1080);
        int[] completedStarts={0};
        start.refreshCombat(()->start.menu(MenuTargets.forAction(DuelEngine.Action.START),null,()->completedStarts[0]++,()->true));
        startHandler.runUntil(200);
        check(completedStarts[0]==0 && !startGate.combatAllowed(),"START acceptance alone does not authorize combat");
        check(startService.attempts==1,"first START is the sole request before completion");
        startHandler.runUntil(234);check(startService.attempts==1,"first pair waits only for START release");
        startHandler.runUntil(235);startService.complete();startHandler.runUntil(235);
        check(completedStarts[0]==1&&!startGate.combatAllowed(),"successful START completion still waits for loading confirmation");
        check(startService.attempts==1,"completed START sends no A/B before loading");
        startHandler.runUntil(300);startGate.observeScene(DuelEngine.Screen.LOADING,300);start.refreshCombat();startHandler.runUntil(300);
        check(startService.attempts==2,"confirmed loading dispatches A/B without ordinary random delay");
        check(startService.overlapCancellations==0,"loading handoff creates no overlapping accepted requests");
        check(startService.last.strokes.size()==2,"first repeat still includes goddess and block");
        check(startService.last.strokes.get(0).start+startService.last.strokes.get(0).duration<startService.last.strokes.get(1).start,"goddess click is released before block press");start.stop();

        // A context tap must be valid both when its module asks and when the
        // input thread reaches the dispatch. A finished/replaced lease is stale.
        SystemClock.reset();SystemClock.setUptimeMillis(10000);Handler hookHandler=new Handler();AccessibilityService hookService=new AccessibilityService();InputLease lease=new InputLease();
        check(lease.acceptFrame(10000,10000),"hook fixture has a fresh frame");
        Object branch=new Object();final long activation=lease.activate(branch);
        TouchController.Guard branchCurrent=()->lease.permits(activation,10000,SystemClock.uptimeMillis());
        TouchController hook=controller(hookService,hookHandler,()->true,()->false);hook.configure(new Config(),2340,1080);
        hook.absolute(120,240,branchCurrent);lease.endModule();hookHandler.runUntil(10200);
        check(hookService.attempts==0,"ending module drops its already queued absolute tap");
        final long replacement=lease.activate(new Object());TouchController.Guard replacementCurrent=()->lease.permits(replacement,10000,SystemClock.uptimeMillis());
        hook.refreshCombat(()->hook.absolute(120,240,replacementCurrent));hookHandler.next();lease.endModule();hookHandler.runUntil(10400);
        check(hookService.attempts==0,"module completion between refresh and hook dispatch drops the tap");
        final long fresh=lease.activate(new Object());TouchController.Guard freshCurrent=()->lease.permits(fresh,10000,SystemClock.uptimeMillis());
        hook.refreshCombat(()->hook.absolute(120,240,freshCurrent));hookHandler.runUntil(10600);
        check(hookService.attempts==1,"current hook activation can tap after ordered combat refresh");
        check(hookService.last.strokes.size()==1 && hookService.last.strokes.get(0).path.x==120 && hookService.last.strokes.get(0).path.y==240,"hook action keeps original display coordinates");hook.stop();

        System.out.println("PASS TouchOrderingTest: "+assertions+" assertions");
    }
}

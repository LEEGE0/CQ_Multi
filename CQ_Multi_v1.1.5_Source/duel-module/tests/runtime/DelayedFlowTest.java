import com.cq.duel.*;
import com.cq.duel.core.*;
import android.os.Handler;
import android.os.SystemClock;
import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;

/** Exercises the service's scene lease, delayed menu and combat handoff contract. */
public final class DelayedFlowTest {
    private static int assertions;
    private static void check(boolean value,String message){if(!value)throw new AssertionError(message);assertions++;}
    private static final class Flow {
        final Handler handler=new Handler();
        final AccessibilityService service=new AccessibilityService();
        final CombatInputGate gate=new CombatInputGate();
        final DuelEngine engine=new DuelEngine();
        final InputLease lease=new InputLease();
        final TouchController touch;
        DuelEngine.Screen scene=DuelEngine.Screen.UNKNOWN;
        DuelEngine.Action action=DuelEngine.Action.NONE;
        long sceneEpoch,commandEpoch;
        Flow(){
            SystemClock.reset();SystemClock.setUptimeMillis(10000);
            gate.begin();gate.observeForeground(CombatInputGate.Foreground.GAME);gate.updateGeometry(2340,1080);
            touch=new TouchController(service,handler,()->gate.commandsAllowed()&&lease.fresh(SystemClock.uptimeMillis()),()->gate.combatAllowed(),null,bound->bound-1);
            touch.configure(new Config(),2340,1080);
        }
        void observe(DuelEngine.Screen found){
            check(lease.acceptFrame(SystemClock.uptimeMillis(),SystemClock.uptimeMillis()),"fresh fixture frame");
            if(scene!=found)sceneEpoch++;scene=found;
            final long expectedScene=sceneEpoch,expectedCommands=commandEpoch;
            gate.observeScene(engine.returningToVillage()?DuelEngine.Screen.RESULT_EMPTY:found,SystemClock.uptimeMillis());
            DuelEngine.Decision decision=engine.update(found,TicketState.UNKNOWN,null,true,SystemClock.uptimeMillis());
            action=decision.action;
            TouchController.Guard current=()->sceneEpoch==expectedScene&&commandEpoch==expectedCommands&&scene==found;
            touch.refreshCombat(()->{
                if(!current.allowed())return;
                TapTarget target=MenuTargets.forAction(decision.action);if(target==null)return;
                touch.menu(target,null,current);
            });
        }
        void until(long time){handler.runUntil(time);}
        void stop(){touch.stop();gate.stop();}
    }
    private static void inTarget(GestureDescription gesture,DuelEngine.Action action){
        TapTarget target=MenuTargets.forAction(action).scale(2,2);
        float x=gesture.strokes.get(0).path.x,y=gesture.strokes.get(0).path.y;
        check(x>=target.left&&x<target.right&&y>=target.top&&y<target.bottom,"random touch stays in "+action+" interior");
    }
    public static void main(String[] args){
        Flow empty=new Flow();empty.observe(DuelEngine.Screen.RESULT_EMPTY);empty.until(10000);
        check(empty.action==DuelEngine.Action.RETURN_VILLAGE,"empty result routes to left return action");
        check(empty.engine.returningToVillage(),"empty result latches return intent");
        empty.until(10450);empty.observe(DuelEngine.Screen.RESULT_EMPTY);empty.until(10450);
        empty.until(10799);check(empty.service.attempts==0,"800ms random delay survives a fresh same result frame");
        empty.until(10800);check(empty.service.attempts==1,"return is dispatched at sampled 800ms deadline");
        check(empty.service.last.strokes.size()==1,"return is one ordinary click");inTarget(empty.service.last,DuelEngine.Action.RETURN_VILLAGE);
        check(empty.service.last.strokes.get(0).path.x<1200,"return cannot reach the disabled right button");
        empty.until(10835);empty.service.complete();empty.until(10835);
        empty.until(10900);empty.observe(DuelEngine.Screen.UNKNOWN);empty.until(10900);
        check(empty.action==DuelEngine.Action.NONE,"unknown after return is not assumed town");
        empty.until(11000);empty.observe(DuelEngine.Screen.BATTLE);empty.until(11000);
        check(empty.action==DuelEngine.Action.NONE&&!empty.gate.combatAllowed(),"stale battle during return cannot arm combat");
        empty.until(12000);check(empty.service.attempts==1,"return transition generates no combat or next tap");
        empty.observe(DuelEngine.Screen.MAIN);empty.until(12000);
        check(empty.action==DuelEngine.Action.NO_TICKETS,"confirmed home enters reserved zero hook");
        empty.until(14500);empty.observe(DuelEngine.Screen.MAIN);empty.until(14500);
        check(empty.action==DuelEngine.Action.NO_TICKETS&&empty.service.attempts==1,"sticky zero hook cannot reopen duel menu");empty.stop();

        Flow normal=new Flow();normal.observe(DuelEngine.Screen.RESULT);normal.until(10800);
        check(normal.action==DuelEngine.Action.NEXT&&!normal.engine.returningToVillage(),"normal result retains next-match route");
        check(normal.service.attempts==1,"normal result also uses sampled delay");inTarget(normal.service.last,DuelEngine.Action.NEXT);normal.stop();

        Flow start=new Flow();start.observe(DuelEngine.Screen.TEAM);start.until(10000);
        start.until(10450);start.observe(DuelEngine.Screen.TEAM);start.until(10450);
        check(start.service.attempts==0,"same TEAM capture does not dispatch early");
        start.until(10800);check(start.service.attempts==1&&!start.gate.combatAllowed(),"accepted START remains unarmed before loading confirmation");
        inTarget(start.service.last,DuelEngine.Action.START);
        start.until(10834);check(start.service.attempts==1,"combat does not cancel accepted START");
        start.until(10835);start.service.complete();start.until(10835);
        check(start.service.attempts==1&&!start.gate.combatAllowed(),"completed START still waits for loading confirmation");
        start.until(10900);start.observe(DuelEngine.Screen.TEAM);start.until(10900);
        check(!start.gate.combatAllowed()&&start.service.attempts==1,"persistent TEAM receives no combat input");
        start.until(10930);start.observe(DuelEngine.Screen.LOADING);start.until(10930);
        check(start.service.attempts==2,"confirmed loading starts combat without ordinary random delay");
        GestureDescription firstPair=start.service.last;
        check(firstPair.strokes.size()==2&&firstPair.strokes.get(0).start==0&&firstPair.strokes.get(1).start==60,"combat keeps deterministic independent A/B phases");
        check(firstPair.strokes.get(0).path.x==1930&&firstPair.strokes.get(0).path.y==855&&firstPair.strokes.get(1).path.x==1915&&firstPair.strokes.get(1).path.y==1020,"combat coordinates are never randomized");
        start.until(10950);start.observe(DuelEngine.Screen.UNKNOWN);start.until(10950);
        start.until(11025);start.service.complete();start.until(11050);
        check(start.service.attempts==3&&start.service.overlapCancellations==0,"next combat cycle retains120ms cadence");start.stop();

        // Model a frame refresh occurring inside the synchronous dispatch call.
        Flow duringTeam=new Flow();duringTeam.observe(DuelEngine.Screen.TEAM);duringTeam.until(10000);
        duringTeam.service.onDispatch=()->{duringTeam.service.onDispatch=null;duringTeam.observe(DuelEngine.Screen.TEAM);};
        duringTeam.until(10800);
        check(duringTeam.service.attempts==1&&!duringTeam.gate.combatAllowed(),"same TEAM refresh during dispatch cannot arm unfinished START");
        duringTeam.until(10835);duringTeam.service.complete();duringTeam.until(10835);
        check(!duringTeam.gate.combatAllowed()&&duringTeam.service.attempts==1,"same TEAM refresh and completed START still wait for loading");duringTeam.stop();

        Flow duringResult=new Flow();duringResult.observe(DuelEngine.Screen.TEAM);duringResult.until(10000);
        duringResult.service.onDispatch=()->{duringResult.service.onDispatch=null;duringResult.observe(DuelEngine.Screen.RESULT);};
        duringResult.until(10800);
        check(duringResult.service.attempts==1&&!duringResult.gate.combatAllowed(),"RESULT during dispatch rejects stale START arm");duringResult.stop();

        Flow cancelled=new Flow();cancelled.observe(DuelEngine.Screen.TEAM);cancelled.until(10000);
        cancelled.until(10400);cancelled.observe(DuelEngine.Screen.UNKNOWN);cancelled.until(10400);
        cancelled.until(10600);cancelled.observe(DuelEngine.Screen.TEAM);cancelled.until(10800);
        check(cancelled.service.attempts==0,"screen away-and-back invalidates the old delayed START");cancelled.stop();

        Flow failedCapture=new Flow();failedCapture.observe(DuelEngine.Screen.RESULT_EMPTY);failedCapture.until(10000);
        failedCapture.until(10400);failedCapture.commandEpoch++;failedCapture.lease.invalidate();
        failedCapture.until(10450);failedCapture.observe(DuelEngine.Screen.RESULT_EMPTY);failedCapture.until(10800);
        check(failedCapture.service.attempts==0,"failed capture invalidates the old delay despite later same-screen freshness");failedCapture.stop();
        System.out.println("PASS DelayedFlowTest: "+assertions+" assertions");
    }
}

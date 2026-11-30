import com.cq.duel.core.*;
import com.cq.duel.core.CombatInputGate.Foreground;
import com.cq.duel.core.DuelEngine.Screen;
import com.cq.duel.core.DuelEngine.Action;

/** START stays ordinary input; recognized loading starts and retains combat. */
public final class LoadingStartTest {
    private static int assertions;
    private static void check(boolean value,String label){if(!value)throw new AssertionError(label);assertions++;}
    private static void equal(Object expected,Object actual,String label){if(!expected.equals(actual))throw new AssertionError(label+": expected "+expected+", got "+actual);assertions++;}
    private static CombatInputGate ready(){
        CombatInputGate gate=new CombatInputGate();gate.begin();gate.observeForeground(Foreground.GAME);gate.updateGeometry(2340,1080);return gate;
    }
    public static void main(String[] args){
        CombatInputGate gate=ready();DuelEngine engine=new DuelEngine();
        gate.observeScene(Screen.TEAM,10000);
        equal(Action.START,engine.update(Screen.TEAM,null,true,10000).action,"TEAM asks for ordinary START");
        check(!gate.combatAllowed(),"TEAM cannot authorize A/B");
        gate.observeScene(Screen.UNKNOWN,10500);
        equal(Action.NONE,engine.update(Screen.UNKNOWN,null,true,10500).action,"unrecognized transition before loading waits");
        check(!gate.combatAllowed(),"UNKNOWN before loading cannot start A/B");
        gate.observeScene(Screen.WIN,11000);
        check(!gate.combatAllowed(),"WIN without loading cannot start A/B");
        gate.observeScene(Screen.UNKNOWN,70000);
        check(!gate.combatAllowed(),"elapsed time alone cannot establish loading");
        gate.observeScene(Screen.LOADING,70500);
        check(gate.combatAllowed(),"recognized loading starts A/B immediately");
        equal(Action.COMBAT,engine.update(Screen.LOADING,null,true,70500).action,"engine starts on loading");
        gate.observeScene(Screen.UNKNOWN,71000);
        check(gate.combatAllowed(),"UNKNOWN after loading preserves A/B");
        equal(Action.COMBAT,engine.update(Screen.UNKNOWN,null,true,71000).action,"engine preserves loading input through unknown");
        gate.observeForeground(Foreground.UNKNOWN);
        check(gate.combatAllowed(),"temporary foreground metadata loss preserves confirmed loading");
        gate.observeScene(Screen.BATTLE,71500);
        check(gate.combatAllowed(),"first blocks retain loading input");
        equal(Action.COMBAT,engine.update(Screen.BATTLE,null,true,71500).action,"battle keeps existing combat intent");
        gate.observeScene(Screen.WIN,72000);
        check(gate.combatAllowed(),"victory animation retains already confirmed combat");
        gate.observeScene(Screen.RESULT,72500);
        check(!gate.combatAllowed(),"actual result ends combat");
        gate.observeScene(Screen.UNKNOWN,73000);
        check(!gate.combatAllowed(),"unknown after result does not resurrect loading");

        for(Screen exit:new Screen[]{Screen.MAIN,Screen.MODE_SELECT,Screen.ENTRY,Screen.OPPONENT,Screen.TEAM,Screen.RESULT,Screen.RESULT_EMPTY,Screen.RESULT_WAIT,Screen.QUIZ}){
            gate=ready();gate.observeScene(Screen.LOADING,80000);
            gate.observeScene(exit,80001);
            check(!gate.combatAllowed(),"recognized exit stops loading input: "+exit);
            gate.observeScene(Screen.UNKNOWN,80002);
            check(!gate.combatAllowed(),"unknown cannot undo exit: "+exit);
        }
        // No exhaustion: unchanged TEAM remains a START retry, never combat.
        gate=ready();engine=new DuelEngine();
        for(int attempt=0;attempt<24;attempt++){
            long at=100000+attempt*2300L;
            gate.observeScene(Screen.TEAM,at);
            equal(Action.START,engine.update(Screen.TEAM,null,true,at).action,"ordinary START retry "+attempt);
            check(!gate.combatAllowed(),"START retry does not authorize A/B "+attempt);
            equal(Action.NONE,engine.update(Screen.TEAM,null,true,at+1000).action,"menu cooldown prevents duplicate START "+attempt);
        }
        gate.observeScene(Screen.LOADING,160000);
        check(gate.combatAllowed(),"loading after repeated START attempts can finally start input");
        gate.observeForeground(Foreground.OTHER);
        gate.observeScene(Screen.LOADING,160001);
        check(!gate.combatAllowed(),"loading cannot bypass verified foreign application");
        gate.observeForeground(Foreground.GAME);gate.observeScene(Screen.UNKNOWN,160002);
        check(!gate.combatAllowed(),"returning game alone cannot authorize input");
        gate.observeScene(Screen.LOADING,160003);
        check(gate.combatAllowed(),"fresh loading in returned game authorizes input");
        gate.updateGeometry(1080,2340);gate.observeScene(Screen.LOADING,160004);
        check(!gate.combatAllowed(),"loading cannot authorize portrait coordinates");
        gate.updateGeometry(2340,1080);gate.observeScene(Screen.UNKNOWN,160005);
        check(!gate.combatAllowed(),"landscape alone cannot resurrect prior loading");
        gate.observeScene(Screen.BATTLE,160006);
        check(gate.combatAllowed(),"already visible battle remains a supported resume screen");
        gate.stop();gate.observeScene(Screen.LOADING,160007);
        check(!gate.combatAllowed(),"stop blocks even fresh loading");
        System.out.println("PASS LoadingStartTest: "+assertions+" assertions");
    }
}

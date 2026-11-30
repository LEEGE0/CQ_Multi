import com.cq.duel.core.CombatInputGate;
import com.cq.duel.core.CombatInputGate.Foreground;
import com.cq.duel.core.DuelEngine.Screen;

public final class CombatInputGateTest {
    private static int assertions;
    private static void check(boolean value,String message){
        if(!value)throw new AssertionError(message);
        assertions++;
    }
    private static CombatInputGate ready(){
        CombatInputGate gate=new CombatInputGate();
        gate.begin();
        gate.observeForeground(Foreground.GAME);
        gate.updateGeometry(2340,1080);
        return gate;
    }
    public static void main(String[] args){
        CombatInputGate completed=ready();
        long dispatched=completed.combatEpoch();
        completed.observeForeground(Foreground.UNKNOWN);
        check(completed.armAfterStart(dispatched),"completed START immediately arms while the game root rebuilds");
        check(completed.combatAllowed(),"completed START needs no recognized loading or battle frame");
        for(int revocation=0;revocation<4;revocation++){
            completed=ready();dispatched=completed.combatEpoch();
            if(revocation==0)completed.endCombat();
            if(revocation==1)completed.observeForeground(Foreground.OTHER);
            if(revocation==2)completed.updateGeometry(2400,1080);
            if(revocation==3)completed.stop();
            check(!completed.armAfterStart(dispatched),"revocation fences stale START completion kind="+revocation);
            check(!completed.combatAllowed(),"stale START cannot restore combat after revocation kind="+revocation);
        }
        CombatInputGate gate=ready();
        check(gate.arm(Screen.LOADING),"fresh loading confirmation arms combat");
        check(gate.armed(),"loading records an armed combat session");
        check(gate.combatAllowed(),"armed loading permits immediate combat input");
        check(gate.commandsAllowed(),"confirmed game and geometry permit leased commands");

        gate.observeForeground(Foreground.UNKNOWN);
        check(gate.armed(),"temporary missing root preserves the loading arm");
        check(gate.combatAllowed(),"missing root at the first blocks preserves combat input");
        check(!gate.commandsAllowed(),"missing foreground confirmation blocks commands");
        check(gate.combatAllowed(),"no new capture or timer renewal is needed to keep combat allowed");
        check(!gate.updateGeometry(2340,1080),"same-size configuration reports no geometry change");
        check(gate.combatAllowed(),"same-size configuration preserves the combat arm");
        gate.observeForeground(Foreground.GAME);
        check(gate.combatAllowed(),"returning definite game evidence does not restart combat");
        check(gate.commandsAllowed(),"definite game evidence restores command eligibility");

        check(gate.updateGeometry(2400,1080),"actual display width change is reported");
        check(!gate.armed(),"changed dimensions disarm old combat coordinates");
        check(!gate.combatAllowed(),"changed dimensions require a fresh loading or battle confirmation");
        check(gate.commandsAllowed(),"new landscape geometry can still permit leased commands");
        check(gate.arm(Screen.LOADING),"fresh loading confirmation can arm changed landscape geometry");
        check(gate.updateGeometry(1080,2400),"portrait rotation is reported");
        check(!gate.combatAllowed(),"portrait geometry blocks combat");
        check(!gate.commandsAllowed(),"portrait geometry blocks commands");
        check(!gate.arm(Screen.LOADING),"fresh screen confirmation cannot arm portrait input");
        check(!gate.updateGeometry(1080,2400),"unchanged portrait geometry reports no change");
        gate.updateGeometry(2340,1080);
        check(!gate.combatAllowed(),"returning to landscape alone cannot resurrect combat");
        check(gate.arm(Screen.LOADING),"fresh loading confirmation arms after returning to landscape");

        gate.observeForeground(Foreground.OTHER);
        check(!gate.armed(),"definite other app immediately clears the combat arm");
        check(!gate.combatAllowed(),"definite other app blocks combat");
        check(!gate.commandsAllowed(),"definite other app blocks commands");
        gate.observeForeground(Foreground.UNKNOWN);
        check(!gate.arm(Screen.LOADING),"unknown evidence cannot undo a confirmed app departure");
        gate.observeForeground(Foreground.GAME);
        check(!gate.combatAllowed(),"returning game evidence cannot resurrect old combat");
        check(gate.commandsAllowed(),"returning game evidence permits leased commands");
        check(gate.arm(Screen.LOADING),"new loading confirmation arms after an app departure");

        gate.endCombat();
        check(!gate.armed(),"recognized result or menu clears the combat arm");
        check(!gate.combatAllowed(),"recognized result or menu ends combat input");
        check(gate.commandsAllowed(),"ending combat retains command eligibility");
        gate.observeForeground(Foreground.UNKNOWN);
        check(!gate.arm(Screen.UNKNOWN),"unknown screen context cannot rearm an ended combat session");
        gate.observeForeground(Foreground.GAME);
        check(gate.arm(Screen.LOADING),"new confirmed loading can start another combat session");
        gate.stop();
        check(!gate.armed(),"explicit user stop clears the combat arm");
        check(!gate.combatAllowed(),"explicit user stop blocks combat input");
        check(!gate.commandsAllowed(),"explicit user stop blocks commands");
        gate.observeForeground(Foreground.GAME);
        gate.updateGeometry(2340,1080);
        check(!gate.arm(Screen.LOADING),"foreground and geometry cannot arm a stopped session");

        gate.begin();
        check(!gate.armed(),"begin starts without an inherited combat arm");
        check(!gate.combatAllowed(),"begin does not restore prior combat permission");
        check(!gate.commandsAllowed(),"begin clears old foreground and geometry evidence");
        check(!gate.arm(Screen.LOADING),"begin alone cannot arm combat");
        gate.observeForeground(Foreground.GAME);
        check(!gate.commandsAllowed(),"game confirmation alone lacks valid geometry");
        check(!gate.arm(Screen.LOADING),"game confirmation alone cannot arm combat");
        check(gate.updateGeometry(2340,1080),"begin clears old dimensions");
        check(gate.commandsAllowed(),"game and valid geometry permit commands before combat");
        gate.observeForeground(Foreground.UNKNOWN);
        check(!gate.arm(Screen.UNKNOWN),"an unknown recognized scene cannot arm combat");
        check(gate.arm(Screen.LOADING),"fresh loading frame can arm while the verified game root is rebuilding");
        check(gate.combatAllowed(),"loading pre-taps do not wait for the accessibility root to return");
        check(!gate.commandsAllowed(),"commands still require a latest definite game observation");
        gate.observeForeground(Foreground.GAME);
        check(gate.arm(Screen.LOADING),"latest definite game observation allows a fresh arm");

        gate.endCombat();
        for(Screen scene:new Screen[]{Screen.UNKNOWN,Screen.WIN,Screen.MAIN,Screen.MODE_SELECT,Screen.ENTRY,Screen.OPPONENT,Screen.TEAM,Screen.RESULT,Screen.QUIZ})
            check(!gate.arm(scene),"scene cannot start combat: "+scene);
        check(gate.arm(Screen.BATTLE),"fresh battle confirmation can arm combat");

        gate.updateGeometry(100,0);
        check(!gate.arm(Screen.LOADING),"zero height is not a valid landscape display");
        check(!gate.commandsAllowed(),"zero-height display blocks commands");
        gate.updateGeometry(0,0);
        check(!gate.combatAllowed(),"empty geometry blocks combat");
        gate.updateGeometry(1080,1080);
        check(!gate.arm(Screen.LOADING),"square geometry is not landscape");

        gate=ready();
        gate.arm(Screen.LOADING);
        long queryEpoch=gate.observationEpoch();
        gate.observeForeground(Foreground.OTHER);
        check(!gate.observeForeground(queryEpoch,Foreground.GAME),"late game query is rejected after a definite other app");
        check(!gate.commandsAllowed(),"late game query cannot reauthorize commands after app departure");
        check(!gate.combatAllowed(),"late game query cannot restore combat after app departure");
        check(!gate.arm(Screen.LOADING),"late game query cannot authorize a fresh combat arm after app departure");
        long currentEpoch=gate.observationEpoch();
        check(gate.observeForeground(currentEpoch,Foreground.GAME),"current foreground query can confirm the game");
        check(gate.commandsAllowed(),"accepted current query permits leased commands");
        check(!gate.combatAllowed(),"accepted game query alone does not resurrect combat");
        check(!gate.observeForeground(currentEpoch,Foreground.OTHER),"accepted query consumes its observation epoch");
        check(gate.commandsAllowed(),"a repeated old result cannot overwrite current game evidence");

        queryEpoch=gate.observationEpoch();
        gate.begin();
        gate.updateGeometry(2340,1080);
        check(!gate.observeForeground(queryEpoch,Foreground.GAME),"old query cannot cross a new session begin");
        check(!gate.commandsAllowed(),"old session query cannot confirm game in a new session");
        check(!gate.arm(Screen.LOADING),"old session query cannot arm combat in a new session");
        currentEpoch=gate.observationEpoch();
        check(gate.observeForeground(currentEpoch,Foreground.GAME),"new session accepts its current query");
        queryEpoch=gate.observationEpoch();
        gate.stop();
        check(!gate.observeForeground(queryEpoch,Foreground.GAME),"stop invalidates an outstanding foreground query");
        check(!gate.commandsAllowed(),"stopped session remains denied after an old query result");
        System.out.println("PASS CombatInputGateTest: "+assertions+" assertions");
    }
}

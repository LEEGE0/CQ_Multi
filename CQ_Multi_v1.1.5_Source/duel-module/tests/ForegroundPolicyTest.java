import com.cq.duel.core.*;

/** A transient system/IME/overlay root is not evidence of an app switch. */
public final class ForegroundPolicyTest {
    private static int assertions;
    private static final String GAME="game.package";
    private static void equal(Object expected,Object actual,String label){
        if(!expected.equals(actual))throw new AssertionError(label+": expected "+expected+", got "+actual);
        assertions++;
    }
    private static void require(boolean value,String label){
        if(!value)throw new AssertionError(label);
        assertions++;
    }
    private static CombatInputGate.Foreground classify(String pkg,ForegroundPolicy.Kind kind,boolean active){
        return ForegroundPolicy.classify(GAME,pkg,kind,active);
    }
    public static void main(String[] args){
        equal(CombatInputGate.Foreground.GAME,classify(GAME,ForegroundPolicy.Kind.APPLICATION,true),"active game application confirms game");
        equal(CombatInputGate.Foreground.OTHER,classify("other.app",ForegroundPolicy.Kind.APPLICATION,true),"active foreign application confirms departure");
        equal(CombatInputGate.Foreground.OTHER,classify("com.cq.duel",ForegroundPolicy.Kind.APPLICATION,true),"actual helper activity remains an application switch");
        for(String pkg:new String[]{GAME,"other.app","com.android.systemui","keyboard.package","com.cq.duel","",null}){
            for(boolean active:new boolean[]{false,true}){
                equal(CombatInputGate.Foreground.UNKNOWN,classify(pkg,ForegroundPolicy.Kind.NON_APPLICATION,active),"non-application root stays unknown: "+pkg+" active="+active);
            }
            equal(CombatInputGate.Foreground.UNKNOWN,classify(pkg,ForegroundPolicy.Kind.APPLICATION,false),"inactive application is not foreground evidence: "+pkg);
        }
        equal(CombatInputGate.Foreground.UNKNOWN,classify("",ForegroundPolicy.Kind.APPLICATION,true),"missing application package is unknown");
        equal(CombatInputGate.Foreground.UNKNOWN,classify(null,ForegroundPolicy.Kind.APPLICATION,true),"null application package is unknown");
        equal(CombatInputGate.Foreground.GAME,classify(GAME,ForegroundPolicy.Kind.UNKNOWN,true),"matching root package can confirm game without window metadata");
        for(String pkg:new String[]{"other.app","com.android.systemui","keyboard.package","com.cq.duel","",null}){
            equal(CombatInputGate.Foreground.UNKNOWN,classify(pkg,ForegroundPolicy.Kind.UNKNOWN,true),"unmatched foreign root cannot prove an app switch: "+pkg);
        }

        CombatInputGate gate=new CombatInputGate();
        gate.begin();gate.observeForeground(classify(GAME,ForegroundPolicy.Kind.APPLICATION,true));
        gate.updateGeometry(2340,1080);gate.arm(DuelEngine.Screen.LOADING);
        require(gate.combatAllowed(),"loading arms the existing combat clock");
        // These exact root types used to return OTHER in the service fallback.
        for(String transientPackage:new String[]{"com.android.systemui","keyboard.package","com.cq.duel"}){
            gate.observeForeground(classify(transientPackage,ForegroundPolicy.Kind.NON_APPLICATION,true));
            require(gate.combatAllowed(),"transient non-application root must preserve loading taps: "+transientPackage);
            require(gate.armed(),"transient root must not require battle recognition to rearm");
        }
        gate.observeForeground(classify("other.app",ForegroundPolicy.Kind.UNKNOWN,true));
        require(gate.combatAllowed(),"unverified foreign-root metadata does not stop loading input");
        require(gate.arm(DuelEngine.Screen.BATTLE),"first battle recognition keeps the same armed intent");
        require(gate.combatAllowed(),"battle follows loading without a stop/rearm requirement");
        gate.observeForeground(classify("other.app",ForegroundPolicy.Kind.APPLICATION,true));
        require(!gate.combatAllowed(),"verified foreign application stops input");
        require(!gate.armed(),"verified app departure clears combat intent");
        gate.observeForeground(classify(GAME,ForegroundPolicy.Kind.APPLICATION,true));
        require(!gate.combatAllowed(),"returning to game does not restore an old combat session automatically");
        gate.arm(DuelEngine.Screen.BATTLE);
        require(gate.combatAllowed(),"fresh game battle recognition can start a new authorized session");
        gate.stop();
        require(!gate.combatAllowed(),"explicit stop remains final");
        System.out.println("PASS ForegroundPolicyTest: "+assertions+" assertions");
    }
}

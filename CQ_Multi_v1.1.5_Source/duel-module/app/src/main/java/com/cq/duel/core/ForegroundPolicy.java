package com.cq.duel.core;

/** Only an active application window proves that the game was replaced. */
public final class ForegroundPolicy {
    public enum Kind { APPLICATION, NON_APPLICATION, UNKNOWN }
    private ForegroundPolicy(){}
    public static CombatInputGate.Foreground classify(String target,String pkg,Kind kind,boolean active){
        if(target==null || target.isEmpty() || pkg==null || pkg.isEmpty() || kind==Kind.NON_APPLICATION)
            return CombatInputGate.Foreground.UNKNOWN;
        if(kind==Kind.APPLICATION)
            return !active?CombatInputGate.Foreground.UNKNOWN:target.equals(pkg)?CombatInputGate.Foreground.GAME:CombatInputGate.Foreground.OTHER;
        return target.equals(pkg)?CombatInputGate.Foreground.GAME:CombatInputGate.Foreground.UNKNOWN;
    }
}

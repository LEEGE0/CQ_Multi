package com.cq.popo;

import com.cq.duel.core.DuelEngine;

/** Passive arena evidence may stop farm recovery without enabling duel automation. */
public final class DuelMenuProtection {
    private DuelMenuProtection(){}

    public static boolean isProtectedScreen(DuelEngine.Screen screen){
        return screen==DuelEngine.Screen.ENTRY||screen==DuelEngine.Screen.OPPONENT||
            screen==DuelEngine.Screen.TEAM||screen==DuelEngine.Screen.MODE_SELECT;
    }

    /** Uses the same request-session and 1800ms freshness bounds as duel capture. */
    public static boolean protects(DuelSnapshot snapshot,int session,long now){
        return snapshot!=null&&snapshot.session==session&&snapshot.width>snapshot.height&&snapshot.height>0&&
            snapshot.capturedAt>0&&snapshot.capturedAt<=now&&now-snapshot.capturedAt<1800&&
            snapshot.observation!=null&&isProtectedScreen(snapshot.observation.screen);
    }
}

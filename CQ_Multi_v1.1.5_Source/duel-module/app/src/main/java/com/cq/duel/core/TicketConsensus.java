package com.cq.duel.core;
/** Availability and optional charge evidence have independent confirmation. */
public final class TicketConsensus {
    private Integer last; private int streak;
    private TicketState lastState=TicketState.UNKNOWN;private int stateStreak;
    /** Independent binary confirmation: different positive glyphs agree. */
    public TicketState observeState(TicketState value){
        if(value==null || value==TicketState.UNKNOWN){lastState=TicketState.UNKNOWN;stateStreak=0;return TicketState.UNKNOWN;}
        if(value==lastState)stateStreak=Math.min(2,stateStreak+1);else{lastState=value;stateStreak=1;}
        return stateStreak>=2?value:TicketState.UNKNOWN;
    }
    /** Optional exact-count evidence for detecting a charge, never an entry gate. */
    public int observe(Integer value){
        if(value==null || value<0){last=null;streak=0;return -1;}
        if(value.equals(last))streak++;else{last=value;streak=1;}
        return streak>=2?value:-1;
    }
    public void reset(){last=null;streak=0;lastState=TicketState.UNKNOWN;stateStreak=0;}
}

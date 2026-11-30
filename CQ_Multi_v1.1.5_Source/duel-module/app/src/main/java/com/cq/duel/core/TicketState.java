package com.cq.duel.core;

/** Admission needs availability, not an exact ticket quantity. */
public enum TicketState {
    UNKNOWN("티켓 확인 전"), ZERO("티켓 0개"), AVAILABLE("티켓 있음");
    public final String label;
    TicketState(String label){this.label=label;}
    public static TicketState fromCount(Integer count){
        return count==null || count<0?UNKNOWN:count==0?ZERO:AVAILABLE;
    }
}

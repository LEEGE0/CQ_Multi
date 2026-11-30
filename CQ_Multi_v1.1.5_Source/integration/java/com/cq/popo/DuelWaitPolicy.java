package com.cq.popo;

/** Owns automatic waiting-period duels or an explicit manual entry, never the host timer state. */
public final class DuelWaitPolicy {
    public enum Phase { IDLE, LEAVING_TOWN, DUEL, RETURNING }
    private Phase phase=Phase.IDLE;
    private boolean admitted,pending,returnCommitted,noTickets;
    public synchronized boolean active(){return phase!=Phase.IDLE;}
    public synchronized boolean returning(){return phase==Phase.RETURNING;}
    public synchronized Phase phase(){return phase;}
    public synchronized void observeWaiting(boolean waiting){if(!waiting)noTickets=false;}
    /** False deliberately yields this exact town frame to the unchanged Popo controller. */
    public synchronized boolean onTown(boolean enabled,boolean waiting,boolean timer){
        observeWaiting(waiting);
        if(phase==Phase.DUEL)observeEnabled(enabled);
        if(phase==Phase.RETURNING){phase=Phase.IDLE;admitted=false;pending=false;returnCommitted=false;return false;}
        if(phase==Phase.DUEL)return true;
        if(phase==Phase.LEAVING_TOWN){
            if(!enabled){phase=Phase.IDLE;admitted=false;pending=false;returnCommitted=false;return false;}
            return true;
        }
        // The controller latches waiting only after the shop scan finishes.
        // Scrolling the town can hide its timer before or during this handoff.
        if(enabled&&waiting&&!noTickets){phase=Phase.LEAVING_TOWN;return true;}
        return false;
    }
    /** A user can reach a recognized arena menu before the first town capture. */
    public synchronized void onDuelMenu(boolean enabled,boolean waiting){
        observeWaiting(waiting);
        if(phase==Phase.IDLE&&enabled&&waiting&&!noTickets)phase=Phase.DUEL;
    }
    /** Caller supplies fresh explicit manual-entry evidence, not an ordinary return frame. */
    public synchronized boolean onManualDuel(boolean enabled){
        if(!enabled||phase==Phase.DUEL)return false;
        phase=Phase.DUEL;
        admitted=false;pending=false;returnCommitted=false;noTickets=false;
        return true;
    }
    /** Confirmed actual town may retry navigation, never a possibly paid bout. */
    public synchronized boolean resumeTownDeparture(){
        if(phase!=Phase.DUEL||admitted||pending||returnCommitted)return false;
        phase=Phase.LEAVING_TOWN;return true;
    }
    public synchronized void leftTown(){if(phase==Phase.LEAVING_TOWN)phase=Phase.DUEL;}
    /** A confirmed farm dialog can recover uncharged navigation, never a paid bout.
     * Keep the empty-ticket latch until the original controller ends its wait. */
    public synchronized boolean yieldUnchargedFarm(){
        if(!active()||admitted||pending)return false;
        phase=Phase.IDLE;returnCommitted=false;
        return true;
    }
    /** Accepted ENTER is potentially charged, but must not protect an ignored click forever. */
    public synchronized void pendingAdmission(){if(active()&&!returnCommitted){pending=true;phase=Phase.DUEL;}}
    public synchronized void settleAdmission(boolean charged){pending=false;if(charged)admit();}
    public synchronized void admit(){if(active()&&!returnCommitted){admitted=true;pending=false;phase=Phase.DUEL;}}
    /** Confirmed zero protects only a physically accepted or admitted bout, never a queued ENTER. */
    public synchronized void emptyEntry(){if(active()&&!admitted&&!pending)returnToTown(true);}
    public synchronized void observeEnabled(boolean enabled){if(!enabled&&active()&&!admitted&&!pending)phase=Phase.RETURNING;}
    public synchronized void result(boolean empty){result(empty,true);}
    public synchronized void result(boolean empty,boolean enabled){
        if(empty)noTickets=true;
        admitted=false;pending=false;
        returnCommitted=returnCommitted||empty||!enabled;
        phase=returnCommitted?Phase.RETURNING:Phase.DUEL;
    }
    public synchronized void returnToTown(boolean empty){result(empty,false);}
    public synchronized void reset(){phase=Phase.IDLE;admitted=false;pending=false;returnCommitted=false;noTickets=false;}
}

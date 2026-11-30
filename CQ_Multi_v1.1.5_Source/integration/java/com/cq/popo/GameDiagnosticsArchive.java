package com.cq.popo;

/** Keeps the last game record stable while settings Activities cover the games. */
final class GameDiagnosticsArchive {
    private MultiDiagnostics.Snapshot latest;
    private int openLeases;
    private long blockedThrough=-1;

    synchronized MultiDiagnostics.Snapshot latest(){return latest;}

    synchronized Lease open(){
        openLeases++;
        return new Lease(this,latest);
    }

    synchronized void sample(int slot,long capturedAt,MultiDiagnostics.Snapshot snapshot){
        if(slot<1||slot>2)return;
        if(openLeases==0&&capturedAt>blockedThrough&&snapshot!=null)latest=snapshot.withFreshFrame(slot,latest);
    }

    /** Reconnecting the service must not release a still-visible Activity's lease. */
    synchronized void reset(){latest=null;}

    private synchronized void close(Lease lease,long closedAt){
        if(lease.closed)return;
        lease.closed=true;
        openLeases--;
        // An analysis may finish after settings closes; its covered capture is old.
        blockedThrough=Math.max(blockedThrough,closedAt);
    }

    static final class Lease {
        private final GameDiagnosticsArchive owner;
        final MultiDiagnostics.Snapshot game;
        private boolean closed;
        private Lease(GameDiagnosticsArchive owner,MultiDiagnostics.Snapshot game){this.owner=owner;this.game=game;}
        void close(long closedAt){owner.close(this,closedAt);}
    }
}

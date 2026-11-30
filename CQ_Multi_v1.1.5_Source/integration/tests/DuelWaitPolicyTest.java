package com.cq.popo;

/** Keep dueling while tickets remain; zero tickets hand timer control back to Popo. */
public final class DuelWaitPolicyTest {
    private static int checks;
    private static void check(boolean value,String label){if(!value)throw new AssertionError(label);checks++;}
    private static boolean manual(DuelWaitPolicy policy,boolean enabled){
        return policy.onManualDuel(enabled);
    }
    private static void manualAdoption(){
        DuelWaitPolicy p=new DuelWaitPolicy();
        check(!manual(p,false)&&!p.active(),"OFF cannot take ownership from a manually opened duel");
        p.observeWaiting(false);
        check(manual(p,true)&&p.phase()==DuelWaitPolicy.Phase.DUEL,"manual duel entry adopts before any merchant timer wait");
        check(!manual(p,true)&&p.phase()==DuelWaitPolicy.Phase.DUEL,"repeated manual duel observations are idempotent");
        p.pendingAdmission();
        check(!manual(p,true),"an active route is not reinitialized by another duel frame");
        p.observeEnabled(false);
        check(!p.returning(),"idempotent manual observation preserves possibly charged admission");
        p.settleAdmission(true);manual(p,true);p.observeEnabled(false);
        check(!p.returning(),"idempotent manual observation preserves an admitted last-ticket bout");
        p.result(false,false);
        check(p.returning(),"OFF still returns after the admitted result");
        check(!manual(p,false)&&p.returning(),"disabled manual adoption cannot cancel a committed return");
        check(manual(p,true)&&!p.returning(),"a new explicit manual entry replaces a stale committed return");
        p.observeEnabled(false);
        check(p.returning(),"new manual entry does not inherit the previous admitted flag");
        p.reset();p.onTown(true,true,true);
        check(manual(p,true)&&p.phase()==DuelWaitPolicy.Phase.DUEL,"manual entry takes over an already queued town departure");
        p.admit();p.result(true,true);
        check(p.returning(),"manual route also returns at confirmed zero");
        check(!p.onTown(true,true,true)&&!p.active(),"zero manual route yields its town frame to the original timer controller");
        check(!p.onTown(true,true,true),"normal town flow keeps its zero-ticket suppression");
        check(manual(p,true)&&p.phase()==DuelWaitPolicy.Phase.DUEL,"explicit new manual entry can recheck tickets in the same wait cycle");
        p.result(false,true);
        check(!p.returning(),"explicit manual re-entry clears the stale zero/return latch");
    }
    private static void emptyEntryAdmissionEvidence(){
        DuelWaitPolicy p=new DuelWaitPolicy();p.emptyEntry();
        check(!p.active(),"an idle empty observation cannot acquire duel ownership");
        p.onTown(true,true,true);p.leftTown();p.emptyEntry();
        check(p.returning(),"confirmed zero without a physically accepted ENTER returns town");
        check(!p.onTown(true,true,true)&&!p.active(),"empty entry yields the returning town frame to Popo");
        check(!p.onTown(true,true,true),"empty entry prevents automatic reentry in the same wait cycle");
        p.reset();p.onTown(true,true,true);p.leftTown();p.pendingAdmission();p.emptyEntry();
        check(!p.returning(),"a physically accepted last-ticket ENTER keeps its paid admission window");
        p.settleAdmission(true);p.emptyEntry();
        check(!p.returning(),"zero cannot abandon a charged last-ticket bout");
        p.result(false,true);p.emptyEntry();
        check(p.returning(),"zero at the next admission returns after the paid bout ends");
    }
    public static void main(String[] args){
        manualAdoption();
        emptyEntryAdmissionEvidence();
        DuelWaitPolicy p=new DuelWaitPolicy();
        check(!p.onTown(false,true,true),"default OFF preserves original wait");
        check(!p.onTown(true,false,true),"merchant before purchases is not a timer wait");
        check(p.onTown(true,true,false),"finished-shop waiting latch begins departure with timer already offscreen");
        check(p.onTown(true,true,true),"timer reappearance preserves the same accepted handoff");
        check(p.onTown(true,true,true),"same town preserves800ms departure delay");
        check(p.onTown(true,false,false),"accepted departure no longer depends on waiting or timer visibility");
        p.leftTown();check(p.active()&&!p.returning(),"recognized portal owns duels");
        check(p.onTown(true,false,false),"town-looking portal transition cannot release accepted duel ownership");
        for(int i=0;i<24;i++){
            p.admit();p.result(false,true);
            check(p.active()&&!p.returning(),"normal result continues without a village check "+i);
            p.observeWaiting(false);
            check(p.active()&&!p.returning(),"unobserved timer expiry cannot stop positive-ticket duels "+i);
        }
        p.result(true,true);check(p.returning(),"zero result returns for timer confirmation");
        p.admit();check(p.returning(),"stale loading cannot undo zero return");
        check(!p.onTown(true,true,true),"zero return yields this town frame to original timer check");
        check(!p.active(),"Popo controller resumes after confirmed zero return");
        check(!p.onTown(true,true,true),"zero tickets suppress reentry in the same wait cycle");
        p.onDuelMenu(true,true);check(!p.active(),"zero tickets also suppress automatic arena-menu adoption in the same wait cycle");
        p.observeWaiting(false);
        check(p.onTown(true,true,true),"new wait cycle can test replenished tickets");
        p.leftTown();p.admit();p.observeEnabled(false);
        check(!p.returning(),"explicit OFF lets admitted match finish");
        p.result(false,false);check(p.returning(),"OFF returns after a normal result");
        p.result(false,true);check(p.returning(),"committed OFF return cannot be revived by stale normal results");
        check(!p.onTown(false,true,true),"OFF return restores normal Popo wait");
        check(p.onTown(true,true,true),"OFF return must not falsely mark tickets zero");
        p.observeEnabled(false);check(p.returning(),"OFF before admission exits menu");
        check(!p.onTown(false,true,true),"pre-admission OFF yields normal town control");
        p.reset();check(!p.active(),"reset drops duel ownership");
        check(p.onTown(true,true,true),"timer can queue another departure");
        check(p.onTown(true,true,false),"timer loss before departure retains the accepted handoff");
        check(p.active(),"hidden timer cannot return control to Popo searching");
        p.onTown(true,true,true);p.leftTown();p.pendingAdmission();p.observeEnabled(false);
        check(!p.returning(),"potentially charged ENTER retains its transition window");
        p.settleAdmission(false);p.observeEnabled(false);
        check(p.returning(),"ignored ENTER cannot protect OFF forever");
        p.admit();check(!p.returning(),"late actual opponent protects an admitted match");
        p.result(false,false);p.admit();check(p.returning(),"completed OFF return remains committed");
        p.reset();p.onTown(true,true,true);p.leftTown();p.returnToTown(false);
        check(p.returning(),"explicit recovery can return without inventing zero tickets");
        p.reset();p.onDuelMenu(false,true);check(!p.active(),"OFF cannot adopt an arena menu");
        p.onDuelMenu(true,false);check(!p.active(),"unfinished shop cannot adopt an arena menu");
        p.onDuelMenu(true,true);check(p.active()&&p.phase()==DuelWaitPolicy.Phase.DUEL,"finished shop can adopt a manually reached arena menu");
        check(!p.onTown(false,true,false)&&!p.active(),"explicit OFF in an uncharged town returns control immediately");
        p.onDuelMenu(true,true);check(p.resumeTownDeparture(),"confirmed actual town can resume uncharged navigation");
        p.leftTown();p.pendingAdmission();check(!p.resumeTownDeparture(),"possibly charged admission blocks town recovery");
        p.settleAdmission(true);check(!p.resumeTownDeparture(),"admitted match blocks town recovery");
        p.result(true,true);check(!p.resumeTownDeparture(),"committed zero-ticket return blocks town recovery");
        System.out.println("PASS DuelWaitPolicyTest: "+checks+" assertions");
    }
}

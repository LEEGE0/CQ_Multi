package example.quiz;

import java.util.ArrayList;
import java.util.List;
import kr.cq.common.quiz.QuizGate;
import kr.cq.common.quiz.QuizVision;

/** Deterministic observations exercise actual production confidence/coordinators. */
public final class QuizTemporalRegression {
    private static int checks;
    private static final List<String> failures = new ArrayList<String>();
    private static final double[] CENTERS = {290, 338, 386, 434};
    private static final QuizIntegration.Coordinates XY = new CenteredCropCoordinates(768,432,0,0,768,432);

    private static QuizVision.Observation q(int rank, double best, double next, long hash, double shift) {
        double[] scores = {.1,.1,.1,.1};
        scores[4-rank] = best;
        scores[(5-rank)%4] = next;
        double[] centers = CENTERS.clone();
        for (int i=0; i<4; i++) centers[i] += shift;
        return new QuizVision.Observation(true, rank, scores, centers, hash, "deterministic medium fixture");
    }
    private static QuizVision.Observation medium() { return q(2,.65,.2,42,0); }
    private static QuizVision.Observation unknown() {
        return new QuizVision.Observation(true,0,new double[0],new double[0],42,"unknown");
    }
    private static void check(boolean value, String reason) {
        checks++;
        if (!value) failures.add(reason);
    }
    private static void test(String name, Runnable test) {
        int before = failures.size();
        test.run();
        System.out.println((before==failures.size() ? "PASS " : "FAIL ")+name);
    }

    private static final class Host implements QuizIntegration.Host {
        long now;
        boolean active=true;
        int answers, replays, refused;
        float lastX;
        QuizIntegration.Guard guard;
        QuizIntegration.Completion completion;
        public long nowMillis() {return now;}
        public boolean gameActive() {return active;}
        public boolean touchBusy() {return false;}
        public void releaseNormalGesture() {}
        public void tap(float x,float y,long duration,QuizIntegration.Guard guard,QuizIntegration.Completion completion) {
            this.guard=guard; this.completion=completion; lastX=x;
            if (!guard.allowed()) {refused++; completion.completed(false); return;}
            if (x==590) replays++;
            else if (x==162||x==260||x==357||x==455) answers++;
        }
        void complete(boolean delivered) {completion.completed(delivered);}
    }

    private static void cadenceEvidence() {
        int[] periods={33,50,66,79,80,100,300};
        for (int period:periods) {
            QuizEvidence e=new QuizEvidence(); int accepted=0;
            for (long at=1000; at<=1500; at+=period) {
                int rank=e.filter(medium(),at).rank;
                if(at<1080) check(rank==0,"medium candidate must not answer before80ms at "+period+"ms cadence");
                if(rank==2) accepted++;
            }
            check(accepted>0,"QuizEvidence starves at "+period+"ms cadence: stable rank2/.65/.20 for >=500ms never accepted");
        }
    }
    private static void anchorSeparation() {
        QuizEvidence e=new QuizEvidence();
        check(e.filter(medium(),1000).rank==0,"anchor starts pending");
        check(e.filter(medium(),1033).rank==0,"33ms agreement stays pending");
        check(e.filter(medium(),1066).rank==0,"66ms agreement stays pending");
        check(e.filter(medium(),1079).rank==0,"79ms agreement stays pending");
        check(e.filter(medium(),1080).rank==2,"80ms agreement accepts despite intermediate fresh frames");
    }
    private static void cadenceAdapter() {
        QuizGate gate=new QuizGate();
        int answers=0;
        for(long at=1000;at<=1990;at+=33) {
            QuizGate.Decision d=FishingQuizAdapter.step(gate,medium(),at,at,true);
            if(d.answerRank>0) {answers++;check(d.answerRank==2,"adapter chooses observed rank"); gate.answerSent(true);}
        }
        check(answers==1,"FishingQuizAdapter never answers stable rank2/.65/.20 at 33ms cadence (1000..1990)");
        FishingQuizAdapter.reset(gate);
    }
    private static void cadenceIntegration() {
        Host h=new Host(); QuizIntegration integration=new QuizIntegration(h);
        for(long at=1000;at<=1990;at+=33) {
            h.now=at;integration.onObservation(medium(),at,XY);
            if(h.completion!=null) h.complete(true);
        }
        check(h.answers==1,"QuizIntegration never answers stable rank2/.65/.20 at 33ms cadence (1000..1990)");
    }
    private static void evidenceControls() {
        QuizEvidence e=new QuizEvidence();
        check(e.filter(medium(),1000).rank==0,"one medium observation waits");
        check(e.filter(medium(),1080).rank==2,"80ms-separated medium pair accepts");
        e.reset(); check(e.filter(q(3,.95,.2,0,0),1000).rank==3,"strong frame accepts immediately");
        for(int kind=0;kind<7;kind++) {
            e.reset(); int accepted=0;
            for(int n=0;n<20;n++) {
                QuizVision.Observation o;
                switch(kind) {
                    case 0: o=q(2,.65,.60,42,0); break; // ambiguous margin
                    case 1: o=q(2,.57,.20,42,0); break; // weak
                    case 2: o=unknown(); break;
                    case 3: o=q(1+n%2,.65,.20,42,0); break; // rank changes
                    case 4: o=q(2,.65,.20,0,0); break; // missing question signature
                    case 5: o=q(2,.65,.20,n%2==0 ? 42 : 42^2047,0); break; // 11 changed bits
                    default:o=q(2,.65,.20,42,n%2==0 ? 0 : 6); // changed portrait centers
                }
                if(e.filter(o,1000+n*100).rank>0) accepted++;
            }
            check(accepted==0,"rejects ambiguous/weak/unknown/conflicting/zero-hash/hash-change/center-change control "+kind);
        }
        e.reset();e.filter(medium(),1000);
        check(e.filter(medium(),2501).rank==0,"candidate expires after1500ms");
        e.reset();e.filter(medium(),1000);
        check(e.filter(medium(),2500).rank==2,"candidate remains valid at1500ms boundary");
        e.reset();e.filter(medium(),1000);
        check(e.filter(q(1,.65,.2,42,0),1033).rank==0,"early conflicting rank resets evidence");
        check(e.filter(medium(),1099).rank==0,"cannot accept older rank across an early conflict");
        e.reset();e.filter(medium(),1000);
        check(e.filter(q(2,.65,.2,42^2047,0),1033).rank==0,"early hash mismatch resets evidence");
        check(e.filter(medium(),1099).rank==0,"cannot accept prior hash across an early mismatch");
        e.reset();e.filter(medium(),1000);
        check(e.filter(q(2,.65,.2,42,6),1033).rank==0,"early center mismatch resets evidence");
        check(e.filter(medium(),1099).rank==0,"cannot accept prior centers across an early mismatch");
        e.reset();e.filter(medium(),1000);
        check(e.filter(q(2,.65,.60,42,0),1033).rank==0,"early ambiguous frame resets evidence");
        check(e.filter(medium(),1099).rank==0,"cannot accept across an early ambiguous frame");
    }
    private static void adapterControls() {
        QuizGate g=new QuizGate();
        FishingQuizAdapter.step(g,medium(),1000,1000,true);
        check(FishingQuizAdapter.step(g,medium(),1000,1010,true).answerRank==0,"duplicate frame never confirms");
        check(FishingQuizAdapter.step(g,medium(),999,1010,true).answerRank==0,"out-of-order frame never confirms");
        check(FishingQuizAdapter.step(g,medium(),1100,1100,true).answerRank==2,"duplicates/out-of-order do not poison medium evidence");
        FishingQuizAdapter.reset(g);
        FishingQuizAdapter.step(g,medium(),1000,1000,true);
        check(FishingQuizAdapter.step(g,medium(),1100,2301,true).answerRank==0,"stale >1200ms adapter frame cannot confirm");
        check(FishingQuizAdapter.step(g,medium(),2400,2400,true).answerRank==0,"stale frame clears provisional evidence");
        check(FishingQuizAdapter.step(g,medium(),2500,2500,true).answerRank==2,"fresh observations automatically recover");
        FishingQuizAdapter.suspend(g);
        check(FishingQuizAdapter.step(g,q(3,.95,.2,42,0),3001,3000,true).answerRank==0,"future frame cannot answer");
        check(FishingQuizAdapter.step(g,q(3,.95,.2,42,0),-1,3000,true).answerRank==0,"negative frame cannot answer");
        check(FishingQuizAdapter.step(g,q(3,.95,.2,42,0),3000,3000,false).answerRank==0,"inactive host cannot answer");
        FishingQuizAdapter.reset(g);
        int answers=0,replays=0;
        for(long at=1000;at<=20000;at+=33) {
            QuizGate.Decision d=FishingQuizAdapter.step(g,unknown(),at,at,true);
            if(d.answerRank>0) answers++;
            if(d.replay) {replays++;check(FishingQuizAdapter.current(g,d),"replay has current action identity");g.replaySent(true);}
        }
        check(answers==0 && replays==2,"adapter unknown 33ms stream replays every9s without guessing");
        FishingQuizAdapter.reset(g);
    }
    private static void integrationControls() {
        Host h=new Host(); QuizIntegration q=new QuizIntegration(h);
        h.now=1000;q.onObservation(medium(),1000,XY);
        h.now=1100;q.onObservation(medium(),1100,XY);
        check(h.answers==1 && h.lastX==260,"standalone100ms medium pair dispatches correct rank");
        h.now=1700;check(h.guard.allowed(),"queued input guard permits600ms boundary");
        h.now=1701;check(!h.guard.allowed(),"queued input guard rejects601ms age");
        h.complete(false);q.reset();
        int before=h.answers;
        h.now=3000;q.onObservation(medium(),3000,XY);
        h.now=4301;q.onObservation(medium(),3100,XY);
        h.now=4400;q.onObservation(medium(),4400,XY);
        check(h.answers==before,"stale observation clears standalone provisional evidence");
        h.now=4500;q.onObservation(medium(),4500,XY);
        check(h.answers==before+1,"standalone fresh sequence recovers automatically");
        h.complete(true);q.reset();
        before=h.answers;
        for(long at=5000;at<=24000;at+=33) {
            h.now=at;q.onObservation(unknown(),at,XY);
            if(h.completion!=null) h.complete(true);
        }
        check(h.answers==before&&h.replays==2,"standalone unknown33ms stream replays every9s without guessing");
    }
    public static void main(String[] args) {
        String mode=args.length==0?"all":args[0];
        if(!"regressions".equals(mode)) {
            test("QuizEvidence ambiguity, animation identity and thresholds",new Runnable(){public void run(){evidenceControls();}});
            test("FishingQuizAdapter freshness and replay liveness",new Runnable(){public void run(){adapterControls();}});
            test("QuizIntegration600ms input guard and replay liveness",new Runnable(){public void run(){integrationControls();}});
        }
        if(!"controls".equals(mode)) {
            test("QuizEvidence cadence independence",new Runnable(){public void run(){cadenceEvidence();}});
            test("QuizEvidence retains the80ms qualifying anchor",new Runnable(){public void run(){anchorSeparation();}});
            test("FishingQuizAdapter real33ms medium stream",new Runnable(){public void run(){cadenceAdapter();}});
            test("QuizIntegration real33ms medium stream",new Runnable(){public void run(){cadenceIntegration();}});
        }
        for(String failure:failures) System.err.println("ASSERTION: "+failure);
        System.out.println("QuizTemporalRegression: "+checks+" checks, "+failures.size()+" failures");
        if(!failures.isEmpty()) System.exit(1);
    }
}

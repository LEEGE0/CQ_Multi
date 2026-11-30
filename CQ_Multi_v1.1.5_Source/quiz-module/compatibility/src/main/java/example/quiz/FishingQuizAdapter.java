package example.quiz;

import java.util.WeakHashMap;
import kr.cq.common.quiz.Frame;
import kr.cq.common.quiz.QuizGate;
import kr.cq.common.quiz.QuizVision;

/**
 * Quiz-only compatibility seam for the existing FishingService callbacks.
 * Detection, decisions, lifecycle methods and current() run on the same serial
 * host Handler. The worker-only inspect() method never accesses host state.
 * Bounded worker comparisons are bound to the session tokens captured with each frame.
 */
public final class FishingQuizAdapter {
    private static final WeakHashMap<QuizGate, State> STATES = new WeakHashMap<QuizGate, State>();

    // Lifecycle signals cross from the serial host to its single recognition worker.
    private static volatile long visionGeneration;
    private static final WeakHashMap<QuizVision,VisionSession> VISION_SESSIONS=new WeakHashMap<QuizVision,VisionSession>();
    private static final class VisionSession{
        final long lifecycle,capture,policy,source;
        VisionSession(long lifecycle,long capture,long policy,long source){this.lifecycle=lifecycle;this.capture=capture;this.policy=policy;this.source=source;}
        boolean same(long lifecycle,long capture,long policy,long source){return this.lifecycle==lifecycle&&this.capture==capture&&this.policy==policy&&this.source==source;}
    }
    private FishingQuizAdapter() {}

    private static final class State {
        final QuizEvidence evidence = new QuizEvidence();
        long firstAt = -1;
        long lastEvidenceAt = -1;
        QuizGate.Decision activeDecision;
        QuizVision.Observation activeSource,latest;
    }

    private static State state(QuizGate gate) {
        if (gate == null) throw new IllegalArgumentException("gate required");
        State state = STATES.get(gate);
        if (state == null) {
            state = new State();
            STATES.put(gate, state);
        }
        return state;
    }

    /** Early presence can stop normal input before expensive portrait matching finishes. */
    public static void detected(QuizGate gate, long capturedAt) {
        State state = state(gate);
        if (capturedAt >= 0 && (state.firstAt < 0 || capturedAt < state.firstAt)) {
            state.firstAt = capturedAt;
        }
        // Apply the timestamp on the serial decision path, never on the worker.
        gate.onDetected();
    }

    /** Static drop-in replacement for the original virtual QuizGate.step invocation. */
    public static QuizGate.Decision step(QuizGate gate, QuizVision.Observation observation,
            long capturedAt, long now, boolean permitted) {
        State state = state(gate);
        if (state.firstAt >= 0 && state.firstAt <= now) gate.onDetected(state.firstAt);

        boolean fresh = permitted && observation != null && capturedAt >= 0 &&
            capturedAt <= now && now - capturedAt <= QuizGate.MAX_FRAME_AGE_MS;
        if (!fresh) {
            suspend(gate);
            // Negative timestamps are invalid even though the legacy Gate does not
            // explicitly reject them. A null observation requests a fresh frame.
            return gate.step(capturedAt < 0 ? null : observation, capturedAt, now, permitted);
        }

        QuizVision.Observation filtered = observation;
        if (capturedAt > state.lastEvidenceAt) {
            state.lastEvidenceAt = capturedAt;
            state.latest=observation;
            if(state.activeDecision!=null&&state.activeDecision.answerRank>0&&
                    !QuizEvidence.sameQuestion(state.activeSource,observation)){
                state.activeDecision=null;state.activeSource=null;
                gate.deferAction();gate.suspend();state.evidence.reset();
            }
            filtered = state.evidence.filter(observation, capturedAt);
        }
        // Duplicate/out-of-order frames are passed to Gate, which returns a wait
        // decision before reading their rank; they never advance QuizEvidence.
        QuizGate.Decision decision = gate.step(filtered, capturedAt, now, permitted);
        if(decision.replay)visionGeneration++;
        if (decision.answerRank > 0 || decision.confirm || decision.replay) {
            state.activeDecision = decision;
            state.activeSource=filtered;
        }
        if (decision.resumed || !decision.blockNormal) STATES.remove(gate);
        return decision;
    }

    /** Only the currently requested quiz gesture may pass a guard or completion. */
    public static boolean current(QuizGate gate, QuizGate.Decision decision) {
        State state = STATES.get(gate);
        if (state == null || decision == null || state.activeDecision != decision ||
                !gate.isBlocking()) return false;
        if (decision.answerRank > 0) return gate.answerPending(decision.answerRank)&&
            QuizEvidence.sameQuestion(state.activeSource,state.latest);
        return decision.confirm || decision.replay;
    }

    public static void reset(QuizGate gate) {
        if (gate == null) throw new IllegalArgumentException("gate required");
        STATES.remove(gate);
        visionGeneration++;
        gate.reset();
    }

    /** Invalidate old gestures/confidence while keeping the established recovery timer. */
    public static void suspend(QuizGate gate) {
        visionGeneration++;
        State previous = state(gate);
        State replacement = new State();
        replacement.firstAt = previous.firstAt;
        STATES.put(gate, replacement);
        gate.deferAction();
        gate.suspend();
    }

    /** Keep a 150ms margin inside the existing 600ms input-freshness limit. */
    public static long comparisonBudgetNs(long capturedAt, long now) {
        if (capturedAt < 0 || now < 0) return 0;
        long age = now > capturedAt ? now - capturedAt : 0;
        return Math.min(250L, Math.max(0L, 450L - age)) * 1_000_000L;
    }

    public static QuizVision.Observation inspect(QuizVision vision, Frame frame,
            long capturedAt, long now) {
        if (vision == null) throw new IllegalArgumentException("vision required");
        // Without captured session provenance, each call is deliberately independent.
        // Use the explicit-token overload for bounded work spanning fresh captures.
        vision.reset();
        synchronized(VISION_SESSIONS){VISION_SESSIONS.remove(vision);}
        return vision.inspect(frame, comparisonBudgetNs(capturedAt, now));
    }

    /** Tokens belong to the CAPTURE, not to the time this queued worker begins. */
    public static QuizVision.Observation inspect(QuizVision vision,Frame frame,long capturedAt,long now,
            long captureEpoch,long policyGeneration,long sourceGeneration){
        if(vision==null)throw new IllegalArgumentException("vision required");
        long generation=visionGeneration;
        synchronized(VISION_SESSIONS){
            VisionSession previous=VISION_SESSIONS.get(vision);
            if(previous==null||!previous.same(generation,captureEpoch,policyGeneration,sourceGeneration)){
                vision.reset();
                VISION_SESSIONS.put(vision,new VisionSession(generation,captureEpoch,policyGeneration,sourceGeneration));
            }
        }
        return vision.inspect(frame,comparisonBudgetNs(capturedAt,now));
    }
}

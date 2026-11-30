package example.quiz;

import kr.cq.common.quiz.Frame;
import kr.cq.common.quiz.QuizGate;
import kr.cq.common.quiz.QuizVision;

/**
 * Host wiring example, not a capture service or an Android permission provider.
 * Run onFrame, guard checks, completion callbacks and reset on ONE serialized dispatcher.
 * Android hosts should use SystemClock.uptimeMillis() for both frame times and nowMillis().
 */
public final class QuizIntegration {
    private static final long INPUT_MAX_FRAME_AGE_MS = 600;
    public interface Coordinates {
        float screenX(int canonicalX);
        float screenY(int canonicalY);
    }
    public interface Guard { boolean allowed(); }
    public interface Completion { void completed(boolean delivered); }
    public interface Host {
        long nowMillis();
        boolean gameActive();
        boolean touchBusy();
        void releaseNormalGesture();
        /**
         * No random wait. Check guard immediately before dispatch. Invoke completed ONCE
         * after actual completion/cancellation, also when dispatch fails. Never report
         * merely accepting/queuing a gesture as successful delivery.
         * Host must also guard target window, crop changes, overlays and touch bounds.
         */
        void tap(float screenX, float screenY, long durationMillis,
                Guard guard, Completion completion);
    }

    private final Host host;
    private final QuizVision vision = new QuizVision();
    private final Runnable externalRecognitionReset;
    private final QuizGate gate = new QuizGate();
    private final QuizEvidence evidence = new QuizEvidence();
    private QuizVision.Observation latest;
    private long latestAt = -1;
    private boolean inFlight;
    private long generation;
    private long requestSequence;
    private long activeRequest;
    private QuizGate.Decision activeDecision;
    private QuizVision.Observation activeSource;
    private QuizVision.Observation answerSource;
    private String status = "";

    public QuizIntegration(Host host) {
        this(host,null);
    }

    /** Optional lifecycle connection when onObservation receives results from a separate worker. */
    public QuizIntegration(Host host,Runnable externalRecognitionReset) {
        if (host == null) throw new IllegalArgumentException("host required");
        this.host = host;
        this.externalRecognitionReset=externalRecognitionReset;
    }

    private void resetRecognition(){
        vision.reset();
        if(externalRecognitionReset!=null)externalRecognitionReset.run();
    }

    /** Return true to suppress ALL ordinary app automation for this frame. */
    public boolean onFrame(Frame canonicalFrame, long capturedAt, final Coordinates coordinates) {
        return onObservation(canonicalFrame == null || !canonicalFrame.landscape ? null :
                vision.inspect(canonicalFrame), capturedAt, coordinates);
    }

    /** Worker-computed immutable observation; call only on the host's serial dispatcher. */
    public boolean onObservation(QuizVision.Observation observation, long capturedAt,
            final Coordinates coordinates) {
        long now = host.nowMillis();
        boolean active = host.gameActive();
        if (active && observation != null && observation.present && !observation.result &&
                capturedAt >= 0 && capturedAt <= now && now - capturedAt <= QuizGate.DECISION_BUDGET_MS) {
            gate.onDetected(capturedAt);
        }
        if (!active || observation == null ||
                capturedAt > now || now - capturedAt > QuizGate.MAX_FRAME_AGE_MS) {
            suspend();
            status = "최신 게임 화면 대기";
            return true;
        }
        if (latestAt >= 0 && capturedAt <= latestAt) return true;
        latestAt = capturedAt;
        latest = evidence.filter(observation, capturedAt);
        if (latest.present) {
            gate.onDetected();
            host.releaseNormalGesture();
        }
        if(answerSource!=null&&!QuizEvidence.sameQuestion(answerSource,latest)){
            generation++;activeRequest=0;inFlight=false;activeDecision=null;activeSource=null;answerSource=null;
            gate.deferAction();gate.suspend();evidence.reset();
            latest=evidence.filter(observation,capturedAt);
        }
        if(inFlight&&!relevant(activeDecision,activeSource,latest)){
            generation++;activeRequest=0;inFlight=false;activeDecision=null;activeSource=null;
            gate.deferAction();gate.suspend();evidence.reset();
            latest=evidence.filter(observation,capturedAt);
        }
        if (inFlight) return true;
        final QuizVision.Observation source = latest;
        final QuizGate.Decision decision = gate.step(source, capturedAt, now, true);
        status = decision.status;
        if (!decision.blockNormal) return false;
        host.releaseNormalGesture();
        if (decision.answerRank == 0 && !decision.replay && !decision.confirm) return true;
        if(decision.answerRank>0)answerSource=source;
        if (coordinates == null || host.touchBusy()) {
            gate.deferAction();
            return true;
        }
        final long requestGeneration = generation;
        final long requestId = ++requestSequence;
        activeRequest = requestId;
        activeDecision=decision;activeSource=source;
        inFlight = true;
        try {
            host.tap(coordinates.screenX(decision.x), coordinates.screenY(decision.y), 45,
                new Guard() {
                    @Override public boolean allowed() {
                        long current = host.nowMillis();
                        return requestGeneration == generation && requestId == activeRequest && inFlight && host.gameActive() &&
                            latestAt <= current && current - latestAt <= INPUT_MAX_FRAME_AGE_MS &&
                            (decision.answerRank == 0 || gate.answerPending(decision.answerRank)) &&
                            relevant(decision, source, latest);
                    }
                }, new Completion() {
                    @Override public void completed(boolean delivered) {
                        finish(requestGeneration, requestId, decision, source, delivered);
                    }
                });
        } catch (RuntimeException failure) {
            finish(requestGeneration, requestId, decision, source, false);
            throw failure;
        }
        return true;
    }

    private void finish(long token, long requestId, QuizGate.Decision decision,
            QuizVision.Observation source, boolean delivered) {
        if (token != generation || requestId != activeRequest || !inFlight) return;
        inFlight = false;activeDecision=null;activeSource=null;
        boolean accepted = delivered && host.gameActive() &&
            (decision.answerRank == 0 || (gate.answerPending(decision.answerRank) &&
                relevant(decision, source, latest)));
        if (decision.confirm) gate.confirmSent(accepted, host.nowMillis());
        else if (decision.replay) {gate.replaySent(accepted);resetRecognition();}
        else {gate.answerSent(accepted);if(accepted)answerSource=null;}
    }

    /** Call when stopping, changing game/window/crop, or discarding a capture session. */
    public void reset() {
        generation++;
        inFlight = false;activeDecision=null;activeSource=null;answerSource=null;
        latest = null;
        latestAt = -1;
        gate.reset();
        resetRecognition();
        evidence.reset();
        host.releaseNormalGesture();
        status = "";
    }

    /** Temporary loss of a usable capture; does not release an established quiz block. */
    public void suspend() {
        generation++;
        inFlight = false;activeDecision=null;activeSource=null;answerSource=null;
        latest = null;
        latestAt = -1;
        gate.deferAction();
        gate.suspend();
        resetRecognition();
        evidence.reset();
        host.releaseNormalGesture();
    }

    public String status() { return status; }

    /** Same immutable-question policy as the source app's HostPolicy.quizRelevant. */
    private static boolean relevant(QuizGate.Decision decision,
            QuizVision.Observation source, QuizVision.Observation current) {
        if (source == null || current == null || !current.present) return false;
        if (decision.confirm) return current.result && current.confirm;
        if (current.result) return false;
        if (decision.answerRank > 0) return decision.answerRank <= 4&&QuizEvidence.sameQuestion(source,current);
        if (source.targetHash == 0 || current.targetHash == 0)
            return decision.replay && source.targetHash == current.targetHash;
        return decision.replay && Long.bitCount(source.targetHash ^ current.targetHash) <= 22;
    }
}

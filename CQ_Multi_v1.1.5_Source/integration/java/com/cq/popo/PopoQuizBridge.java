package com.cq.popo;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;
import android.app.KeyguardManager;
import android.graphics.Path;
import android.graphics.Rect;
import android.os.PowerManager;
import android.os.SystemClock;
import android.widget.LinearLayout;
import com.cq.popo.core.Observation;
import example.quiz.QuizIntegration;
import kr.cq.common.quiz.QuizGate;

/** Per-pane main-Handler adapter; the shared broker serializes physical gestures. */
public final class PopoQuizBridge implements QuizIntegration.Host {
    interface Entropy {int nextInt(int bound);}
    private final PopoService service;
    private final QuizIntegration quiz;
    private final Entropy entropy;
    /** Short human-like jitter; the old 200~800ms wait often outlived the 600ms frame freshness. */
    static final int TAP_DELAY_MIN_MS=60,TAP_DELAY_SPAN_MS=121;
    /** A ready answer waits this long for the next capture instead of failing on an aged frame. */
    static final long FRESH_FRAME_WAIT_MS=900,FRESH_FRAME_POLL_MS=40;
    /** Capture as soon as Android allows while a quiz is on screen. */
    static final int QUIZ_CAPTURE_DELAY_MS=100;
    private int token=Integer.MIN_VALUE;
    private long epoch;
    private boolean gestureInFlight;
    private boolean quizOwnsInput;
    private PendingTap activeTap;
    private QuizSnapshot latest;

    /** A freshness-only wait with no detected quiz does not own farm input. */
    public boolean ownsInput(){return quizOwnsInput;}

    public PopoQuizBridge(PopoService service) {
        this(service,new Entropy(){
            private final java.util.Random random=new java.util.Random();
            public int nextInt(int bound){return random.nextInt(bound);}
        });
    }

    PopoQuizBridge(PopoService service,Entropy entropy) {
        this.service=service;
        this.entropy=entropy;
        quiz=new QuizIntegration(this,new Runnable(){
            public void run(){service.quizRecognition().resetRecognition();}
        });
    }

    /** True means the original Controller.next MUST NOT execute for this frame. */
    public boolean onFrame(int requestedToken, Observation hostObservation, Rect bounds) {
        QuizSnapshot snapshot=hostObservation.quiz;
        if((token!=Integer.MIN_VALUE&&token!=requestedToken) || (latest!=null && !latest.viewport.equals(bounds))) {
            reset();
        }
        token=requestedToken;
        if(snapshot!=null&&(!snapshot.current(requestedToken)||!snapshot.viewport.equals(bounds)))snapshot=null;
        latest=snapshot;
        long now=nowMillis();
        if(snapshot!=null&&snapshot.observation.present&&snapshot.capturedAt>=0&&
                snapshot.capturedAt<=now&&now-snapshot.capturedAt<=QuizGate.MAX_FRAME_AGE_MS)
            quizOwnsInput=true;
        boolean blocked=quiz.onObservation(snapshot==null?null:snapshot.observation,
                snapshot==null?-1:snapshot.capturedAt,snapshot);
        if(!blocked)quizOwnsInput=false;
        // Fresh frames continue during the random wait. A question/UI conflict
        // must invalidate the old queued input before it reaches Android.
        if(activeTap!=null&&!activeTap.dispatched&&!activeTap.eligible())activeTap.finish(false);
        if(blocked) {
            PopoService.access$9(service).onUnavailable();
            String status=quiz.status();
            PopoService.access$10(service,status.isEmpty()?"퀴즈 처리 중":status);
            service.scheduleQuizCapture(QUIZ_CAPTURE_DELAY_MS);
        }
        return blocked;
    }

    public void reset() {
        epoch++;
        token=Integer.MIN_VALUE;
        latest=null;
        quiz.reset();
        quizOwnsInput=false;
        discardQueuedTap();
    }

    public void suspend() {
        epoch++;
        latest=null;
        quiz.suspend();
        discardQueuedTap();
    }

    public long nowMillis(){return SystemClock.uptimeMillis();}

    public boolean gameActive() {
        if(!PopoService.access$5(service).accepts(token,PopoService.access$7(service)))return false;
        PowerManager power=(PowerManager)service.getSystemService("power");
        KeyguardManager lock=(KeyguardManager)service.getSystemService("keyguard");
        if(power==null || lock==null || !power.isInteractive() || lock.isKeyguardLocked())return false;
        return latest!=null && latest.current(token) && latest.viewport.equals(service.quizCurrentBounds());
    }

    public boolean touchBusy(){return gestureInFlight;}

    public void releaseNormalGesture() {
        // reset/suspend also call this for ordinary capture gaps. Only an
        // established quiz may take input away from an already armed duel.
        if(quizOwnsInput)service.duelPauseForQuiz();
    }

    private boolean safePoint(float x,float y) {
        if(latest==null || Float.isNaN(x) || Float.isNaN(y) ||
                Float.isInfinite(x) || Float.isInfinite(y))return false;
        Rect b=latest.viewport;
        if(x<b.left || x>=b.right || y<b.top || y>=b.bottom)return false;
        LinearLayout panel=PopoService.access$2(service);
        if(panel!=null && panel.getVisibility()==0) {
            int[] location=new int[2];panel.getLocationOnScreen(location);
            if(x>=location[0]-2 && x<location[0]+panel.getWidth()+2 &&
                    y>=location[1]-2 && y<location[1]+panel.getHeight()+2)return false;
        }
        return true;
    }

    public void tap(float x,float y,long duration,QuizIntegration.Guard guard,
            final QuizIntegration.Completion completion) {
        if(gestureInFlight || !quizOwnsInput || !guard.allowed() || !gameActive() || !freshFrame() || !safePoint(x,y)) {
            completion.completed(false);
            return;
        }
        float[] point=randomButtonPoint(x,y);
        if(point==null||!safePoint(point[0],point[1])){completion.completed(false);return;}
        gestureInFlight=true;
        activeTap=new PendingTap(point[0],point[1],duration,guard,completion);
        PopoService.access$4(service).postDelayed(activeTap,TAP_DELAY_MIN_MS+entropy.nextInt(TAP_DELAY_SPAN_MS));
    }

    private boolean freshFrame(){
        long now=nowMillis();
        return latest!=null&&latest.capturedAt>=0&&latest.capturedAt<=now&&now-latest.capturedAt<=600;
    }

    private float[] randomButtonPoint(float x,float y){
        // These are QuizGate's verified answer/replay/confirm button centres.
        // Two canonical pixels stay well inside their supplied button artwork.
        int[] xs={162,260,357,455,590,384};
        for(int i=0;i<xs.length;i++){
            int cy=i==5?350:368;
            if(Math.abs(x-latest.screenX(xs[i]))>.5f||Math.abs(y-latest.screenY(cy))>.5f)continue;
            int dx=entropy.nextInt(5)-2,dy=entropy.nextInt(5)-2;
            return new float[]{latest.screenX(xs[i]+dx),latest.screenY(cy+dy)};
        }
        return null;
    }

    private void discardQueuedTap(){
        PendingTap previous=activeTap;
        activeTap=null;gestureInFlight=false;
        if(previous!=null)previous.finish(false);
    }

    private final class PendingTap implements Runnable {
        final float x,y;
        final long duration,requestEpoch=epoch,waitUntil=nowMillis()+TAP_DELAY_MIN_MS+TAP_DELAY_SPAN_MS+FRESH_FRAME_WAIT_MS;
        final QuizIntegration.Guard guard;
        final QuizIntegration.Completion completion;
        final Runnable watchdog=new Runnable(){public void run(){finish(false);}};
        boolean dispatched,finished;
        PendingTap(float x,float y,long duration,QuizIntegration.Guard guard,QuizIntegration.Completion completion){
            this.x=x;this.y=y;this.duration=duration;this.guard=guard;this.completion=completion;
        }
        boolean eligible(){return requestEpoch==epoch&&quizOwnsInput&&guard.allowed()&&gameActive()&&freshFrame()&&safePoint(x,y);}
        public void run(){
            if(finished)return;
            if(activeTap!=this){finish(false);return;}
            // Only an aged capture is worth waiting for: the next frame re-runs every check.
            if(!freshFrame()&&requestEpoch==epoch&&quizOwnsInput&&nowMillis()<waitUntil){
                PopoService.access$4(service).postDelayed(this,FRESH_FRAME_POLL_MS);return;
            }
            if(!eligible()){finish(false);return;}
            releaseNormalGesture();
            if(!eligible()){finish(false);return;}
            Path path=new Path();path.moveTo(x,y);
            GestureDescription gesture=new GestureDescription.Builder().addStroke(
                    new GestureDescription.StrokeDescription(path,0,duration)).build();
            AccessibilityService.GestureResultCallback callback=new AccessibilityService.GestureResultCallback(){
                public void onCompleted(GestureDescription g){finish(true);}
                public void onCancelled(GestureDescription g){finish(false);}
            };
            try {
                boolean queued=service.submitGesture(gesture,callback,PopoService.access$4(service),()->{
                    if(finished)return;
                    dispatched=true;
                    PopoService.access$4(service).postDelayed(watchdog,1500);
                },()->!finished&&activeTap==this&&eligible(),false);
                if(!queued)finish(false);
            } catch(RuntimeException failure) {finish(false);}
        }
        void finish(boolean delivered){
            if(finished)return;
            finished=true;
            PopoService.access$4(service).removeCallbacks(this);
            PopoService.access$4(service).removeCallbacks(watchdog);
            if(activeTap==this){
                activeTap=null;
                gestureInFlight=false;
            }
            completion.completed(delivered&&requestEpoch==epoch);
            if(requestEpoch==epoch&&PopoService.access$5(service).accepts(token,PopoService.access$7(service)))
                service.scheduleQuizCapture(QUIZ_CAPTURE_DELAY_MS);
        }
    }
}

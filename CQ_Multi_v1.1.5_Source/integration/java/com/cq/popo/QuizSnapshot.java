package com.cq.popo;

import android.graphics.Bitmap;
import android.graphics.Rect;
import android.os.SystemClock;
import java.util.Arrays;
import example.quiz.CenteredCropCoordinates;
import example.quiz.QuizIntegration;
import kr.cq.common.quiz.Frame;
import kr.cq.common.quiz.QuizVision;

/** Worker-only capture adapter. Retains no Bitmap or pixel array after inspection. */
public final class QuizSnapshot implements QuizIntegration.Coordinates {
    private final Recognition owner;
    private final QuizCaptureSession.Token token;
    public final QuizVision.Observation observation;
    public final long capturedAt;
    public final Rect viewport;
    private final CenteredCropCoordinates coordinates;

    private QuizSnapshot(Recognition owner,QuizVision.Observation observation, long capturedAt, Rect viewport,
            int width, int height,QuizCaptureSession.Token token) {
        this.owner=owner;
        this.token=token;
        this.observation = observation;
        this.capturedAt = capturedAt;
        this.viewport = new Rect(viewport);
        coordinates = new CenteredCropCoordinates(width,height,viewport.left,viewport.top,
                viewport.width(),viewport.height());
    }

    /** One facade owns one recognition history, even when pane session ids match. */
    public static final class Recognition {
        private final QuizVision vision=new QuizVision();
        private final QuizCaptureSession session=new QuizCaptureSession(vision);
        public QuizCaptureSession.Token captureToken(int sessionId,Rect requested,Rect controls){
            return session.capture(sessionId,new int[]{requested.left,requested.top,requested.right,requested.bottom,
                    controls==null?0:controls.left,controls==null?0:controls.top,
                    controls==null?0:controls.right,controls==null?0:controls.bottom});
        }

        public void resetRecognition(){session.reset();}

        public QuizSnapshot capture(Bitmap croppedGame, Rect viewport, Rect controls,
                long capturedAt,QuizCaptureSession.Token token) {
            int width=croppedGame.getWidth(),height=croppedGame.getHeight();
            if(width<=height || height<=0 || viewport.isEmpty())
                throw new IllegalArgumentException("landscape viewport required");
            int[] pixels=new int[Math.multiplyExact(width,height)];
            croppedGame.getPixels(pixels,0,width,0,0,width,height);
            if(controls!=null && !controls.isEmpty()) {
                int left=Math.max(0,(int)Math.floor((controls.left-viewport.left)*(double)width/viewport.width()));
                int right=Math.min(width,(int)Math.ceil((controls.right-viewport.left)*(double)width/viewport.width()));
                int top=Math.max(0,(int)Math.floor((controls.top-viewport.top)*(double)height/viewport.height()));
                int bottom=Math.min(height,(int)Math.ceil((controls.bottom-viewport.top)*(double)height/viewport.height()));
                if(right>left && bottom>top)
                    for(int y=top;y<bottom;y++)Arrays.fill(pixels,y*width+left,y*width+right,0xff000000);
            }
            Frame frame=Frame.normalize(pixels,width,height);
            // Leave 150ms of the 600ms input-freshness limit for posting, UI checks and dispatch.
            long headroomMs=450L-Math.max(0L,SystemClock.uptimeMillis()-capturedAt);
            long comparisonNs=Math.min(250L,Math.max(0L,headroomMs))*1_000_000L;
            QuizVision.Observation observation=session.inspect(token,frame,comparisonNs,
                    new int[]{viewport.left,viewport.top,viewport.right,viewport.bottom,width,height});
            return new QuizSnapshot(this,observation,capturedAt,viewport,width,height,token);
        }
    }

    public boolean current(int session){return owner.session.current(token,session);}

    public float screenX(int x){return coordinates.screenX(x);}
    public float screenY(int y){return coordinates.screenY(y);}
}

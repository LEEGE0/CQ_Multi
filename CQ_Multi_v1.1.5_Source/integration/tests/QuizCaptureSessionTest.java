package com.cq.popo;

import java.awt.image.BufferedImage;
import java.io.File;
import java.util.Arrays;
import javax.imageio.ImageIO;
import kr.cq.common.quiz.Frame;
import kr.cq.common.quiz.QuizVision;

/** Real resumable vision bound to the session/source captured before worker queuing. */
public final class QuizCaptureSessionTest {
    private static int checks;
    private static final int[] SOURCE={0,0,1536,709,70,100,290,180};
    private static final int[] ACTUAL={0,0,1536,709,1536,709};
    public static void main(String[] args)throws Exception {
        BufferedImage im=ImageIO.read(new File("quiz-module/lighting-regression/fixtures/4601.jpg"));
        Frame frame=Frame.normalize(im.getRGB(0,0,im.getWidth(),im.getHeight(),null,0,im.getWidth()),im.getWidth(),im.getHeight());
        Frame hidden=frame.copy();
        for(int y=113;y<204;y++)Arrays.fill(hidden.pixels,y*768+101,y*768+660,0xffeeeeee);
        QuizCaptureSession scope=new QuizCaptureSession(new QuizVision());
        QuizCaptureSession.Token old=scope.capture(7,SOURCE);
        check(drain(scope,old,frame).rank==3,"same captured provenance resumes complete comparison");
        check(scope.inspect(scope.capture(7,SOURCE),hidden,250_000_000L,ACTUAL).rank==3,"new frame token with same session/source retains moving quartet");
        check(!scope.current(old,8),"different host session cannot accept old capture");
        scope.reset();
        QuizCaptureSession.Token fresh=scope.capture(8,SOURCE);
        check(!scope.current(old,7),"reset invalidates queued capture before it starts");
        check(!scope.inspect(old,frame,250_000_000L,ACTUAL).present,"late old worker cannot install an old quartet");
        check(scope.inspect(fresh,hidden,250_000_000L,ACTUAL).rank==0,"new session cannot reuse queued old quartet");
        check(drain(scope,fresh,frame).rank==3,"new session can establish its own quartet");
        int[] changedSource=SOURCE.clone();changedSource[4]++;
        QuizCaptureSession.Token movedPanel=scope.capture(8,changedSource);
        check(scope.inspect(movedPanel,hidden,250_000_000L,ACTUAL).rank==0,"changed capture overlay invalidates resumable source");
        check(drain(scope,movedPanel,frame).rank==3,"changed source can compare normally");
        int[] changedActual=ACTUAL.clone();changedActual[0]++;
        check(scope.inspect(movedPanel,hidden,250_000_000L,changedActual).rank==0,"actual cropped geometry invalidates prior reference");
        QuizCaptureSession other=new QuizCaptureSession(new QuizVision());
        check(!other.current(movedPanel,8),"another capture owner cannot accept a token");
        int[] mutable=SOURCE.clone();QuizCaptureSession.Token immutable=scope.capture(9,mutable);mutable[0]=999;
        check(drain(scope,immutable,frame).rank==3,"copied request source can establish reference");
        check(scope.inspect(scope.capture(9,SOURCE),hidden,250_000_000L,ACTUAL).rank==3,"request source cannot be mutated after capture");
        System.out.println("QuizCaptureSessionTest: "+checks+" checks passed");
    }
    private static QuizVision.Observation drain(QuizCaptureSession scope,QuizCaptureSession.Token token,Frame frame){
        QuizVision.Observation o=null;
        for(int i=0;i<40;i++){o=scope.inspect(token,frame,250_000_000L,ACTUAL);if(o.rank>0)return o;}
        return o;
    }
    private static void check(boolean ok,String message){checks++;if(!ok)throw new AssertionError(message);}
}

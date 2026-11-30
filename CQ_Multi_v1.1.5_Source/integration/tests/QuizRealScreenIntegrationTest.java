package example.quiz;

import java.awt.image.BufferedImage;
import java.io.File;
import javax.imageio.ImageIO;
import kr.cq.common.quiz.Frame;
import kr.cq.common.quiz.QuizVision;

/** Real screenshot through vision, confidence, Gate, guards and inverse touch mapping. */
public final class QuizRealScreenIntegrationTest {
    private static int checks;
    private static final class Host implements QuizIntegration.Host {
        long now=1000;int taps;float x,y;QuizIntegration.Completion completion;
        public long nowMillis(){return now;}
        public boolean gameActive(){return true;}
        public boolean touchBusy(){return false;}
        public void releaseNormalGesture(){}
        public void tap(float x,float y,long duration,QuizIntegration.Guard guard,QuizIntegration.Completion completion){
            check(guard.allowed(),"current frame permits gesture");
            taps++;this.x=x;this.y=y;this.completion=completion;
        }
    }
    public static void main(String[] args)throws Exception {
        BufferedImage im=ImageIO.read(new File("quiz-module/tests/fixtures/4588.jpg"));
        Frame frame=Frame.normalize(im.getRGB(0,0,im.getWidth(),im.getHeight(),null,0,im.getWidth()),im.getWidth(),im.getHeight());
        QuizVision vision=new QuizVision();
        QuizIntegration.Coordinates xy=new CenteredCropCoordinates(im.getWidth(),im.getHeight(),0,0,im.getWidth(),im.getHeight());
        Host host=new Host();QuizIntegration integration=new QuizIntegration(host);
        QuizVision.Observation first=vision.inspect(frame);
        long deadline=System.nanoTime()+9_000_000_000L;
        while(first.scores.length!=4&&System.nanoTime()<deadline){
            check(first.rank==0||first.rank==4,"incomplete comparison never selects a wrong rank");
            first=vision.inspect(frame);
        }

        check(first.rank==4,"green hat is the leftmost/fourth-place candidate");
        check(integration.onObservation(first,host.now,xy),"quiz blocks ordinary Popo input");
        check(host.taps==0,"moderate score still needs a distinct fresh frame");
        host.now+=180;
        integration.onObservation(vision.inspect(frame),host.now,xy);
        check(host.taps==1,"consistent real-screen frames authorize one answer");
        check(host.x>=815&&host.x<=950&&host.y>=576&&host.y<=634,"inverse mapping lands inside the real fourth-place button");
        host.now+=180;integration.onObservation(vision.inspect(frame),host.now,xy);
        check(host.taps==1,"no duplicate tap before actual gesture completion");
        host.completion.completed(true);
        System.out.println("QuizRealScreenIntegrationTest: "+checks+" checks passed (desktop simulated host, not Android)");
    }
    private static void check(boolean value,String message){if(!value)throw new AssertionError(message);checks++;}
}

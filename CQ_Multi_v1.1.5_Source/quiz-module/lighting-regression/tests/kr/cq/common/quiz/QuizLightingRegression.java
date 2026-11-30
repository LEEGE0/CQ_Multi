package kr.cq.common.quiz;

import example.quiz.CenteredCropCoordinates;
import example.quiz.FishingQuizAdapter;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.image.BufferedImage;
import java.io.File;
import java.util.Arrays;
import javax.imageio.ImageIO;

/**
 * Real-photo regression through shipped vision + unchanged Fishing confidence gate.
 * Expected ranks are visual correspondences, NOT labels confirmed by a game result.
 * Variants of one image are not independent accuracy samples.
 */
public final class QuizLightingRegression {
    private static int checks, failures, cases;
    private static final int[] ANSWER_X = {0,162,260,357,455};
    private static final int[][] SCREEN_BUTTON_X = {{0,0},{335,474},{495,634},{654,793},{813,953}};

    private static final class Input {
        final Frame frame;
        final int width, height;
        Input(Frame frame, int width, int height) {
            this.frame=frame;this.width=width;this.height=height;
        }
    }

    public static void main(String[] args) throws Exception {
        File fixtures=new File(args.length==0?"fixtures":args[0]);
        for(Object[] fixture:new Object[][] {
                {"4588.jpg",4},{"4601.jpg",3},{"aura-2.jpeg",4}}) {
            String name=(String)fixture[0];
            int expected=(Integer)fixture[1];
            BufferedImage image=ImageIO.read(new File(fixtures,name));
            if(image==null)throw new IllegalArgumentException("Cannot decode "+name);
            Input original=input(image);
            checkCase(name+" original",original,expected);
            BufferedImage scaled=resize(image,1280,Math.round(image.getHeight()*1280f/image.getWidth()));
            Input capture=input(scaled);
            checkCase(name+" capture1280",capture,expected);
            for(double gain:new double[]{.9,1.1}) {
                checkCase(name+" brightness="+gain,new Input(brightness(original.frame,gain),original.width,original.height),expected);
                checkCase(name+" capture1280 brightness="+gain,new Input(brightness(capture.frame,gain),capture.width,capture.height),expected);
            }
            for(int delta:new int[]{-1,1})
                checkCase(name+" shift="+delta,new Input(shift(original.frame,delta),original.width,original.height),expected);
            Frame mirrored=original.frame.copy();
            for(int y=113;y<204;y++)for(int x=101;x<660;x++)
                mirrored.pixels[y*768+x]=original.frame.pixels[y*768+760-x];
            checkCase(name+" upper mirror",new Input(mirrored,original.width,original.height),5-expected);
            negativeCases(name,original.frame,expected);
        }
        System.out.println("QuizLightingRegression: "+checks+" checks, "+cases+
                " positive cases, "+failures+" failures (3 real images + derived variants; visual labels)");
        if(failures>0)throw new AssertionError(failures+" real-photo lighting regression failures");
    }

    private static void checkCase(String label,Input input,int expected) {
        cases++;
        QuizVision vision=new QuizVision();
        long start=System.nanoTime();
        QuizVision.Observation observed=vision.inspect(input.frame);
        while(observed.scores.length!=4&&System.nanoTime()-start<9_000_000_000L){
            if(observed.rank!=0&&observed.rank!=expected)throw new AssertionError(label+" returned a wrong partial rank");
            observed=vision.inspect(input.frame);
        }
        double elapsed=(System.nanoTime()-start)/1e6;
        System.out.println(label+": "+observed+" ms="+elapsed);
        check(observed.present&&!observed.result,label+" quiz question detected");
        check(observed.centers.length==4,label+" all4portraits localized");
        check(observed.rank==expected,label+" visual expected rank="+expected);
        int index=4-expected;
        double best=observed.scores.length==4?observed.scores[index]:-1;
        double other=-1;
        if(observed.scores.length==4)for(int i=0;i<4;i++)if(i!=index)other=Math.max(other,observed.scores[i]);
        check(best>=.58&&best-other>=.10,label+" unchangedconfidence .58/.10; best="+best+" other="+other);

        QuizGate gate=new QuizGate();
        QuizGate.Decision first=FishingQuizAdapter.step(gate,observed,1000,1000,true);
        check(first.blockNormal,label+" ordinary automation blocked during quiz");
        check(first.answerRank==0||first.answerRank==expected,label+" firstframe never chooses a wrong rank");
        QuizGate.Decision pending=first;
        if(first.answerRank==0) {
            // A duplicate frame must not count as independent evidence.
            QuizGate.Decision duplicate=FishingQuizAdapter.step(gate,observed,1000,1010,true);
            check(duplicate.answerRank==0,label+" duplicate frame does not confirm candidate");
            QuizVision.Observation second=vision.inspect(input.frame);
            pending=FishingQuizAdapter.step(gate,second,1180,1180,true);
            check(pending.answerRank==expected,label+" secondfreshframe requests expected answer");
        } else {
            check(FishingQuizAdapter.current(gate,first),label+" strong firstframe owns request");
            QuizGate.Decision duplicate=FishingQuizAdapter.step(gate,observed,1180,1180,true);
            check(duplicate.answerRank==0,label+" no duplicate answer while pending");
        }
        check(pending.answerRank==expected&&pending.x==ANSWER_X[expected]&&pending.y==368,
                label+" unchangedrank button coordinates");
        CenteredCropCoordinates map=new CenteredCropCoordinates(input.width,input.height,0,0,1536,709);
        float sx=map.screenX(pending.x),sy=map.screenY(pending.y);
        check(pending.answerRank>0&&sx>=SCREEN_BUTTON_X[expected][0]&&sx<=SCREEN_BUTTON_X[expected][1]&&sy>=575&&sy<=635,
                label+" inverse mapping lies inside real answer button");
        check(FishingQuizAdapter.current(gate,pending),label+" actualhostguard allows current request");
        if(pending.answerRank>0)gate.answerSent(true);
        check(!FishingQuizAdapter.current(gate,pending),label+" realcompletion consumes current request");
        QuizGate.Decision after=FishingQuizAdapter.step(gate,observed,1360,1360,true);
        check(after.answerRank==0,label+" no repeated answer after actualcompletion");
        FishingQuizAdapter.reset(gate);
    }

    private static void negativeCases(String label,Frame original,int expected) {
        Frame absentTarget=original.copy();
        for(int y=250;y<345;y++)Arrays.fill(absentTarget.pixels,y*768+256,y*768+350,0xff534936);
        reject(label+" missingtarget",absentTarget);
        Frame noPortraits=original.copy();
        for(int y=113;y<204;y++)Arrays.fill(noPortraits.pixels,y*768+101,y*768+660,0xffeeeeee);
        reject(label+" missingallupperportraits",noPortraits);

        QuizVision.Observation observation=new QuizVision().inspect(original);
        if(observation.centers.length==4) {
            // Duplicate the target hero into an adjacent upper slot using the measured
            // portrait centers, without giving manual centers to the recognizer.
            int from=4-expected,to=from==3?2:from+1;
            int source=(int)Math.round(observation.centers[from]);
            int destination=(int)Math.round(observation.centers[to]);
            int radius=Math.max(8,(int)Math.floor(Math.abs(destination-source)/2.0)-1);
            Frame duplicate=original.copy();
            for(int y=113;y<204;y++)for(int dx=-radius;dx<=radius;dx++)
                duplicate.pixels[y*768+destination+dx]=original.pixels[y*768+source+dx];
            reject(label+" duplicatedupperportrait",duplicate);
        }
    }

    private static void reject(String label,Frame frame) {
        QuizVision vision=new QuizVision();
        QuizVision.Observation first=vision.inspect(frame);
        QuizGate gate=new QuizGate();
        QuizGate.Decision a=FishingQuizAdapter.step(gate,first,2000,2000,true);
        QuizGate.Decision b=FishingQuizAdapter.step(gate,vision.inspect(frame),2180,2180,true);
        System.out.println(label+": "+first+" answers="+a.answerRank+","+b.answerRank);
        check(a.answerRank==0&&b.answerRank==0,label+" no answer from absent/ambiguous portrait");
        FishingQuizAdapter.reset(gate);
    }

    private static Input input(BufferedImage image) {
        int w=image.getWidth(),h=image.getHeight();
        return new Input(Frame.normalize(image.getRGB(0,0,w,h,null,0,w),w,h),w,h);
    }
    private static BufferedImage resize(BufferedImage source,int w,int h) {
        BufferedImage result=new BufferedImage(w,h,BufferedImage.TYPE_INT_RGB);
        Graphics2D graphics=result.createGraphics();
        graphics.setRenderingHint(RenderingHints.KEY_INTERPOLATION,RenderingHints.VALUE_INTERPOLATION_BILINEAR);
        graphics.drawImage(source,0,0,w,h,null);graphics.dispose();return result;
    }
    private static Frame brightness(Frame source,double gain) {
        Frame result=source.copy();
        for(int i=0;i<result.pixels.length;i++) {
            int c=result.pixels[i];result.pixels[i]=0xff000000|
                clamp(((c>>>16)&255)*gain)<<16|clamp(((c>>>8)&255)*gain)<<8|clamp((c&255)*gain);
        }
        return result;
    }
    private static Frame shift(Frame source,int delta) {
        Frame result=source.copy();
        for(int y=0;y<432;y++)for(int x=0;x<768;x++)
            result.pixels[y*768+x]=source.pixels[y*768+Math.max(0,Math.min(767,x-delta))];
        return result;
    }
    private static int clamp(double value) { return Math.max(0,Math.min(255,(int)Math.round(value))); }
    private static void check(boolean condition,String message) {
        checks++;if(!condition){failures++;System.out.println("FAIL: "+message);}
    }
}

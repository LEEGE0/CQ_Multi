package kr.cq.common.quiz;

import java.awt.image.BufferedImage;
import java.io.File;
import java.util.Arrays;
import javax.imageio.ImageIO;

/** Real-photo ordered-quartet evidence must survive animation and bounded slices. */
public final class QuizResumableVisionTest {
    private static int checks;
    public static void main(String[] args)throws Exception {
        Frame original=photo(args[0]);
        long budget=args.length>1?Long.parseLong(args[1]):80_000_000L;
        QuizVision vision=new QuizVision();
        QuizVision.Observation first=vision.inspect(original,1_000_000L);
        check(first.present&&first.rank==0,"short first slice has no partial answer");
        Frame hidden=original.copy();
        for(int y=113;y<204;y++)Arrays.fill(hidden.pixels,y*768+101,y*768+660,0xffeeeeee);
        QuizVision.Observation last=null;
        for(int n=0;n<1000;n++){
            Frame current=n%2==0?hidden:original.copy();
            // Confetti pixels in the comparison strip change without changing the question.
            current.pixels[114*768+105+n%500]=0xff223344+n;
            last=vision.inspect(current,budget);
            check(last.rank==0||last.rank==3,"never returns a wrong rank during animation");
            if(last.rank==3)break;
        }
        check(last.rank==3,"full ordered quartet finishes despite later hidden strip");
        check(vision.inspect(hidden,budget).rank==3,"fresh same target retains saved quartet after it leaves");
        Frame newTarget=original.copy();
        for(int y=250;y<345;y++)Arrays.fill(newTarget.pixels,y*768+256,y*768+350,0xff534936);
        check(vision.inspect(newTarget,budget).rank==0,"missing/new target invalidates saved quartet");
        check(vision.inspect(hidden,budget).rank==0,"old comparison cannot leak after target loss");
        vision.inspect(original,1_000_000L);
        vision.inspect(null,0L);
        check(vision.inspect(hidden,budget).rank==0,"UI loss invalidates pending comparison");
        vision.reset();
        check(vision.inspect(hidden,budget).rank==0,"lifecycle reset invalidates worker-owned state");
        for(int n=0;n<100&&vision.inspect(original,budget).rank!=3;n++){}
        check(vision.inspect(hidden,budget).rank==3,"establishpositivecacheforhiddenstripbeforeconflict");
        Frame reversed=original.copy();
        for(int y=113;y<204;y++)for(int x=101;x<660;x++)reversed.pixels[y*768+x]=original.pixels[y*768+760-x];
        check(vision.inspect(reversed,1L).rank==0,"same-target reordered quartet cannot reuse old rank");
        check(vision.inspect(hidden,budget).rank==0,"cachedhiddenframecannotbypasslatchedorderconflict");
        check(vision.inspect(hidden,budget).rank==0,"observedorderconflict surviveslaterblankstrip");
        check(vision.inspect(original,budget).rank==3,"explicitoriginalquartetagreementclearsconflict");
        vision.reset();
        QuizVision.Observation changed=vision.inspect(reversed,budget);
        for(int n=0;n<100&&changed.rank==0;n++)changed=vision.inspect(reversed,budget);
        check(changed.rank==2,"reordered reference is fully compared before returning its new rank");
        System.out.println("QuizResumableVisionTest: "+checks+" checks passed");
    }
    static Frame photo(String path)throws Exception {
        BufferedImage img=ImageIO.read(new File(path));int w=img.getWidth(),h=img.getHeight();
        return Frame.normalize(img.getRGB(0,0,w,h,null,0,w),w,h);
    }
    static void check(boolean okay,String label){checks++;if(!okay)throw new AssertionError(label);}
}

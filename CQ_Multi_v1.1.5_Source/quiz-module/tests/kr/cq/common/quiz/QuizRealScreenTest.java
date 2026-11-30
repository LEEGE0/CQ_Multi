package kr.cq.common.quiz;

import java.awt.image.BufferedImage;
import java.io.File;
import java.lang.reflect.Method;
import java.util.Arrays;
import javax.imageio.ImageIO;

/** One user-provided screenshot and derived cases, not independent game accuracy data. */
public final class QuizRealScreenTest {
    private static int checks,failures;
    public static void main(String[] args)throws Exception {
        BufferedImage image=ImageIO.read(new File("tests/fixtures/4588.jpg"));
        Frame original=Frame.normalize(image.getRGB(0,0,image.getWidth(),image.getHeight(),null,0,image.getWidth()),image.getWidth(),image.getHeight());
        checkCase("original",original,4);
        Frame flipped=original.copy();
        for(int y=113;y<204;y++)for(int x=101;x<660;x++)
            flipped.pixels[y*768+x]=original.pixels[y*768+760-x];
        checkCase("upper mirrored",flipped,1);
        for(double gain:new double[]{.75,1.15}){
            Frame adjusted=original.copy();
            for(int i=0;i<adjusted.pixels.length;i++){
                int c=adjusted.pixels[i];adjusted.pixels[i]=0xff000000|
                    (clamp(((c>>>16)&255)*gain)<<16)|(clamp(((c>>>8)&255)*gain)<<8)|clamp((c&255)*gain);
            }
            checkCase("brightness "+gain,adjusted,4);
        }
        Frame scenery=original.copy();
        for(int y=0;y<432;y++)for(int x=0;x<768;x++)if(x<100||x>660||y>411)
            scenery.pixels[y*768+x]=0xff105080;
        checkCase("outside scenery",scenery,4);
        for(int shift:new int[]{-1,1}){
            Frame shifted=original.copy();
            for(int y=0;y<432;y++)for(int x=0;x<768;x++)
                shifted.pixels[y*768+x]=original.pixels[y*768+Math.max(0,Math.min(767,x-shift))];
            checkCase("one-pixel shift "+shift,shifted,4);
        }
        Frame missing=original.copy();
        for(int y=140;y<204;y++)Arrays.fill(missing.pixels,y*768+383,y*768+430,0xffeeeeee);
        QuizVision.Observation absent=new QuizVision().inspect(missing);
        check(absent.rank==0,"one missing portrait must not authorize a rank");
        Frame noTarget=original.copy();
        for(int y=250;y<345;y++)Arrays.fill(noTarget.pixels,y*768+256,y*768+350,0xff534936);
        check(new QuizVision().inspect(noTarget).rank==0,"missing target must not authorize a rank");
        System.out.println("QuizRealScreenTest: "+checks+" checks; failures="+failures+" (1 real screenshot + derived variants)");
        if(failures>0)throw new AssertionError(failures+" real-screen regression failures");
    }
    private static int clamp(double v){return Math.max(0,Math.min(255,(int)Math.round(v)));}
    private static void checkCase(String name,Frame frame,int expected)throws Exception {
        long start=System.nanoTime(),deadline=start+9_000_000_000L;QuizVision vision=new QuizVision();
        QuizVision.Observation observation=vision.inspect(frame);
        while(observation.scores.length!=4&&System.nanoTime()<deadline){
            if(observation.rank!=0&&observation.rank!=expected)throw new AssertionError(name+" returned a wrong partial rank");
            observation=vision.inspect(frame);
        }
        System.out.println(name+": "+observation+" ms="+(System.nanoTime()-start)/1e6);
        check(observation.present&&!observation.result,name+" quiz UI");
        check(observation.centers.length==4,name+" four portraits");
        check(observation.rank==expected,name+" expected rank "+expected);
        if(observation.scores.length==4){
            int index=4-expected;double other=-1;
            for(int i=0;i<4;i++)if(i!=index)other=Math.max(other,observation.scores[i]);
            check(observation.scores[index]>=.58&&observation.scores[index]-other>=.10,name+" existing confidence threshold");
        }else check(false,name+" needs complete scores");
    }
    private static void check(boolean condition,String message){checks++;if(!condition){failures++;System.out.println("FAIL: "+message);}}
}

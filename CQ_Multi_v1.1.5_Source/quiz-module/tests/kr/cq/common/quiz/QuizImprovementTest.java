package kr.cq.common.quiz;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Arrays;

/** Deterministic component fixtures, NOT a real-game accuracy measurement. */
public final class QuizImprovementTest {
    private static int checks;
    private static Method matcher;
    private static boolean colorConsistent;
    private static final int[] BOX={280,260,310,320};
    private static final double[] CENTERS={290,338,386,434};
    private static final class Fixture {
        int[] argb=new int[768*432];
        int[] red=new int[argb.length];
        int expected;
    }
    private static int shade(int x,int y,int seed) {
        double wave=Math.sin(x*.57+seed)*Math.cos(y*.39+seed*.6);
        double detail=Math.sin(x*.23+y*.61+seed*2.1);
        return clamp((int)Math.round(128+55*wave+35*detail));
    }
    private static int clamp(int x){return Math.max(0,Math.min(255,x));}
    private static int pixel(int x,int y,int seed,boolean flatRed){
        int r=flatRed?130:shade(x,y,seed);
        int g=shade(x+4,y+2,seed+11),b=shade(x+7,y+5,seed+23);
        return 0xff000000|(r<<16)|(g<<8)|b;
    }
    private static Fixture fixture(int expected,boolean flatRed,boolean mirror,double angle,double scale,int seed){
        Fixture f=new Fixture();f.expected=expected;Arrays.fill(f.argb,0xffeeeeee);
        for(int y=0;y<61;y++)for(int x=0;x<31;x++)f.argb[(260+y)*768+280+x]=pixel(x,y,seed,flatRed);
        double a=Math.toRadians(angle),c=Math.cos(a),s=Math.sin(a);
        for(int k=0;k<4;k++){
            double useScale=k==expected?scale:1;
            double useC=k==expected?c:1,useS=k==expected?s:0;
            boolean flip=k==expected&&mirror;
            for(int yy=125;yy<194;yy++)for(int xx=(int)CENTERS[k]-22;xx<=(int)CENTERS[k]+22;xx++){
                double dx=xx-CENTERS[k],dy=yy-159;
                double sx=(useC*dx+useS*dy)/useScale;
                double sy=(-useS*dx+useC*dy)/useScale;
                if(flip)sx=-sx;
                int x=(int)Math.round(sx+15),y=(int)Math.round(sy+17);
                if(x>=0&&x<31&&y>=0&&y<35){
                    int color=pixel(x,y,k==expected?seed:seed+31+k*13,flatRed);
                    f.argb[yy*768+xx]=color;
                }
            }
        }
        for(int i=0;i<f.red.length;i++)f.red[i]=(f.argb[i]>>>16)&255;
        return f;
    }
    private static double[] scores(Fixture f)throws Exception{
        PortraitMatcher.Search search=PortraitMatcher.start(f.argb,BOX,CENTERS);
        PortraitMatcher.Result result=null;long deadline=System.nanoTime()+9_000_000_000L;
        while(result==null&&System.nanoTime()<deadline)result=search.advance(250_000_000L);
        if(result==null)throw new AssertionError("fixture comparison did not finish within9s");
        colorConsistent=result.colorConsistent;return result.scores;
    }
    private static int winner(double[] scores){int best=0;for(int i=1;i<4;i++)if(scores[i]>scores[best])best=i;return best;}
    private static void check(boolean ok,String msg){if(!ok)throw new AssertionError(msg);checks++;}
    public static void main(String[] args)throws Exception{
        matcher=QuizVision.class.getDeclaredMethod("match",int[].class,int[].class,int[].class,double[].class);
        matcher.setAccessible(true);
        boolean baseline=args.length>0&&args[0].equals("--baseline");
        Fixture flat=fixture(2,true,false,0,1,17);
        double[] score=scores(flat);
        if(!baseline)check(winner(score)==2&&score[2]>=.70,"constant-red portrait must use other channels: "+Arrays.toString(score));
        int correct=0,total=0,accepted=0,acceptedCorrect=0;long[] times=new long[24];
        for(int n=0;n<24;n++){
            int expected=n%4;
            boolean flip=(n&4)!=0;
            double angle=new double[]{0,-15,15,-30,30,7.5}[n%6];
            double scale=new double[]{1,.8,1.1,.95}[n%4];
            Fixture f=fixture(expected,n%3==0,flip,angle,scale,17+n*7);
            long start=System.nanoTime();score=scores(f);times[n]=System.nanoTime()-start;
            int best=winner(score);total++;
            if(best==expected)correct++;
            double second=-1;for(int i=0;i<4;i++)if(i!=best)second=Math.max(second,score[i]);
            if(colorConsistent&&score[best]>=.58&&score[best]-second>=.10){accepted++;if(best==expected)acceptedCorrect++;}
            for(double value:score)check(Double.isFinite(value)&&value>=-1.00001&&value<=1.00001,"finite normalized correlation");
        }
        Arrays.sort(times);
        System.out.println("SYNTHETIC matcher fixtures: "+correct+"/"+total+" ranked correctly; accepted="+accepted+" accepted_correct="+acceptedCorrect+"; median_ms="+(times[12]/1e6)+" max_ms="+(times[23]/1e6));
        check(correct>=22,"synthetic transformed/color fixture regression: "+correct+"/"+total);
        check(times[23]<10_000_000_000L,"one fixture must complete within 10s on this JVM");
        Fixture same=fixture(0,false,false,0,1,29);
        for(int y=125;y<194;y++)for(int x=-22;x<=22;x++)same.argb[y*768+(int)CENTERS[1]+x]=same.argb[y*768+(int)CENTERS[0]+x];
        for(int i=0;i<same.red.length;i++)same.red[i]=(same.argb[i]>>>16)&255;
        score=scores(same);
        check(Math.abs(score[0]-score[1])<.09,"identical portraits must remain ambiguous");
        System.out.println("QuizImprovementTest: "+checks+" checks passed; synthetic only, real-game accuracy unknown");
    }
}

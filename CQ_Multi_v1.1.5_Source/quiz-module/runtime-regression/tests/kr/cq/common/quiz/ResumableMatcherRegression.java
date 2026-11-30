package kr.cq.common.quiz;
import java.awt.image.BufferedImage;
import java.io.File;
import java.lang.reflect.Method;
import java.util.Arrays;
import javax.imageio.ImageIO;

/** Isolated desktop-only regression: product deadlines are never disabled. */
public final class ResumableMatcherRegression {
    static int checks;
    static Method start,advance;
    static final long SLICE=5_000_000L;
    public static void main(String[] args)throws Exception {
        try { start=PortraitMatcher.class.getDeclaredMethod("start",int[].class,int[].class,double[].class); }
        catch(NoSuchMethodException missing){throw new AssertionError("resumable matcher start API missing",missing);}
        start.setAccessible(true);
        Class<?> searchClass=start.getReturnType();
        advance=searchClass.getDeclaredMethod("advance",long.class);advance.setAccessible(true);
        Fixture synthetic=synthetic();
        compare("original-synthetic",synthetic,true);
        for(String path:args) compare(new File(path).getName(),photo(path),false);
        invalidCases();
        System.out.println("ResumableMatcherRegression: "+checks+" checks passed");
    }
    static final class Fixture {
        final int[] pixels,box;final double[] centers;
        Fixture(int[] p,int[] b,double[] c){pixels=p;box=b;centers=c;}
    }
    static void compare(String name,Fixture f,boolean snapshot)throws Exception {
        long baselineStart=System.nanoTime();
        BaselinePortraitMatcher.Result expected=BaselinePortraitMatcher.match(f.pixels,f.box,f.centers);
        double baselineMs=(System.nanoTime()-baselineStart)/1e6;
        int[] input=f.pixels.clone(),box=f.box.clone();double[] centers=f.centers.clone();
        long createStart=System.nanoTime();Object search=start.invoke(null,input,box,centers);
        double createMs=(System.nanoTime()-createStart)/1e6;
        check(advance.invoke(search,0L)==null,"zero budget leaves search pending");
        check(advance.invoke(search,-1L)==null,"negative budget leaves search pending");
        check(advance.invoke(search,1L)==null,"tiny budget yields without a partial result");
        if(snapshot){Arrays.fill(input,0);Arrays.fill(box,0);Arrays.fill(centers,0);}
        PortraitMatcher.Result result=null;int calls=0;long maxNs=0,totalNs=0;
        while(result==null&&calls<100000){
            long before=System.nanoTime();result=(PortraitMatcher.Result)advance.invoke(search,SLICE);
            long elapsed=System.nanoTime()-before;maxNs=Math.max(maxNs,elapsed);totalNs+=elapsed;calls++;
        }
        check(result!=null,name+" completed using short slices");
        check(result.scores.length==4,name+" returns all four scores");
        for(int i=0;i<4;i++){
            check(Double.isFinite(result.scores[i])&&result.scores[i]>=-1&&result.scores[i]<=1,name+" score bounds "+i);
            check(Math.abs(result.scores[i]-expected.scores[i])<=1e-12,name+" exact baseline score "+i+" expected="+expected.scores[i]+" actual="+result.scores[i]);
        }
        check(result.colorConsistent==expected.colorConsistent,name+" exact baseline confidence");
        check(advance.invoke(search,SLICE)==result,name+" completed search reuses full result");
        check(calls>1,name+" requires multiple 5ms slices");
        check(maxNs<500_000_000L,name+" does not run a full search in one short slice");
        PortraitMatcher.Result expired=PortraitMatcher.match(f.pixels,f.box,f.centers,1L);
        for(double score:expired.scores)check(score==-1,name+" legacy timeout discards partial scores");
        check(!expired.colorConsistent,name+" legacy timeout has no confidence");
        System.out.println(name+" box="+Arrays.toString(f.box)+" centers="+Arrays.toString(f.centers)+" scores="+Arrays.toString(result.scores)+" consistent="+result.colorConsistent+" calls="+calls+" max_slice_ms="+(maxNs/1e6)+" total_slice_ms="+(totalNs/1e6)+" baseline_unbounded_ms="+baselineMs+" create_ms="+createMs);
    }
    static void invalidCases()throws Exception {
        Object invalid=start.invoke(null,null,null,null);
        PortraitMatcher.Result result=(PortraitMatcher.Result)advance.invoke(invalid,SLICE);
        check(result!=null,"invalid input safely completes");
        check(!result.colorConsistent,"invalid input has no confidence");
        for(double score:result.scores)check(score==-1,"invalid input returns no score");
        int[][] boxes={{-1,250,300,300},{260,250,768,300},{260,250,300,432},{260,250,260,300}};
        for(int[] box:boxes){Object work=start.invoke(null,new int[768*432],box,new double[]{200,300,400,500});result=(PortraitMatcher.Result)advance.invoke(work,SLICE);check(result!=null&&!result.colorConsistent,"out-of-bounds box rejected");}
    }
    static Fixture photo(String path)throws Exception {
        BufferedImage img=ImageIO.read(new File(path));int w=img.getWidth(),h=img.getHeight();
        Frame f=Frame.normalize(img.getRGB(0,0,w,h,null,0,w),w,h);
        Method centers=QuizVision.class.getDeclaredMethod("centers",Frame.class);centers.setAccessible(true);
        int[] gray=new int[f.pixels.length];for(int i=0;i<gray.length;i++)gray[i]=Frame.gray(f.pixels[i]);
        Method box=QuizVision.class.getDeclaredMethod("targetBox",int[].class);box.setAccessible(true);
        int[] b=(int[])box.invoke(null,(Object)gray);double[] c=(double[])centers.invoke(null,f);
        check(b.length==4&&c.length==4,"photo geometry detected "+path);
        return new Fixture(f.pixels,b,c);
    }
    static Fixture synthetic(){
        int[] p=new int[768*432];Arrays.fill(p,0xffeeeeee);
        int[] box={280,260,300,300};double[] centers={300,340,380,420};
        for(int y=260;y<=300;y++)for(int x=280;x<=300;x++)p[y*768+x]=gray(texture(x-280,y-260,11));
        for(int c=0;c<4;c++)for(int y=0;y<23;y++)for(int x=0;x<21;x++)p[(148+y)*768+(int)centers[c]-10+x]=gray(texture(x,y,c==1?11:c+100));
        return new Fixture(p,box,centers);
    }
    static int texture(int x,int y,int seed){int bits=(x+1)*73856093^(y+1)*19349663^seed*83492791;bits^=bits>>>13;return 30+(bits&0x7fffffff)%180;}
    static int gray(int v){return 0xff000000|v<<16|v<<8|v;}
    static void check(boolean okay,String label){checks++;if(!okay)throw new AssertionError(label);}
}

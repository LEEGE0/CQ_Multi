package com.cq.popo;

import android.graphics.Rect;
import com.cq.popo.core.*;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.image.BufferedImage;
import java.lang.reflect.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import javax.imageio.ImageIO;

/** Retained real pixels only: no template pastes and no recovery of unseen strips. */
public final class LeftDiagnosticTest {
    static int checks;
    static final Map<String,RgbImage> templates=new HashMap<>();
    static void check(boolean value,String why){checks++;if(!value)throw new AssertionError(why);}
    static RgbImage read(Path file)throws Exception{BufferedImage im=ImageIO.read(file.toFile());return new RgbImage(im.getWidth(),im.getHeight(),im.getRGB(0,0,im.getWidth(),im.getHeight(),null,0,im.getWidth()));}
    static BufferedImage buffered(RgbImage im){BufferedImage result=new BufferedImage(im.width,im.height,BufferedImage.TYPE_INT_RGB);result.setRGB(0,0,im.width,im.height,im.pixels,0,im.width);return result;}
    static RgbImage farm(RgbImage canonical,boolean smooth){BufferedImage result=new BufferedImage(768,355,BufferedImage.TYPE_INT_RGB);Graphics2D g=result.createGraphics();g.setRenderingHint(RenderingHints.KEY_INTERPOLATION,smooth?RenderingHints.VALUE_INTERPOLATION_BILINEAR:RenderingHints.VALUE_INTERPOLATION_NEAREST_NEIGHBOR);g.drawImage(buffered(canonical),0,0,768,355,null);g.dispose();return new RgbImage(768,355,result.getRGB(0,0,768,355,null,0,768));}
    static int source(RgbImage image,int x,int y){return x<105||x>=1065||y<0||y>=540?0xff000000:image.pixels[y*1170+x];}
    static int sample(RgbImage image,double x,double y,boolean smooth){
        if(!smooth)return source(image,(int)Math.floor(x+.5),(int)Math.floor(y+.5));
        int x0=(int)Math.floor(x),y0=(int)Math.floor(y),rgb=0xff000000;double dx=x-x0,dy=y-y0;
        for(int shift=0;shift<=16;shift+=8){double value=0;for(int j=0;j<2;j++)for(int i=0;i<2;i++)value+=(source(image,x0+i,y0+j)>>shift&255)*(i==0?1-dx:dx)*(j==0?1-dy:dy);rgb|=(int)Math.round(value)<<shift;}
        return rgb;
    }
    static RgbImage reproject(RgbImage recorded,Rect oldCrop,Rect newCrop,boolean smooth){
        int[] pixels=new int[1170*540];Arrays.fill(pixels,0xff000000);
        for(int y=0;y<540;y++)for(int x=105;x<1065;x++){
            double physicalX=newCrop.left+(x-105+.5)*newCrop.width()/960;
            double physicalY=newCrop.top+(y+.5)*newCrop.height()/540;
            if(physicalX<oldCrop.left||physicalX>=oldCrop.right||physicalY<oldCrop.top||physicalY>=oldCrop.bottom)continue;
            double oldX=105+(physicalX-oldCrop.left)*960/oldCrop.width()-.5;
            double oldY=(physicalY-oldCrop.top)*540/oldCrop.height()-.5;
            pixels[y*1170+x]=sample(recorded,oldX,oldY,smooth);
        }
        return new RgbImage(1170,540,pixels);
    }
    static final class Match {
        final float score;final int x,y;
        Match(Object actual)throws Exception{check(actual!=null,"low-threshold measurement returns a candidate");Class<?> cls=actual.getClass();score=cls.getField("score").getFloat(actual);x=cls.getField("x").getInt(actual);y=cls.getField("y").getInt(actual);}
        String json(){return "{\"score\":"+score+",\"x\":"+x+",\"y\":"+y+"}";}
    }
    static Object find(RgbImage image,String template,float[] roi,float threshold)throws Exception{
        Class<?> cls=Class.forName("com.cq.popo.core.Matcher");Method find=cls.getMethod("find",RgbImage.class,RgbImage.class,int.class,int.class,int.class,int.class,float.class);
        return find.invoke(null,image,templates.get(template),(int)(image.width*roi[0]),(int)(image.height*roi[1]),(int)(image.width*roi[2]),(int)(image.height*roi[3]),threshold);
    }
    static final float[] START={.65f,.83f,.95f,.99f},ROOF={.01f,.13f,.95f,.45f},TROPHY={.45f,.42f,.95f,.64f};
    static final class Result {
        final Observation observation;final Match start,roof,trophy;
        Result(RgbImage image)throws Exception{observation=new Recognizer(templates).inspect(image);start=new Match(find(image,"town_start",START,0));roof=new Match(find(image,"town_left_roof",ROOF,0));trophy=new Match(find(image,"town_right_trophy",TROPHY,0));}
        String json(){return "{\"screen\":\""+observation.screen+"\",\"town_start\":"+start.json()+",\"town_left_roof\":"+roof.json()+",\"town_right_trophy\":"+trophy.json()+"}";}
    }
    static void unknownStaysBlack(RgbImage image){
        boolean black=true;for(int y=0;y<540;y++)for(int x=0;x<1170;x++)if(x<192||x>=1065||y<25||y>=516)black&=image.pixels[y*1170+x]==0xff000000;
        check(black,"all unrecoverable source strips stay black, including top25/bottom24 and left87 content pixels");
    }
    static void latestUnknownStaysBlack(RgbImage image){
        // Literal retained boundaries for old (104,296)-(1121,868) projected
        // into candidate (0,267)-(1121,897): left89/top25/bottom25 are unseen.
        boolean black=true;for(int y=0;y<540;y++)for(int x=0;x<1170;x++)if(x<194||x>=1065||y<25||y>=515)black&=image.pixels[y*1170+x]==0xff000000;
        check(black,"1310 reprojection leaves all unseen left89/top25/bottom25 strips and canonical margins black");
    }
    /** Catches a crop-fit regression using the narrower task from the 13:08 diagnostic. */
    static List<String> latestDiagnostic(Path fixtures,Path out)throws Exception{
        Rect outer=new Rect(0,0,1121,1080);
        check(PaneGeometry.applicationBounds(outer,outer).equals(outer),"1310 task/root bounds remain x0..1121 before client clipping");
        Rect oldApplication=PaneGeometry.applicationBounds(outer,outer,new Rect(104,84,2205,1080));
        check(oldApplication.equals(new Rect(104,84,1121,1080)),"1310 recorded display-wide left inset reproduces the old application bounds");
        Rect oldCrop=new PaneGeometry(oldApplication).contentBounds();
        check(oldCrop.equals(new Rect(104,296,1121,868)),"1310 recorded application reproduces the literal diagnostic crop");
        Rect correctedApplication=PaneGeometry.applicationBounds(outer,outer,new Rect(0,84,2205,1080));
        check(correctedApplication.equals(new Rect(0,84,1121,1080)),"1310 candidate keeps task/root x0 and the observed top/status client boundary");
        Rect corrected=new PaneGeometry(correctedApplication).contentBounds();
        check(corrected.equals(new Rect(0,267,1121,897)),"1310 candidate produces the independently derived corrected crop");
        RgbImage left=read(fixtures.resolve("1310-slot-1.png"));int[] untouched=left.pixels.clone();List<String> rows=new ArrayList<>();
        check(left.width==1170&&left.height==540,"1310 retained input has the recorded canonical dimensions");
        for(boolean smooth:new boolean[]{true,false}){
            String mode=smooth?"bilinear":"nearest";RgbImage correctedPixels=reproject(left,oldCrop,corrected,smooth);
            latestUnknownStaysBlack(correctedPixels);check(Arrays.equals(untouched,left.pixels),"1310 reprojection never mutates the recorded input");
            RgbImage correctedFarm=farm(correctedPixels,smooth);Result before=new Result(farm(left,smooth)),after=new Result(correctedFarm);
            check(before.observation.screen==Observation.Screen.UNKNOWN&&before.start.score<.89f,"1310 recorded left reproduces UNKNOWN below the original .89 gate with "+mode);
            check(before.start.x==619&&before.start.y==318,"1310 recorded marker reproduces its displaced farm position");
            check(after.start.x==619&&after.start.y==312,"1310 retained reprojection aligns the marker to the original town position");
            check(after.start.score-before.start.score>.10f,"1310 corrected geometry improves the retained genuine marker with "+mode);
            if(smooth){
                check(Math.abs(before.start.score-.75691724f)<.0001f&&Math.abs(after.start.score-.89690906f)<.0001f,"1310 bilinear measurements reproduce the retained real-pixel evidence");
                check(after.observation.screen==Observation.Screen.TOWN&&after.start.score>=.89f,"1310 bilinear offline retained-pixel trial reaches TOWN at the unchanged original gate");
                check(find(correctedFarm,"town_start",START,.89f)!=null,"1310 bilinear marker passes the actual original .89 matcher gate");
            }else{
                check(Math.abs(after.start.score-.8699755f)<.0001f,"1310 nearest measurement remains the recorded sub-threshold robustness trial");
                check(after.observation.screen==Observation.Screen.UNKNOWN&&after.start.score<.89f,"1310 nearest trial remains UNKNOWN and is not evidence of complete recovery");
                check(find(correctedFarm,"town_start",START,.89f)==null,"1310 nearest marker does not bypass the unchanged original gate");
            }
            ImageIO.write(buffered(correctedPixels),"png",out.resolve("1310-slot-1-reprojected-"+mode+".png").toFile());
            rows.add("{\"resampling\":\""+mode+"\",\"recorded_left\":"+before.json()+",\"retained_left_reprojected\":"+after.json()+"}");
            System.out.println("1310 "+mode+" recorded left="+before.observation.screen+" town_start="+before.start.score+" retained reprojection="+after.observation.screen+" town_start="+after.start.score+" at "+after.start.x+","+after.start.y+"; offline retained pixels only, not fresh capture/device proof");
        }
        return rows;
    }
    public static void main(String[] args)throws Exception{
        Path root=Paths.get(args[0]),fixtures=root.resolve("integration/left-diagnostic-tests/fixtures"),out=Paths.get(args[1]);Files.createDirectories(out);
        for(String name:Files.readAllLines(root.resolve("app/assets/templates/catalog.txt"))){name=name.trim();if(!name.isEmpty()&&!name.startsWith("#"))templates.put(name,read(root.resolve("app/assets/templates/"+name+".png")));}
        check(Recognizer.class.getProtectionDomain().getCodeSource().getLocation().toString().endsWith("/v105-core-original.jar"),"executes original APK recognizer");
        Rect oldCrop=new PaneGeometry(new Rect(104,84,1147,1080)).contentBounds();check(oldCrop.equals(new Rect(104,289,1147,875)),"recorded wrong client reproduces its actual recorded crop");
        Rect corrected=new PaneGeometry(new Rect(0,84,1147,1080)).contentBounds();check(corrected.equals(new Rect(0,259,1147,904)),"candidate client produces expected corrected crop");
        check(new PaneGeometry(new Rect(1170,84,2205,1080)).contentBounds().equals(new Rect(1170,291,2205,873)),"right pane geometry remains unchanged");
        RgbImage left=read(fixtures.resolve("slot-1.png")),right=read(fixtures.resolve("slot-2.png"));int[] untouched=left.pixels.clone();List<String> rows=new ArrayList<>();
        for(boolean smooth:new boolean[]{true,false}){
            String mode=smooth?"bilinear":"nearest";RgbImage correctedPixels=reproject(left,oldCrop,corrected,smooth);unknownStaysBlack(correctedPixels);check(Arrays.equals(untouched,left.pixels),"reprojection never mutates original diagnostic pixels");
            Result before=new Result(farm(left,smooth)),control=new Result(farm(right,smooth)),after=new Result(farm(correctedPixels,smooth));
            check(before.observation.screen==Observation.Screen.UNKNOWN,"real recorded left reproduces UNKNOWN with "+mode);check(control.observation.screen==Observation.Screen.TOWN,"real recorded right control remains TOWN with "+mode);
            check(after.observation.screen==Observation.Screen.UNKNOWN,"already-lost pixels cannot be claimed as recovered TOWN with "+mode);
            check(before.start.score<.89f&&after.start.score<.89f&&control.start.score>.89f,"unchanged original .89 gate is respected");
            check(after.start.score-before.start.score>(smooth?.10f:.07f),"retained real marker alignment improves under corrected geometry");
            check(after.start.x==619&&after.start.y==312&&control.start.x==619&&control.start.y==312,"corrected retained marker aligns with the working right control");
            check(find(farm(correctedPixels,smooth),"town_start",START,.89f)==null,"no threshold change manufactures a town marker");
            ImageIO.write(buffered(correctedPixels),"png",out.resolve("slot-1-reprojected-"+mode+".png").toFile());
            rows.add("{\"resampling\":\""+mode+"\",\"recorded_left\":"+before.json()+",\"recorded_right\":"+control.json()+",\"retained_left_reprojected\":"+after.json()+"}");
            System.out.println(mode+" recorded left="+before.observation.screen+" town_start="+before.start.score+" right="+control.observation.screen+" town_start="+control.start.score+" retained reprojection="+after.observation.screen+" town_start="+after.start.score+" at "+after.start.x+","+after.start.y);
        }
        List<String> latestRows=latestDiagnostic(fixtures,out);
        Files.write(out.resolve("results.json"),("{\"limitation\":\"Offline reprojected retained pixels only; unseen source remains black. Bilinear TOWN in the 1310 trial is not proof of fresh corrected capture, complete recovery or on-device TOWN recognition; its nearest trial remains UNKNOWN.\",\"original_town_start_threshold\":0.89,\"trials\":["+String.join(",",rows)+"],\"latest_1310_trials\":["+String.join(",",latestRows)+"]}\n").getBytes(StandardCharsets.UTF_8));
        System.out.println("PASS LeftDiagnosticTest "+checks+" checks; actual original core and retained user pixels");
    }
}

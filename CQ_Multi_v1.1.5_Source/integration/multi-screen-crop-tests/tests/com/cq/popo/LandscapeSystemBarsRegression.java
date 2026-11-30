package com.cq.popo;

import android.graphics.Bitmap;
import android.graphics.Rect;
import java.awt.image.BufferedImage;
import java.io.File;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import javax.imageio.ImageIO;

/** A service overlay may report zero insets while visible app system bars remain. */
public final class LandscapeSystemBarsRegression {
    private static int assertions;
    private static void check(boolean ok,String why){assertions++;if(!ok)throw new AssertionError(why);}
    private static void equal(Rect actual,Rect expected,String why){check(actual.equals(expected),why+": expected "+expected+", got "+actual);}
    private static DisplayClientBounds.Bar bar(int type,String title,int l,int t,int r,int b){return new DisplayClientBounds.Bar(type,title,new Rect(l,t,r,b));}
    private static List<DisplayClientBounds.Bar> landscapeBars(){
        return Arrays.asList(bar(3,"StatusBar",0,0,754,55),bar(3,"StatusBar",768,0,1448,55),bar(3,"NavigationBar0",1448,0,1536,709));
    }
    private static void boundsCases(){
        Rect left=new Rect(0,0,754,709),right=new Rect(768,0,1536,709),zeroInsets=new Rect(0,0,1536,709);
        equal(DisplayClientBounds.applicationBounds(left,new Rect(left),zeroInsets,landscapeBars()),new Rect(0,55,754,709),"visible left status bar must supplement zero service insets");
        equal(DisplayClientBounds.applicationBounds(right,new Rect(right),zeroInsets,landscapeBars()),new Rect(768,55,1448,709),"right app must exclude its status and navigation bars");
        equal(DisplayClientBounds.applicationBounds(right,null,null,landscapeBars()),new Rect(768,55,1448,709),"known visible bars still resolve a missing metrics/root fallback");
        equal(DisplayClientBounds.applicationBounds(left,new Rect(0,55,754,709),new Rect(0,55,1448,709),landscapeBars()),new Rect(0,55,754,709),"already inset root and metrics must not be inset twice");
        equal(left,new Rect(0,0,754,709),"task must remain immutable");
        equal(zeroInsets,new Rect(0,0,1536,709),"metrics must remain immutable");

        List<DisplayClientBounds.Bar> portrait=Arrays.asList(bar(3,"StatusBar",0,0,1080,112),bar(3,"NavigationBar0",0,2205,1080,2340));
        equal(DisplayClientBounds.applicationBounds(new Rect(0,0,1080,1147),null,null,portrait),new Rect(0,112,1080,1147),"portrait upper pane excludes status only");
        equal(DisplayClientBounds.applicationBounds(new Rect(0,1170,1080,2340),null,null,portrait),new Rect(0,1170,1080,2205),"portrait lower pane excludes navigation only");
        equal(DisplayClientBounds.applicationBounds(new Rect(50,20,1050,620),null,null,Arrays.asList(bar(3,"NavigationBar",50,20,95,620))),new Rect(95,20,1050,620),"left navigation edge supports a nonzero task origin");
        // Metadata titles are the identity boundary; geometry alone never identifies a bar.
        for(DisplayClientBounds.Bar ignored:Arrays.asList(
                bar(1,"StatusBar",0,0,754,55),bar(4,"StatusBar",0,0,754,55),
                bar(3,"NotificationShade",0,0,754,55),bar(3,"InputMethod",0,650,754,709),
                bar(3,"SplitScreenDivider",0,0,754,55),bar(3,"Game booster",0,0,754,55),
                bar(3,"StatusBar overlay",0,0,754,55),bar(3,"",0,0,754,55),
                bar(3,"StatusBar",0,0,754,500),bar(3,"NavigationBar0",0,0,754,709),
                bar(3,"StatusBar",20,0,700,55),bar(3,"StatusBar",0,100,754,155))){
            equal(DisplayClientBounds.applicationBounds(left,null,null,Collections.singletonList(ignored)),left,"unidentified, broad, partial or nonedge windows cannot move the app crop");
        }
        equal(DisplayClientBounds.applicationBounds(left,null,null,null),left,"missing bar metadata retains existing fallback");
        equal(DisplayClientBounds.applicationBounds(left,null,new Rect(),landscapeBars()),new Rect(),"known unusable metrics remain unusable");
        Rect mutable=new Rect(0,0,754,55);DisplayClientBounds.Bar captured=new DisplayClientBounds.Bar(3,"StatusBar",mutable);mutable.bottom=500;
        equal(DisplayClientBounds.applicationBounds(left,null,null,Collections.singletonList(captured)),new Rect(0,55,754,709),"published bar bounds must be immutable");
        equal(DisplayClientBounds.applicationBounds(left,null,null,Collections.singletonList(new DisplayClientBounds.Bar(3,null,null))),left,"unreadable title/bounds retain fallback");
    }
    private static Bitmap canonical(BufferedImage source,PaneGeometry geometry){
        Rect crop=geometry.contentBounds();
        Bitmap nativeFrame=new Bitmap(source.getSubimage(crop.left,crop.top,crop.width(),crop.height()));
        Bitmap scaled=Bitmap.createScaledBitmap(nativeFrame,960,540,true);
        int[] pixels=new int[960*540];scaled.getPixels(pixels,0,960,0,0,960,540);
        BufferedImage padded=new BufferedImage(1170,540,BufferedImage.TYPE_INT_RGB);
        padded.setRGB(105,0,960,540,pixels,0,960);return new Bitmap(padded);
    }
    private static void screenshot(boolean legacy)throws Exception{
        BufferedImage source=ImageIO.read(new File("integration/multi-fixtures/landscape.jpg"));
        check(source.getWidth()==1536&&source.getHeight()==709,"uploaded landscape fixture dimensions");
        // The screenshot supplies pixels, not device window metadata. These outer
        // bounds deliberately reproduce edge-to-edge roots and zero overlay insets.
        Rect left=new Rect(0,0,754,709),right=new Rect(768,0,1536,709),metrics=new Rect(0,0,1536,709);
        Rect leftBad=PaneGeometry.applicationBounds(left,new Rect(left),metrics);
        Rect rightBad=PaneGeometry.applicationBounds(right,new Rect(right),metrics);
        Rect leftFixed=legacy?leftBad:DisplayClientBounds.applicationBounds(left,new Rect(left),metrics,landscapeBars());
        Rect rightFixed=legacy?rightBad:DisplayClientBounds.applicationBounds(right,new Rect(right),metrics,landscapeBars());
        PaneGeometry a=new PaneGeometry(leftFixed),b=new PaneGeometry(rightFixed);
        BufferedImage clear=ImageIO.read(new File("app/assets/templates/stage_clear.png"));
        BufferedImage town=ImageIO.read(new File("app/assets/templates/town_start.png"));
        float badClear=TownStartMarker.score(canonical(source,new PaneGeometry(leftBad)),clear,.23f,.07f,.80f,.23f);
        float fixedClear=TownStartMarker.score(canonical(source,a),clear,.23f,.07f,.80f,.23f);
        float badTown=TownStartMarker.score(canonical(source,new PaneGeometry(rightBad)),town);
        float fixedTown=TownStartMarker.score(canonical(source,b),town);
        System.out.printf("4949 landscape stage_clear %.6f -> %.6f; town_start %.6f -> %.6f%n",badClear,fixedClear,badTown,fixedTown);
        check(badClear<.90f&&badTown<.89f,"zero service insets must reproduce both marker misses");
        check(fixedClear>=.90f,"visible status metadata must restore stage clear above retained .90 gate");
        check(fixedTown>=.89f,"visible bar metadata must restore town above retained .89 gate");
        equal(a.contentBounds(),new Rect(0,170,754,594),"left crop must match screenshot content");
        equal(b.contentBounds(),new Rect(768,191,1448,573),"unequal right crop must match screenshot content");
        check(Math.abs(a.screenY(270)-382)<.001f&&Math.abs(b.screenY(270)-382)<.001f,"different-height games retain the same content center");
        for(PaneGeometry geometry:Arrays.asList(a,b)){
            for(float x:new float[]{105,585,1064})check(Math.abs(geometry.canonicalX(geometry.screenX(x))-x)<.001f,"corrected crop retains inverse touch X");
            for(float y:new float[]{0,270,539})check(Math.abs(geometry.canonicalY(geometry.screenY(y))-y)<.001f,"corrected crop retains inverse touch Y");
        }
    }
    public static void main(String[] args)throws Exception{
        boolean legacy=Arrays.asList(args).contains("--legacy-service-insets");
        if(!legacy)boundsCases();screenshot(legacy);
        System.out.println("PASS LandscapeSystemBarsRegression: "+assertions+" assertions");
    }
}

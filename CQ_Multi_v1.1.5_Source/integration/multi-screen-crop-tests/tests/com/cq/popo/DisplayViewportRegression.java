package com.cq.popo;

import android.graphics.Bitmap;
import android.graphics.Rect;
import android.os.SystemClock;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.geom.AffineTransform;
import java.awt.image.BufferedImage;
import java.io.File;
import javax.imageio.ImageIO;

/** Recorded device bounds must align the actual sampled portal footer again. */
public final class DisplayViewportRegression {
    private static int assertions;
    private static void check(boolean value,String reason){if(!value)throw new AssertionError(reason);assertions++;}
    private static Rect resolve(Rect outer,Rect root,Rect displayClient){
        return PaneGeometry.applicationBounds(outer,root,displayClient);
    }
    private static void equal(Rect actual,Rect expected,String reason){check(actual.equals(expected),reason+": expected "+expected+", got "+actual);}
    private static void boundsCases(){
        // Literal on-device bounds from the game-record diagnostic, not inferred roots.
        Rect lower=new Rect(0,1170,1080,2340),upper=new Rect(0,0,1080,1147);
        Rect safe=new Rect(0,112,1080,2205);
        equal(PaneGeometry.applicationBounds(lower,new Rect(lower)),lower,"recorded root really fills the lower task");
        equal(new PaneGeometry(lower).contentBounds(),new Rect(0,1451,1080,2058),"reproduce exact recorded bad crop");
        Rect resolvedLower=resolve(lower,new Rect(lower),safe);
        equal(resolvedLower,new Rect(0,1170,1080,2205),"visible navigation bar must clip lower viewport");
        equal(new PaneGeometry(resolvedLower).contentBounds(),new Rect(0,1384,1080,1991),"lower content must move up 67 screen pixels");
        Rect resolvedUpper=resolve(upper,new Rect(upper),safe);
        equal(resolvedUpper,new Rect(0,112,1080,1147),"visible status bar must clip upper viewport");
        equal(new PaneGeometry(resolvedUpper).contentBounds(),new Rect(0,326,1080,933),"upper content must move down 56 screen pixels");
        equal(lower,new Rect(0,1170,1080,2340),"resolution must not mutate task bounds");
        equal(safe,new Rect(0,112,1080,2205),"resolution must not mutate display client bounds");

        // Existing client roots already exclude display bars: intersection is idempotent.
        equal(resolve(new Rect(0,0,709,768),new Rect(0,73,709,754),new Rect(0,73,709,1448)),
                new Rect(0,73,709,754),"already inset upper root must not lose another status bar");
        equal(resolve(new Rect(0,768,709,1536),new Rect(0,768,709,1448),new Rect(0,73,709,1448)),
                new Rect(0,768,709,1448),"already inset lower root must not lose another navigation bar");
        equal(resolve(lower,null,safe),new Rect(0,1170,1080,2205),"missing root still clips task to display client");
        equal(resolve(lower,new Rect(),safe),new Rect(0,1170,1080,2205),"empty root retains task fallback then display clip");
        equal(resolve(lower,new Rect(10,20,0,0),safe),new Rect(0,1170,1080,2205),"malformed root retains task fallback then display clip");
        equal(resolve(lower,new Rect(2000,0,2200,100),safe),new Rect(0,1170,1080,2205),"disjoint root retains existing task fallback");
        equal(resolve(lower,new Rect(lower),null),lower,"unavailable display metadata preserves existing fallback");
        check(resolve(lower,new Rect(lower),new Rect()).isEmpty(),"known empty display client must reject viewport");
        check(resolve(lower,new Rect(lower),new Rect(1080,112,0,2205)).isEmpty(),"malformed display client must reject viewport");
        check(resolve(lower,new Rect(lower),new Rect(0,0,1080,100)).isEmpty(),"disjoint display client must reject viewport");
        check(resolve(lower,new Rect(lower),new Rect(1080,1170,1200,2340)).isEmpty(),"edge-only display contact is not a usable viewport");

        Rect landscape=resolve(new Rect(0,0,2340,1080),new Rect(0,0,2340,1080),new Rect(80,0,2250,1080));
        equal(landscape,new Rect(80,0,2250,1080),"rotated display can inset both left and right edges");
        equal(new PaneGeometry(landscape).contentBounds(),new Rect(205,0,2125,1080),"landscape crop must center in inset viewport");
        equal(resolve(new Rect(0,0,2340,1080),new Rect(90,10,2240,1070),new Rect(80,0,2250,1080)),
                new Rect(90,10,2240,1070),"already inset rotated root must remain unchanged");
        boolean rejected=false;try{resolve(new Rect(),null,safe);}catch(IllegalArgumentException expected){rejected=true;}
        check(rejected,"empty outer task must retain existing rejection");
        rejected=false;try{resolve(null,null,safe);}catch(IllegalArgumentException expected){rejected=true;}
        check(rejected,"null outer task must retain existing rejection");
    }
    private static Bitmap canonical(BufferedImage source,Rect viewport){
        Rect crop=new PaneGeometry(viewport).contentBounds();
        Bitmap nativeContent=new Bitmap(source.getSubimage(crop.left,crop.top,crop.width(),crop.height()));
        Bitmap scaled=Bitmap.createScaledBitmap(nativeContent,960,540,true);
        int[] pixels=new int[960*540];scaled.getPixels(pixels,0,960,0,0,960,540);
        BufferedImage padded=new BufferedImage(1170,540,BufferedImage.TYPE_INT_RGB);
        padded.setRGB(105,0,960,540,pixels,0,960);return new Bitmap(padded);
    }
    private static float portal(Bitmap frame)throws Exception{
        BufferedImage marker=ImageIO.read(new File("app/assets/templates/challenge_footer.png"));
        return TownStartMarker.score(frame,marker,.12f,.86f,.47f,.99f);
    }
    private static void noQuiz(Bitmap frame,String name){
        QuizSnapshot.Recognition owner=new QuizSnapshot.Recognition();Rect bounds=new Rect(0,0,1170,540),controls=new Rect();
        QuizSnapshot snapshot=owner.capture(frame,bounds,controls,SystemClock.uptimeMillis(),owner.captureToken(7,bounds,controls));
        check(!snapshot.observation.present,name+" must remain outside quiz recognition");
    }
    private static void recordedCanonical()throws Exception{
        BufferedImage original=ImageIO.read(new File("integration/multi-screen-crop-tests/fixtures/diagnostic-5053-slot-2.png"));
        check(original.getWidth()==1170&&original.getHeight()==540,"recorded canonical dimensions");
        Rect task=new Rect(0,1170,1080,2340);
        Rect current=new PaneGeometry(PaneGeometry.applicationBounds(task,new Rect(task))).contentBounds();
        Rect fixed=new PaneGeometry(resolve(task,new Rect(task),new Rect(0,112,1080,2205))).contentBounds();
        // Only already captured pixels are available. Keep the unavailable top black.
        // Reproject the genuine footer to the position assigned by the corrected crop.
        double shift=(current.top-fixed.top)*540.0/current.height();
        BufferedImage shifted=new BufferedImage(1170,540,BufferedImage.TYPE_INT_RGB);
        Graphics2D graphics=shifted.createGraphics();
        graphics.setRenderingHint(RenderingHints.KEY_INTERPOLATION,RenderingHints.VALUE_INTERPOLATION_BILINEAR);
        graphics.drawImage(original,AffineTransform.getTranslateInstance(0,shift),null);graphics.dispose();
        Bitmap bad=new Bitmap(original),recovered=new Bitmap(shifted);
        float badScore=portal(bad),fixedScore=portal(recovered);
        System.out.printf("5053 genuine canonical challenge_footer=%.6f; recovered genuine footer=%.6f; canonical shift=%.6f%n",badScore,fixedScore,shift);
        check(badScore<.89f,"genuine recorded crop must reproduce retained portal marker miss");
        check(fixedScore>=.89f,"correctly placed genuine footer pixels must recover retained portal marker");
        noQuiz(bad,"recorded canonical");noQuiz(recovered,"reprojected recorded footer");
    }
    private static void suppliedScreenshot()throws Exception{
        BufferedImage screenshot=ImageIO.read(new File("integration/multi-screen-crop-tests/fixtures/split-screen-5053.jpg"));
        check(screenshot.getWidth()==709&&screenshot.getHeight()==1536,"5053 screenshot dimensions");
        // Native y coordinates are scaled by 1536/2340 and rounded, not optimized
        // for markers. The exact 1080x2340 metadata is tested separately above.
        Rect safe=new Rect(0,74,709,1447),upper=new Rect(0,0,709,753),lower=new Rect(0,768,709,1536);
        Bitmap upperBad=canonical(screenshot,upper),lowerBad=canonical(screenshot,lower);
        Bitmap upperFixed=canonical(screenshot,resolve(upper,new Rect(upper),safe));
        Bitmap lowerFixed=canonical(screenshot,resolve(lower,new Rect(lower),safe));
        float badUpper=portal(upperBad),fixedUpper=portal(upperFixed),badLower=portal(lowerBad),fixedLower=portal(lowerFixed);
        System.out.printf("5053 screenshot challenge_footer upper %.6f -> %.6f; lower %.6f -> %.6f%n",badUpper,fixedUpper,badLower,fixedLower);
        check(badUpper<.89f&&badLower<.89f,"uploaded screenshot must reproduce both current viewport misses");
        check(fixedUpper>=.89f&&fixedLower>=.89f,"display client clipping must restore both supplied portal footers");
        noQuiz(upperFixed,"5053 fixed upper");noQuiz(lowerFixed,"5053 fixed lower");
    }
    public static void main(String[] args)throws Exception{
        boundsCases();recordedCanonical();suppliedScreenshot();
        System.out.println("PASS DisplayViewportRegression: "+assertions+" assertions");
    }
}

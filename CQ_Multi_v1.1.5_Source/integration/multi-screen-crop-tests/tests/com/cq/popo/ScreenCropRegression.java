package com.cq.popo;

import android.graphics.Bitmap;
import android.graphics.Rect;
import android.os.Handler;
import android.os.SystemClock;
import com.cq.duel.core.DuelEngine;
import java.awt.image.BufferedImage;
import java.io.File;
import javax.imageio.ImageIO;

/** Removing client/root-bound resolution must break recognition of this real split screenshot. */
public final class ScreenCropRegression {
    private static int assertions;
    private static void check(boolean value,String reason){if(!value)throw new AssertionError(reason);assertions++;}
    private static final class Frame {
        final PaneGeometry geometry;
        final Bitmap canonical,nativeContent;
        Frame(BufferedImage screenshot,Rect application){
            geometry=new PaneGeometry(application);Rect c=geometry.contentBounds();
            nativeContent=new Bitmap(screenshot.getSubimage(c.left,c.top,c.width(),c.height()));
            Bitmap scaled=Bitmap.createScaledBitmap(nativeContent,960,540,true);
            int[] pixels=new int[960*540];scaled.getPixels(pixels,0,960,0,0,960,540);
            BufferedImage padded=new BufferedImage(1170,540,BufferedImage.TYPE_INT_RGB);
            padded.setRGB(105,0,960,540,pixels,0,960);canonical=new Bitmap(padded);
        }
    }
    private static DuelSnapshot duel(PopoService service,Frame frame){
        DuelSnapshot snapshot=DuelSnapshot.capture(service,frame.canonical,frame.nativeContent,
                service.gate.token(),SystemClock.uptimeMillis(),new Rect());
        check(snapshot!=null,"production duel capture must produce evidence");return snapshot;
    }
    private static void noQuiz(Frame frame,String name){
        QuizSnapshot.Recognition owner=new QuizSnapshot.Recognition();Rect bounds=new Rect(0,0,1170,540),controls=new Rect();
        QuizCaptureSession.Token token=owner.captureToken(7,bounds,controls);
        QuizSnapshot snapshot=owner.capture(frame.canonical,bounds,controls,SystemClock.uptimeMillis(),token);
        check(!snapshot.observation.present,name+" must not falsely bypass farm recognition as a quiz");
    }
    private static void portalsAndTownRightEnd(boolean legacy)throws Exception{
        BufferedImage screenshot=ImageIO.read(new File("integration/multi-screen-crop-tests/fixtures/split-screen-5024.jpg"));
        BufferedImage portal=ImageIO.read(new File("app/assets/templates/challenge_footer.png"));
        BufferedImage town=ImageIO.read(new File("app/assets/templates/town_start.png"));
        BufferedImage trophy=ImageIO.read(new File("app/assets/templates/town_right_trophy.png"));
        check(screenshot.getWidth()==709&&screenshot.getHeight()==1536,"5024 fixture dimensions");
        // Explicit test inputs inferred from pixels; no device metadata was supplied.
        Rect upperOuter=new Rect(0,0,709,768),upperRoot=new Rect(0,73,709,754);
        Rect lowerOuter=new Rect(0,768,709,1536),lowerRoot=new Rect(0,768,709,1448);
        Frame outerUpper=new Frame(screenshot,upperOuter),outerLower=new Frame(screenshot,lowerOuter);
        Rect displayClient=new Rect(0,73,709,1448);
        Frame upper=new Frame(screenshot,legacy?upperOuter:PaneGeometry.applicationBounds(upperOuter,upperRoot,displayClient));
        Frame lower=new Frame(screenshot,legacy?lowerOuter:PaneGeometry.applicationBounds(lowerOuter,lowerRoot,displayClient));
        float outerPortal=TownStartMarker.score(outerUpper.canonical,portal,.12f,.86f,.47f,.99f);
        float fixedPortal=TownStartMarker.score(upper.canonical,portal,.12f,.86f,.47f,.99f);
        float outerTown=TownStartMarker.score(outerLower.canonical,town),fixedTown=TownStartMarker.score(lower.canonical,town);
        float outerTrophy=TownStartMarker.score(outerLower.canonical,trophy,.45f,.42f,.95f,.64f);
        float fixedTrophy=TownStartMarker.score(lower.canonical,trophy,.45f,.42f,.95f,.64f);
        System.out.println("5024 upper outer="+outerUpper.geometry.contentBounds()+" challenge_footer="+outerPortal+
                "; resolved="+upper.geometry.contentBounds()+" challenge_footer="+fixedPortal);
        System.out.println("5024 lower outer="+outerLower.geometry.contentBounds()+" town_start="+outerTown+" right_trophy="+outerTrophy+
                "; resolved="+lower.geometry.contentBounds()+" town_start="+fixedTown+" right_trophy="+fixedTrophy);
        check(outerPortal<.89f,"5024 outer bounds must reproduce the portal marker miss");
        check(outerTown<.89f,"5024 outer bounds must reproduce the town marker miss");
        check(outerTrophy<.92f,"5024 outer bounds must reproduce the town right-end trophy miss");
        check(fixedPortal>=.89f,"5024 client bounds must restore the portal marker above .89");
        check(fixedTown>=.89f,"5024 client bounds must restore the town marker above .89");
        check(fixedTrophy>=.92f,"5024 client bounds must restore the right-end trophy above .92");
        check(TownStartMarker.score(upper.canonical,town)<.89f,"upper portals must not match the town marker");
        check(TownStartMarker.score(lower.canonical,portal,.12f,.86f,.47f,.99f)<.89f,"lower town must not match the portal marker");
        noQuiz(outerUpper,"5024 upper outer");noQuiz(outerLower,"5024 lower outer");
        noQuiz(upper,"5024 upper resolved");noQuiz(lower,"5024 lower resolved");
    }
    public static void main(String[] args)throws Exception{
        boolean legacy=false,portalsOnly=false;
        for(String arg:args){if(arg.equals("--legacy-outer"))legacy=true;else if(arg.equals("--portals-only"))portalsOnly=true;}
        Handler.reset();
        if(portalsOnly){portalsAndTownRightEnd(legacy);System.out.println("PASS ScreenCropRegression: "+assertions+" assertions");return;}
        BufferedImage screenshot=ImageIO.read(new File("integration/multi-screen-crop-tests/fixtures/split-screen-4989.jpg"));
        BufferedImage marker=ImageIO.read(new File("app/assets/templates/town_start.png"));
        check(screenshot.getWidth()==709&&screenshot.getHeight()==1536,"fixture dimensions");
        Rect upperOuter=new Rect(0,0,709,768),upperRoot=new Rect(0,73,709,754);
        Rect lowerOuter=new Rect(0,768,709,1536),lowerRoot=new Rect(0,768,709,1448);
        Frame wrongUpper=new Frame(screenshot,upperOuter),wrongLower=new Frame(screenshot,lowerOuter);
        Rect displayClient=new Rect(0,73,709,1448);
        Rect upper=legacy?upperOuter:PaneGeometry.applicationBounds(upperOuter,upperRoot,displayClient);
        Rect lower=legacy?lowerOuter:PaneGeometry.applicationBounds(lowerOuter,lowerRoot,displayClient);
        Frame fixedUpper=new Frame(screenshot,upper),fixedLower=new Frame(screenshot,lower);
        PopoService service=new PopoService();PopoDuelBridge bridge=new PopoDuelBridge(service,new ControlledExecutor());
        service.attached=true;service.enabled=true;
        try{
            float wrongTown=TownStartMarker.score(wrongLower.canonical,marker),fixedTown=TownStartMarker.score(fixedLower.canonical,marker);
            DuelSnapshot wrongMode=duel(service,wrongUpper),fixedMode=duel(service,fixedUpper);
            System.out.println("lower outer="+wrongLower.geometry.contentBounds()+" town_start="+wrongTown+
                    "; resolved="+fixedLower.geometry.contentBounds()+" town_start="+fixedTown);
            System.out.println("upper outer="+wrongUpper.geometry.contentBounds()+" duel="+wrongMode.observation.screen+
                    "; resolved="+fixedUpper.geometry.contentBounds()+" duel="+fixedMode.observation.screen);
            check(wrongTown<.89f,"outer bounds must reproduce the town marker miss");
            check(wrongMode.observation.screen==DuelEngine.Screen.UNKNOWN,"outer bounds must reproduce the mode screen miss");
            check(fixedTown>=.89f,"root/client bounds must restore town_start recognition above .89");
            check(fixedMode.observation.screen==DuelEngine.Screen.MODE_SELECT,"root/client bounds must restore actual mode recognition");
            noQuiz(wrongLower,"lower outer");noQuiz(fixedLower,"lower resolved");noQuiz(fixedUpper,"upper resolved");
        }finally{bridge.close();}
        portalsAndTownRightEnd(legacy);
        System.out.println("PASS ScreenCropRegression: "+assertions+" assertions");
    }
}

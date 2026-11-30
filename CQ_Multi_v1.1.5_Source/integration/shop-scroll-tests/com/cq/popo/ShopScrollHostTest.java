package com.cq.popo;

import android.graphics.Bitmap;
import android.os.SystemClock;
import com.cq.popo.core.*;
import java.awt.image.BufferedImage;
import java.io.File;
import javax.imageio.ImageIO;

/** Released production compatibility with v1.1.1; Android transport is doubled. */
public final class ShopScrollHostTest {
    static int assertions;
    static void check(boolean ok,String message){assertions++;if(!ok)throw new AssertionError(message);}
    static Object pending(PopoService p)throws Exception{return MultiFarmHostTest.pending.get(p);}
    static Action action(Object p)throws Exception{return MultiFarmHostTest.action(p);}
    static Controller core(PopoService p)throws Exception{return (Controller)MultiFarmHostTest.field(PopoService.class,"controller").get(p);}
    static Bitmap merchant()throws Exception{return new Bitmap(ImageIO.read(new File(MultiFarmHostTest.root,"integration/duel-protection-tests/fixtures/merchant-v105.png")));}
    static Action frame(PopoService p,Bitmap image)throws Exception{
        SystemClock.now=Math.max(SystemClock.now,p.dueAt());
        PopoService.FrameRequest r=p.frameRequest();Observation o=p.inspect(r,image,image,SystemClock.now);
        check(o.screen==Observation.Screen.SHOP,"actual fixture remains SHOP through production inspect");
        p.frameReady(r,o);Object queued=pending(p);check(queued!=null,"SHOP remains actionable");return action(queued);
    }
    static void deliver(PopoService p)throws Exception{
        Object queued=pending(p);int index=p.host.broker.queued.size();MultiFarmHostTest.run(queued);
        check(p.host.broker.deliver(index),"fresh actual PendingFarm completes its Android callback");
    }
    /** Legacy initial reset uses two original swipes, then begins forward scan. */
    static void reachFirstForward(PopoService p,Bitmap left,Bitmap unusedAdvanced)throws Exception{
        for(int i=0;i<3;i++){
            Action a=frame(p,left);
            check(a.kind==Action.Kind.SWIPE&&(i<2?a.x2>a.x:a.x2<a.x),"original reset reaches forward scan without away/return proof");
            deliver(p);
        }
    }
    /** Retained solely to compile archived v1.1.3 host-policy sources. */
    static Bitmap translatedRail(Bitmap ignored,int dx)throws Exception{
        BufferedImage im=ImageIO.read(new File(MultiFarmHostTest.root,"integration/duel-protection-tests/fixtures/merchant-v105.png"));
        int left=528,right=1040,top=114,bottom=335;int[] src=im.getRGB(left,top,right-left,bottom-top,null,0,right-left);
        for(int y=top;y<bottom;y++)for(int x=left;x<right;x++){
            int from=x-left+dx;if(from>=0&&from<right-left)im.setRGB(x,y,src[(y-top)*(right-left)+from]);
        }
        return new Bitmap(im);
    }
    public static void main(String[] args)throws Exception{
        MultiFarmHostTest.root=new File(args[0]);File dir=new File(MultiFarmHostTest.root,"app/assets/templates");
        for(String name:java.nio.file.Files.readAllLines(new File(dir,"catalog.txt").toPath())){name=name.trim();if(!name.isEmpty()&&!name.startsWith("#"))MultiFarmHostTest.templates.put(name,MultiFarmHostTest.rgb(new File(dir,name+".png")));}
        check(Controller.class.getProtectionDomain().getCodeSource().getLocation().toString().endsWith("/v105-core-original.jar"),"actual original APK Controller is executed");
        MultiFarmHostTest.actualShop();
        MultiFarmHostTest.availableProductsFromImagesBothPanes();
        MultiFarmHostTest.originalPurchaseFlow();
        MultiFarmHostTest.staleMerchantFrameCannotForgetSelectedProduct();
        MultiFarmHostTest.acceptedFarmStillObeysOwnershipAndPhysicalGuards();
        MultiFarmHostTest.fences();
        System.out.println("PASS ShopScrollHostTest "+assertions+" boundary checks + "+MultiFarmHostTest.assertions+" compatibility assertions; production PopoService + original APK Controller; finite exit and available ticket/key purchase in both panes");
    }
}

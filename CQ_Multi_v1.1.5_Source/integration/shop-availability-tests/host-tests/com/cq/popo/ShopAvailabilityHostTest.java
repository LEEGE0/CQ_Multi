package com.cq.popo;

import android.graphics.Bitmap;
import android.os.SystemClock;
import com.cq.popo.core.*;
import java.awt.image.BufferedImage;
import java.io.File;
import java.nio.file.*;
import java.util.*;
import javax.imageio.ImageIO;

/** Actual production inspect/frameReady/PendingFarm and unchanged APK controller. */
public final class ShopAvailabilityHostTest {
    static int checks;
    static void check(boolean ok,String message){checks++;if(!ok)throw new AssertionError(message);}
    static void actualSoldOutNeverQueuesProductTap()throws Exception{
        MultiFarmHostTest.reset();MultiService host=new MultiService();PopoService p=MultiFarmHostTest.pane(host,2);
        Bitmap merchant=ShopScrollHostTest.merchant();ShopScrollHostTest.reachFirstForward(p,merchant,ShopScrollHostTest.translatedRail(merchant,64));
        Controller controller=ShopScrollHostTest.core(p);controller.tickets=3;controller.keys=5;
        Bitmap soldOut=new Bitmap(ImageIO.read(new File(MultiFarmHostTest.root,"integration/shop-availability-tests/fixtures/20261113-soldout-slot-2.png")));
        for(int i=0;i<7;i++){
            SystemClock.now=Math.max(SystemClock.now,p.dueAt());PopoService.FrameRequest r=p.frameRequest();Observation o=p.inspect(r,soldOut,soldOut,SystemClock.now);
            check(o.screen==Observation.Screen.SHOP&&r.farmOffsetX==69&&o.products.isEmpty(),"actual production sold-out recognition excludes the original ticket with its own shifted coordinate system");
            p.frameReady(r,o);Object pending=MultiFarmHostTest.pending.get(p);
            if(pending!=null){Action a=MultiFarmHostTest.action(pending);check(!"ticket".equals(a.target)&&!"key".equals(a.target)&&!"price".equals(a.target),"confirmed forward scan cannot submit a SOLD OUT purchase target");int index=host.broker.queued.size();MultiFarmHostTest.run(pending);check(host.broker.deliver(index),"actual non-product pending action keeps delivery callbacks");}
            check(p.tickets()==3&&p.keys()==5,"sold-out classification cannot change existing 3/5 counters");
        }
    }
    static Bitmap bitmap(RgbImage image){BufferedImage out=new BufferedImage(image.width,image.height,BufferedImage.TYPE_INT_RGB);out.setRGB(0,0,image.width,image.height,image.pixels,0,image.width);return new Bitmap(out);}
    static void availableProductsKeepOriginalHostBuyFlow()throws Exception{
        ShopAvailabilityTest.root=MultiFarmHostTest.root.toPath();ShopAvailabilityTest.templates.putAll(MultiFarmHostTest.templates);
        for(String type:new String[]{"ticket","key"}){
            MultiFarmHostTest.reset();MultiService host=new MultiService();PopoService p=MultiFarmHostTest.pane(host,2);
            Bitmap merchant=ShopScrollHostTest.merchant();ShopScrollHostTest.reachFirstForward(p,merchant,ShopScrollHostTest.translatedRail(merchant,64));
            // Explicit synthetic available item using the original production
            // icon on an actual merchant photo. This is not a live BUY capture.
            RgbImage available=ShopAvailabilityTest.paste(ShopAvailabilityTest.read(MultiFarmHostTest.root.toPath().resolve("integration/shop-viewport-tests/fixtures/merchant-bilinear.png")),MultiFarmHostTest.templates.get(type+"_icon"),407,140);
            Bitmap image=bitmap(available);SystemClock.now=p.dueAt();PopoService.FrameRequest request=p.frameRequest();Observation shop=p.inspect(request,image,image,SystemClock.now);
            check(shop.screen==Observation.Screen.SHOP&&shop.products.size()==1&&type.equals(shop.products.get(0).type),"production inspect retains available "+type+" pixels after SOLD OUT filter");
            p.frameReady(request,shop);Object pending=MultiFarmHostTest.pending.get(p);check(pending!=null&&type.equals(MultiFarmHostTest.action(pending).target),"available "+type+" queues its original product tap");ShopScrollHostTest.deliver(p);
            Observation buy=new Observation(Observation.Screen.BUY).at("close",669,47).at("price",550,300).item(type);buy.width=768;buy.height=355;
            SystemClock.now=p.dueAt();MultiFarmHostTest.transact(p,buy,0,"TAP","price",false);check(p.tickets()==0&&p.keys()==0,"cancelled price preserves deferred purchase accounting");
            SystemClock.now=p.dueAt();MultiFarmHostTest.transact(p,buy,0,"TAP","price",true);SystemClock.now=p.dueAt();MultiFarmHostTest.transact(p,buy,0,"TAP","close",true);
            SystemClock.now=p.dueAt();request=p.frameRequest();shop=p.inspect(request,image,image,SystemClock.now);p.frameReady(request,shop);
            check(p.tickets()==(type.equals("ticket")?1:0)&&p.keys()==(type.equals("key")?1:0),"matching production merchant return commits exactly one available "+type);
        }
    }
    public static void main(String[] args)throws Exception{
        MultiFarmHostTest.root=new File(args[0]);Path dir=MultiFarmHostTest.root.toPath().resolve("app/assets/templates");
        for(String name:Files.readAllLines(dir.resolve("catalog.txt"))){name=name.trim();if(!name.isEmpty()&&!name.startsWith("#"))MultiFarmHostTest.templates.put(name,MultiFarmHostTest.rgb(dir.resolve(name+".png").toFile()));}
        check(Controller.class.getProtectionDomain().getCodeSource().getLocation().toString().endsWith("/v105-core-original.jar"),"host runs unchanged original APK core");
        actualSoldOutNeverQueuesProductTap();availableProductsKeepOriginalHostBuyFlow();System.out.println("PASS ShopAvailabilityHostTest "+checks+" assertions; actual SOLD OUT frame + synthetic available controls; production inspect/frameReady/PendingFarm + original core");
    }
}

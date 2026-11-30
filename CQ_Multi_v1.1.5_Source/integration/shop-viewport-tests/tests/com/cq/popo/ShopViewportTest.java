package com.cq.popo;

import com.cq.popo.core.*;
import java.awt.image.BufferedImage;
import java.io.File;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;
import javax.imageio.ImageIO;

/** Runs the unchanged APK business classes, never the compile-only Java stubs. */
public final class ShopViewportTest {
    static int assertions;
    static Path root, fixtures;
    static Map<String,RgbImage> templates=new HashMap<>();
    static void check(boolean ok,String message){assertions++;if(!ok)throw new AssertionError(message);}
    static void near(float actual,float wanted,String message){check(Math.abs(actual-wanted)<.01f,message+": "+actual+" != "+wanted);}
    static RgbImage read(Path file)throws Exception{BufferedImage im=ImageIO.read(file.toFile());int w=im.getWidth(),h=im.getHeight();return new RgbImage(w,h,im.getRGB(0,0,w,h,null,0,w));}
    static final class Decoded {final Observation observation;final float offsetX;Decoded(Observation o,float x){observation=o;offsetX=x;}}
    static Object adapter()throws Exception{
        try{return Class.forName("com.cq.popo.ShopViewportAdapter").getConstructor(Map.class).newInstance(templates);}
        catch(ClassNotFoundException missing){return null;} // RED: the unadapted v1.0.5 behavior.
    }
    static Decoded inspect(Object adapter,RgbImage image,Observation raw)throws Exception{
        if(adapter==null)return new Decoded(raw,0);
        Object r=adapter.getClass().getMethod("inspect",RgbImage.class,Observation.class).invoke(adapter,image,raw);
        return new Decoded((Observation)r.getClass().getField("observation").get(r),r.getClass().getField("offsetX").getFloat(r));
    }
    static void actualMerchant()throws Exception{
        for(String filter:new String[]{"bilinear","nearest"}){
            RgbImage image=read(fixtures.resolve("merchant-"+filter+".png"));
            Observation raw=new Recognizer(templates).inspect(image);
            check(raw.screen==Observation.Screen.RECOVERY,"real v1.0.5 merchant reproduces RECOVERY before adaptation");
            int[] original=image.pixels.clone();
            Decoded got=inspect(adapter(),image,raw);
            check(got.observation.screen==Observation.Screen.SHOP,"real merchant must become SHOP; got "+got.observation.screen);
            near(got.offsetX,69,"right margin offset in farm pixels");
            check(Arrays.equals(original,image.pixels),"probe cannot mutate shared raw frame");
            check(got.observation.products.isEmpty(),"unrelated real goods cannot manufacture ticket/key products");
            near(got.observation.p("close").x-got.offsetX,669,"SHOP close inverse translation");
            Controller c=new Controller();c.start();
            Action rail=c.next(100000,got.observation);
            check(rail.kind==Action.Kind.SWIPE,"actual controller begins unchanged shop rail reset");
            near(rail.x-got.offsetX,459.9275f,"rail start inverse translation");
            near(rail.x2-got.offsetX,600.15247f,"rail end inverse translation");
            check(c.tickets==0&&c.keys==0,"recognition and rail do not change purchase counters");
        }
    }
    static void actualArena()throws Exception{
        for(String filter:new String[]{"bilinear","nearest"}){
            RgbImage image=read(fixtures.resolve("arena-"+filter+".png"));
            Observation raw=new Recognizer(templates).inspect(image);
            Decoded got=inspect(adapter(),image,raw);
            check(got.observation==raw&&raw.screen==Observation.Screen.RECOVERY,"real arena cannot become SHOP");
            near(got.offsetX,0,"nonSHOP result keeps raw coordinates");
        }
    }
    static RgbImage withIcon(RgbImage image,String type,int centerX)throws Exception{
        // Synthetic: unchanged production template pasted into the first merchant card.
        RgbImage icon=templates.get(type+"_icon");int[] pixels=image.pixels.clone();
        int left=centerX-icon.width/2,top=140-icon.height/2;
        for(int y=0;y<icon.height;y++)System.arraycopy(icon.pixels,y*icon.width,pixels,(top+y)*image.width+left,icon.width);
        return new RgbImage(image.width,image.height,pixels);
    }
    static void syntheticFirstCard()throws Exception{
        for(String type:new String[]{"ticket","key"}){
            RgbImage image=withIcon(read(fixtures.resolve("merchant-bilinear.png")),type,407);
            Observation raw=new Recognizer(templates).inspect(image);
            Decoded got=inspect(adapter(),image,raw);
            check(got.observation.screen==Observation.Screen.SHOP,"synthetic "+type+" first card remains SHOP");
            Observation.Product found=null;
            for(Observation.Product p:got.observation.products)if(p.type.equals(type))found=p;
            check(found!=null,"unchanged product matcher finds synthetic "+type+" icon in leftmost card");
            float iconCenter=407-templates.get(type+"_icon").width/2+templates.get(type+"_icon").width/2f;
            near(found.x-got.offsetX,iconCenter,"synthetic "+type+" product maps back to first card");
            check(found.key().equals(type+":"+Math.round(found.x/18)),"controller product key remains in one probe coordinate system");
        }
    }
    static void screenScope()throws Exception{
        RgbImage merchant=read(fixtures.resolve("merchant-bilinear.png"));Object a=adapter();
        for(Observation.Screen screen:Observation.Screen.values()){
            if(screen==Observation.Screen.SHOP||screen==Observation.Screen.RECOVERY||screen==Observation.Screen.UNKNOWN)continue;
            Observation raw=new Observation(screen).at("sentinel",301,123);
            Decoded got=inspect(a,merchant,raw);
            check(got.observation==raw,"adapter cannot replace original "+screen+" observation");near(got.offsetX,0,screen+" coordinates unchanged");
        }
        for(Observation.Screen screen:new Observation.Screen[]{Observation.Screen.RECOVERY,Observation.Screen.UNKNOWN,Observation.Screen.SHOP}){
            Decoded got=inspect(a,merchant,new Observation(screen));
            check(got.observation.screen==Observation.Screen.SHOP,"eligible "+screen+" uses consistent translated SHOP coordinates");near(got.offsetX,69,"eligible SHOP offset");
        }
        int[] black=new int[768*355];Arrays.fill(black,0xff000000);
        Observation oldShop=new Observation(Observation.Screen.SHOP);oldShop.width=768;oldShop.height=355;
        Decoded held=inspect(a,new RgbImage(768,355,black),oldShop);
        check(held.observation.screen==Observation.Screen.UNKNOWN,"failed translated SHOP probe holds instead of mixing raw product coordinates");
        near(held.observation.width,768,"hold retains source width");near(held.observation.height,355,"hold retains source height");near(held.offsetX,0,"hold cannot dispatch translated input");
    }
    static Action selectSynthetic(Controller c,Observation shop,String type){
        c.start();
        check(c.next(100000,shop).kind==Action.Kind.SWIPE,"original controller first resets shop rail");
        check(c.next(101000,shop).kind==Action.Kind.SWIPE,"original controller confirms stable shop rail");
        Action selected=c.next(102000,shop);
        check(selected.kind==Action.Kind.TAP&&selected.target.equals(type),"original controller selects only synthetic "+type);
        return selected;
    }
    static void syntheticBuyPolicy()throws Exception{
        // No real BUY screenshot was supplied. These observations characterize
        // unchanged Controller gating/rollback; they do not claim live BUY OCR.
        for(String type:new String[]{"ticket","key"}){
            RgbImage image=withIcon(read(fixtures.resolve("merchant-bilinear.png")),type,407);
            Decoded shop=inspect(adapter(),image,new Recognizer(templates).inspect(image));
            Controller cancelledProduct=new Controller();
            Action product=selectSynthetic(cancelledProduct,shop.observation,type);
            cancelledProduct.onActionCancelled(product);
            Action again=cancelledProduct.next(103000,shop.observation);
            check(again.target.equals(type),"cancelled product tap retries without ignoring the product");
            check(cancelledProduct.tickets==0&&cancelledProduct.keys==0,"cancelled product tap cannot count a purchase");

            Controller wrong=new Controller();selectSynthetic(wrong,shop.observation,type);
            Observation wrongBuy=new Observation(Observation.Screen.BUY).item(type.equals("ticket")?"key":"ticket").at("close",554,70).at("price",514,265);
            Decoded wrongResult=inspect(adapter(),image,wrongBuy);
            check(wrongResult.observation==wrongBuy&&wrongResult.offsetX==0,"BUY observation stays centered and unmodified");
            check(wrong.next(103000,wrongResult.observation).target.equals("close"),"wrong BUY item closes without pressing price");
            wrong.next(104000,shop.observation);
            check(wrong.tickets==0&&wrong.keys==0,"wrong item rejection cannot change purchase counters");

            Controller paid=new Controller();selectSynthetic(paid,shop.observation,type);
            Observation buy=new Observation(Observation.Screen.BUY).item(type).at("close",554,70).at("price",514,265);
            Decoded buyResult=inspect(adapter(),image,buy);
            check(buyResult.observation==buy&&buyResult.offsetX==0,"matching BUY preserves original source coordinate system");
            Action price=paid.next(103000,buyResult.observation);
            check(price.target.equals("price"),"matching item uses original price action");near(price.x,514,"BUY price x receives no shop offset");
            paid.onActionCancelled(price);
            check(paid.next(104000,buy).target.equals("price"),"cancelled price input retains original retry behavior");
            check(paid.next(105000,buy).target.equals("close"),"completed price action retains original close sequence");
            check(paid.tickets==0&&paid.keys==0,"BUY alone does not increment counters");
            paid.next(106000,shop.observation);paid.next(107000,shop.observation);
            check(paid.tickets==(type.equals("ticket")?1:0)&&paid.keys==(type.equals("key")?1:0),"return to SHOP counts matching product exactly once");
        }
    }
    public static void main(String[] args)throws Exception{
        root=Paths.get(args[0]);fixtures=root.resolve("integration/shop-viewport-tests/fixtures");
        Path dir=root.resolve("app/assets/templates");
        for(String name:Files.readAllLines(dir.resolve("catalog.txt"))){name=name.trim();if(!name.isEmpty()&&!name.startsWith("#"))templates.put(name,read(dir.resolve(name+".png")));}
        String jar=Recognizer.class.getProtectionDomain().getCodeSource().getLocation().toString();
        check(jar.endsWith("/v105-core-original.jar"),"Recognizer executes original converted APK classes: "+jar);
        check(Controller.class.getProtectionDomain().getCodeSource().getLocation().toString().equals(jar),"Controller comes from the same original APK core");
        actualMerchant();actualArena();syntheticFirstCard();screenScope();syntheticBuyPolicy();
        System.out.println("PASS ShopViewportTest "+assertions+" assertions; original APK Recognizer + Controller");
    }
}

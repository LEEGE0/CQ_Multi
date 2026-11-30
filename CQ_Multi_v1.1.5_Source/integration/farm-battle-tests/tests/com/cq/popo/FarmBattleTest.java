package com.cq.popo;

import com.cq.popo.core.*;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.image.BufferedImage;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;
import javax.imageio.ImageIO;

/** Actual retained running battle plus explicitly synthetic popup/masking controls. */
public final class FarmBattleTest {
    static int checks;
    static Path root;
    static final Map<String,RgbImage> templates=new HashMap<>();
    static Object adapter;
    static void check(boolean ok,String why){checks++;if(!ok)throw new AssertionError(why);}
    static RgbImage read(Path path)throws Exception{BufferedImage im=ImageIO.read(path.toFile());return new RgbImage(im.getWidth(),im.getHeight(),im.getRGB(0,0,im.getWidth(),im.getHeight(),null,0,im.getWidth()));}
    static BufferedImage buffered(RgbImage im){BufferedImage out=new BufferedImage(im.width,im.height,BufferedImage.TYPE_INT_RGB);out.setRGB(0,0,im.width,im.height,im.pixels,0,im.width);return out;}
    static RgbImage resize(RgbImage im,int width,int height,boolean smooth){BufferedImage out=new BufferedImage(width,height,BufferedImage.TYPE_INT_RGB);Graphics2D g=out.createGraphics();g.setRenderingHint(RenderingHints.KEY_INTERPOLATION,smooth?RenderingHints.VALUE_INTERPOLATION_BILINEAR:RenderingHints.VALUE_INTERPOLATION_NEAREST_NEIGHBOR);g.drawImage(buffered(im),0,0,width,height,null);g.dispose();return new RgbImage(width,height,out.getRGB(0,0,width,height,null,0,width));}
    static Observation refine(RgbImage image,Observation raw)throws Exception{return adapter==null?raw:(Observation)adapter.getClass().getMethod("refine",RgbImage.class,Observation.class).invoke(adapter,image,raw);}
    static Observation known(Observation.Screen screen){Observation o=new Observation(screen);o.width=768;o.height=355;return o;}
    static void waitOnly(Observation o,String why){Controller c=new Controller();c.start();Action action=c.next(100000,o);check(o.screen==Observation.Screen.COMBAT&&action.kind==Action.Kind.NONE,why+" uses original COMBAT wait without input");check(!o.has("stopped"),why+" cannot invent a stopped-delegation signal");}
    static RgbImage dim(RgbImage image,float amount){int[] pixels=image.pixels.clone();for(int i=0;i<pixels.length;i++){int p=pixels[i];pixels[i]=0xff000000|Math.round((p>>16&255)*amount)<<16|Math.round((p>>8&255)*amount)<<8|Math.round((p&255)*amount);}return new RgbImage(image.width,image.height,pixels);}
    static RgbImage cover(RgbImage image,int left,int top,int right,int bottom){int[] pixels=image.pixels.clone();for(int y=top;y<bottom;y++)Arrays.fill(pixels,y*image.width+left,y*image.width+right,0xff000000);return new RgbImage(image.width,image.height,pixels);}
    static void realAndScope()throws Exception{
        for(boolean smooth:new boolean[]{true,false}){
            RgbImage canonical=read(root.resolve("integration/farm-battle-tests/fixtures/running-auto-battle.png")),image=resize(canonical,768,355,smooth);int[] untouched=image.pixels.clone();
            Observation raw=new Recognizer(templates).inspect(image);check(raw.screen==Observation.Screen.UNKNOWN,"exact retained running battle reproduces original UNKNOWN");
            ShopViewportAdapter shop=new ShopViewportAdapter(templates);Observation farm=shop.inspect(image,raw).observation;check(farm.screen==Observation.Screen.UNKNOWN,"shop adapter does not manufacture a battle result");
            waitOnly(refine(image,farm),"actual "+(smooth?"bilinear":"nearest")+" AUTO battle");check(Arrays.equals(untouched,image.pixels),"battle adapter cannot alter source pixels");
            Observation falseClose=known(Observation.Screen.RECOVERY).at("close",217.5f,102);waitOnly(refine(image,falseClose),"synthetic generic-close alias over actual battle");
            check(refine(image,known(Observation.Screen.UNKNOWN))!=falseClose,"no prior observation is reused");
            for(Observation.Screen screen:Observation.Screen.values()){
                if(screen==Observation.Screen.UNKNOWN||screen==Observation.Screen.RECOVERY)continue;
                Observation prior=known(screen).at("sentinel",31,47).flag("sentinel");if(screen==Observation.Screen.COMBAT)prior.flag("stopped");
                check(refine(image,prior)==prior&&prior.has("sentinel")&&prior.p("sentinel").y==47,"known "+screen+" remains the exact original observation");
                if(screen==Observation.Screen.COMBAT)check(prior.has("stopped"),"original stopped COMBAT remains stopped");
            }
            for(int[] box:new int[][]{{668,4,694,31},{74,295,115,350},{190,295,697,354}}){
                Observation unknown=known(Observation.Screen.UNKNOWN);check(refine(cover(image,box[0],box[1],box[2],box[3]),unknown)==unknown,"masked critical battle HUD cannot authorize COMBAT");
            }
            Observation dark=known(Observation.Screen.UNKNOWN);check(refine(dim(image,.55f),dark)==dark,"dimmed HUD lacks independent undimmed battle proof");
        }
        for(String file:new String[]{"actual-arena-menu.png"}){
            RgbImage image=resize(read(root.resolve("integration/farm-battle-tests/fixtures/"+file)),768,355,true);Observation raw=new Recognizer(templates).inspect(image);check(refine(image,raw)==raw,"actual arena menu cannot become farm COMBAT");
        }
        for(String scene:new String[]{"merchant","arena"})for(String mode:new String[]{"bilinear","nearest"}){
            RgbImage image=read(root.resolve("integration/shop-viewport-tests/fixtures/"+scene+"-"+mode+".png"));Observation raw=new Recognizer(templates).inspect(image);Observation after=new ShopViewportAdapter(templates).inspect(image,raw).observation;check(refine(image,after)==after,"actual "+scene+" "+mode+" retains existing classification");
        }
        int[] black=new int[768*355];Arrays.fill(black,0xff000000);for(int fill:new int[]{0xff000000,0xffffffff,0xff606060}){Arrays.fill(black,fill);Observation raw=known(Observation.Screen.UNKNOWN);check(refine(new RgbImage(768,355,black),raw)==raw,"blank/flat frame cannot become battle");}
    }
    static void genuinePopups()throws Exception{
        RgbImage battle=resize(read(root.resolve("integration/farm-battle-tests/fixtures/running-auto-battle.png")),768,355,true),close=templates.get("close");
        for(float darkness:new float[]{1,.8f,.55f})for(float scale:new float[]{.9f,1,1.1f})for(int[] position:new int[][]{{205,90},{545,65}}){
            RgbImage source=dim(battle,darkness),x=resize(close,Math.round(close.width*scale),Math.round(close.height*scale),false);int[] pixels=source.pixels.clone();
            for(int row=0;row<x.height;row++)System.arraycopy(x.pixels,row*x.width,pixels,(position[1]+row)*768+position[0],x.width);
            RgbImage popup=new RgbImage(768,355,pixels);Observation recovery=known(Observation.Screen.RECOVERY).at("close",position[0]+x.width/2f,position[1]+x.height/2f);
            check(refine(popup,recovery)==recovery,"real original gold X remains closable over dimmed/undimmed battle at moved/scaled popup position");
            Controller c=new Controller();c.start();Action action=c.next(100000,recovery);check(action.kind==Action.Kind.TAP&&action.target.equals("close"),"genuine popup keeps original close target");
            if(darkness==1&&scale==1){Observation raw=new Recognizer(templates).inspect(popup);check(raw.screen==Observation.Screen.RECOVERY&&refine(popup,raw)==raw,"original core actual X detection retains popup priority");}
        }
        // A literal stopped marker is a separate original COMBAT path.
        int[] pixels=new int[768*355];Arrays.fill(pixels,0xff101010);RgbImage stopped=templates.get("stopped");for(int y=0;y<stopped.height;y++)System.arraycopy(stopped.pixels,y*stopped.width,pixels,(160+y)*768+330,stopped.width);RgbImage image=new RgbImage(768,355,pixels);Observation raw=new Recognizer(templates).inspect(image);check(raw.screen==Observation.Screen.COMBAT&&raw.has("stopped")&&refine(image,raw)==raw,"original stopped template behavior remains intact");
    }
    public static void main(String[] args)throws Exception{
        root=Paths.get(args[0]);for(String name:Files.readAllLines(root.resolve("app/assets/templates/catalog.txt"))){name=name.trim();if(!name.isEmpty()&&!name.startsWith("#"))templates.put(name,read(root.resolve("app/assets/templates/"+name+".png")));}
        check(Recognizer.class.getProtectionDomain().getCodeSource().getLocation().toString().endsWith("/v105-core-original.jar"),"executes actual original APK recognizer");
        try{adapter=Class.forName("com.cq.popo.FarmBattleAdapter").getConstructor(Map.class).newInstance(templates);}catch(ClassNotFoundException missing){}
        realAndScope();genuinePopups();System.out.println("PASS FarmBattleTest "+checks+" checks; actual battle/menu inputs and original farm core; popup/mask mutations explicitly synthetic");
    }
}

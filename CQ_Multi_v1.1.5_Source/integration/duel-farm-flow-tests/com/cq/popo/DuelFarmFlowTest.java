package com.cq.popo;

import android.accessibilityservice.GestureDescription;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.os.Handler;
import android.os.SystemClock;
import com.cq.duel.TouchController;
import com.cq.duel.core.DuelEngine;
import com.cq.popo.core.Observation;
import java.io.File;
import java.lang.reflect.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import javax.imageio.ImageIO;

/** Original APK Controller and production bridge meet at the real wait/ownership contract.
 * SHOP/BUY inputs are explicit synthetic controller observations, not live OCR claims.
 * Android, physical input, and the bridge's host API use the existing deterministic models. */
public final class DuelFarmFlowTest {
    private static int checks;
    private static void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
    private static final class Original extends URLClassLoader {
        final Class<?> controllerType,observationType,screenType,productType;
        final Object controller;
        long elapsed=100000;
        Original(Path jar)throws Exception{
            super(new URL[]{jar.toUri().toURL()},DuelFarmFlowTest.class.getClassLoader());
            controllerType=loadClass("com.cq.popo.core.Controller");observationType=loadClass("com.cq.popo.core.Observation");screenType=loadClass("com.cq.popo.core.Observation$Screen");productType=loadClass("com.cq.popo.core.Observation$Product");
            controller=controllerType.getConstructor().newInstance();controllerType.getMethod("start").invoke(controller);
            check(controllerType.getClassLoader()==this&&controllerType.getProtectionDomain().getCodeSource().getLocation().toString().endsWith("v105-core-original.jar"),"farm behavior executes actual original APK Controller rather than the bridge host model");
        }
        @Override protected synchronized Class<?> loadClass(String name,boolean resolve)throws ClassNotFoundException{
            if(!name.startsWith("com.cq.popo.core."))return super.loadClass(name,resolve);
            Class<?> found=findLoadedClass(name);if(found==null)found=findClass(name);if(resolve)resolveClass(found);return found;
        }
        @SuppressWarnings({"unchecked","rawtypes"})
        Object observation(String screen,boolean product)throws Exception{
            Object value=Enum.valueOf((Class)screenType,screen),o=observationType.getConstructor(screenType).newInstance(value);
            observationType.getField("width").setFloat(o,768);observationType.getField("height").setFloat(o,355);
            observationType.getMethod("at",String.class,float.class,float.class).invoke(o,"close",669f,77f);
            observationType.getMethod("at",String.class,float.class,float.class).invoke(o,"price",514f,265f);
            observationType.getMethod("at",String.class,float.class,float.class).invoke(o,"townStart",650f,320f);
            observationType.getMethod("signature",long.class).invoke(o,123L);
            if(screen.equals("BUY"))observationType.getMethod("item",String.class).invoke(o,"ticket");
            if(product)((List)observationType.getField("products").get(o)).add(productType.getConstructor(String.class,float.class,float.class).newInstance("ticket",575f,138.5f));
            return o;
        }
        Object next(String screen,boolean product)throws Exception{return controllerType.getMethod("next",long.class,observationType).invoke(controller,elapsed+=1000,observation(screen,product));}
        String kind(Object action)throws Exception{return String.valueOf(action.getClass().getField("kind").get(action));}
        String target(Object action)throws Exception{return (String)action.getClass().getField("target").get(action);}
        boolean waiting()throws Exception{return (Boolean)controllerType.getMethod("waitingForTimer").invoke(controller);}
        int tickets()throws Exception{return controllerType.getField("tickets").getInt(controller);}
        void unavailable()throws Exception{controllerType.getMethod("onUnavailable").invoke(controller);}
        void expect(String screen,boolean product,String kind,String target)throws Exception{
            Object action=next(screen,product);check(kind(action).equals(kind)&&(target==null||target.equals(target(action))),"original "+screen+" action is "+kind+"/"+target+", got "+kind(action)+"/"+target(action));
        }
    }
    private static final class World implements AutoCloseable {
        final Original original;
        final PopoService service;
        final PopoDuelBridge bridge;
        final ControlledExecutor foreground=new ControlledExecutor();
        World(Original original)throws Exception{
            this.original=original;Handler.reset();service=new PopoService();bridge=new PopoDuelBridge(service,foreground);service.attached=true;service.enabled=true;
            Field f=PopoDuelBridge.class.getDeclaredField("touch");f.setAccessible(true);TouchController touch=(TouchController)f.get(bridge);
            Field entropy=TouchController.class.getDeclaredField("entropy");entropy.setAccessible(true);entropy.set(touch,(TouchController.Entropy)bound->0);
        }
        boolean frame(Observation.Screen screen)throws Exception{
            service.controller.waiting=original.waiting(); // Boundary transfer from actual Controller; not invented by this test.
            Observation host=new Observation(screen).at("townStart",650,320);
            Bitmap bitmap=new Bitmap(ImageIO.read(new File("duel-module/tests/fixtures/synthetic_black.png")));
            host.duel=DuelSnapshot.capture(service,bitmap,service.gate.token(),SystemClock.uptimeMillis());
            check(host.duel!=null&&host.duel.observation.screen==DuelEngine.Screen.UNKNOWN,"actual duel vision supplies fresh UNKNOWN for the explicitly synthetic farm context");
            boolean owned=bridge.onFrame(service.gate.token(),host,new Rect(0,0,1170,540));
            if(owned)original.unavailable(); // Production blocked() notifies its original Controller through the host API.
            return owned;
        }
        void until(long time){Handler.runUntil(time);}
        void complete(long time){until(time);service.complete();until(time);}
        void departure(int count){
            check(service.attempts==count,"town retry dispatches exactly "+count+" ordinary departure inputs");
            GestureDescription g=service.last;check(g.strokes.size()==1,"town departure is one ordinary gesture");
            float x=g.strokes.get(0).path.x,y=g.strokes.get(0).path.y;
            check(x>=985&&x<997&&y>=480&&y<493,"town departure stays on the current original townStart anchor");
        }
        public void close(){bridge.close();}
    }
    public static void main(String[] args)throws Exception{
        Path jar=Paths.get(args[0]);
        try(Original original=new Original(jar)){
            original.expect("SHOP",true,"SWIPE",null);original.expect("SHOP",true,"SWIPE",null);original.expect("SHOP",true,"TAP","ticket");
            original.expect("BUY",false,"TAP","price");original.expect("BUY",false,"TAP","close");
            original.expect("SHOP",false,"SWIPE",null);original.expect("SHOP",false,"SWIPE",null);original.expect("SHOP",false,"TAP","close");
            check(original.waiting()&&original.tickets()==1,"completed original purchase and full rail scan latch waitTimer with exactly one purchased ticket");
            try(World world=new World(original)){
                check(world.frame(Observation.Screen.TOWN)&&world.bridge.active(),"original waiting latch transfers current town frame to production duel departure");
                world.until(10200);world.departure(1);world.complete(10235);
                world.until(10300);check(!world.frame(Observation.Screen.SHOP),"unexpected fresh SHOP without an admitted duel must yield to original farm close");
                check(!world.bridge.active()&&original.waiting(),"yield releases duel ownership while preserving original merchant waitTimer");
                original.expect("SHOP",false,"TAP","close");
                check(original.waiting()&&original.tickets()==1,"original closes reopened merchant without restarting scan or double-counting purchase");
                world.until(10400);check(world.frame(Observation.Screen.TOWN)&&world.bridge.active(),"fresh town retries departure from the same original timer-wait cycle");
                world.until(10600);world.departure(2);
                check(original.waiting()&&original.tickets()==1,"retry keeps the original timer latch and ticket accounting intact");
            }
        }
        System.out.println("PASS DuelFarmFlowTest: "+checks+" checks; synthetic farm observations + actual original Controller + production duel bridge");
    }
}

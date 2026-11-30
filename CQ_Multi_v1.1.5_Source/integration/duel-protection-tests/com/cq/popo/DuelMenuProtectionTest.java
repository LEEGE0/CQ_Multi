package com.cq.popo;

import android.graphics.Bitmap;
import android.graphics.Rect;
import android.os.Handler;
import android.os.SystemClock;
import com.cq.duel.core.DuelEngine;
import com.cq.duel.core.Vision;
import com.cq.popo.core.Observation;
import java.io.File;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import javax.imageio.ImageIO;

/** Uses production capture, vision and bridge; only Android and the farm host are doubles. */
public final class DuelMenuProtectionTest {
    private static int assertions;
    private static void check(boolean condition,String message){if(!condition)throw new AssertionError(message);assertions++;}
    private static Method protection;
    private static Method passiveCapture;
    private static Vision.Result result(DuelEngine.Screen screen)throws Exception{
        Constructor<Vision.Result> c=Vision.Result.class.getDeclaredConstructor(DuelEngine.Screen.class,Integer.class,double.class);
        c.setAccessible(true);return c.newInstance(screen,null,.9);
    }
    private static boolean protects(DuelSnapshot snapshot,int session,long now)throws Exception{
        return (Boolean)protection.invoke(null,snapshot,session,now);
    }
    private static DuelSnapshot capture(PopoService service,Bitmap image,int session,long now,boolean protectIdle)throws Exception{
        return (DuelSnapshot)passiveCapture.invoke(null,service,image,image,session,now,new Rect(),protectIdle);
    }
    private static final class World implements AutoCloseable {
        final PopoService service;
        final PopoDuelBridge bridge;
        World(boolean enabled){
            Handler.reset();service=new PopoService();bridge=new PopoDuelBridge(service,new ControlledExecutor());
            service.attached=true;service.enabled=enabled;service.controller.waiting=false;
        }
        public void close(){bridge.close();}
    }
    private static void scopeAndFreshness()throws Exception{
        for(DuelEngine.Screen screen:DuelEngine.Screen.values()){
            boolean expected=screen==DuelEngine.Screen.ENTRY||screen==DuelEngine.Screen.OPPONENT||screen==DuelEngine.Screen.TEAM||screen==DuelEngine.Screen.MODE_SELECT;
            check(protects(new DuelSnapshot(7,1170,540,10000,result(screen)),7,10000)==expected,"passive protection scope "+screen);
        }
        DuelSnapshot good=new DuelSnapshot(7,1170,540,10000,result(DuelEngine.Screen.OPPONENT));
        check(protects(good,7,11799),"freshness retains a valid arena frame before the normal expiry");
        check(!protects(good,7,11800),"expired arena frame cannot freeze recovery");
        check(!protects(good,8,10000),"previous session cannot freeze recovery");
        check(!protects(good,7,9999),"future timestamp cannot freeze recovery");
        check(!protects(null,7,10000),"missing frame cannot freeze recovery");
        check(!protects(new DuelSnapshot(7,1170,540,10000,null),7,10000),"missing observation cannot freeze recovery");
        check(!protects(new DuelSnapshot(7,0,0,10000,result(DuelEngine.Screen.ENTRY)),7,10000),"invalid dimensions cannot freeze recovery");
        check(!protects(new DuelSnapshot(7,540,1170,10000,result(DuelEngine.Screen.ENTRY)),7,10000),"portrait snapshot cannot freeze recovery");
        check(!protects(new DuelSnapshot(7,1170,540,0,result(DuelEngine.Screen.ENTRY)),7,10000),"uninitialized time cannot freeze recovery");
    }
    private static void captureAndOwnership(File arenaFile,File merchantFile)throws Exception{
        Bitmap arena=new Bitmap(ImageIO.read(arenaFile));
        try(World off=new World(false)){
            int session=off.service.gate.token();long now=SystemClock.uptimeMillis();
            // The legacy path must bypass even a null bitmap before doing frame work.
            check(DuelSnapshot.capture(off.service,null,session,now)==null,"legacy OFF idle capture remains allocation-free bypass");
            check(capture(off.service,arena,session,now,false)==null,"explicit false retains OFF idle bypass");
            DuelSnapshot snapshot=capture(off.service,arena,session,now,true);
            check(snapshot!=null&&snapshot.observation.screen==DuelEngine.Screen.OPPONENT,"passive OFF capture recognizes actual opponent pixels");
            Observation host=new Observation(Observation.Screen.RECOVERY);host.duel=snapshot;
            check(!off.bridge.onFrame(session,host,new Rect(0,0,1170,540)),"OFF stays outside duel ownership even with positive arena evidence");
            check(!off.bridge.active(),"passive recognition never activates duel policy");
            check(protects(snapshot,session,now),"OFF arena evidence protects from farm recovery");
            Handler.runUntil(now+500);
            check(off.service.attempts==0,"OFF passive arena recognition sends no input");
            check(capture(off.service,arena,session+1,SystemClock.uptimeMillis(),true)==null,"passive capture retains request-session fencing");
            check(capture(off.service,arena,session,now-1800,true)==null,"passive capture retains freshness fencing");
            if(merchantFile!=null){
                Bitmap merchant=new Bitmap(ImageIO.read(merchantFile));
                DuelSnapshot shop=capture(off.service,merchant,session,SystemClock.uptimeMillis(),true);
                check(shop!=null&&shop.observation.screen==DuelEngine.Screen.UNKNOWN,"real merchant remains UNKNOWN to duel vision");
                check(!protects(shop,session,SystemClock.uptimeMillis()),"merchant cannot receive passive arena protection");
            }
        }
        try(World on=new World(true)){
            int session=on.service.gate.token();long now=SystemClock.uptimeMillis();
            DuelSnapshot snapshot=DuelSnapshot.capture(on.service,arena,session,now);
            Observation host=new Observation(Observation.Screen.RECOVERY);host.duel=snapshot;
            check(on.bridge.onFrame(session,host,new Rect(0,0,1170,540)),"enabled manual opponent adopts before farm recovery");
            check(on.bridge.active(),"enabled manual opponent retains original active ownership");
            Handler.runUntil(now+800);
            check(on.service.attempts==1,"enabled opponent schedules its original READY action");
        }
    }
    public static void main(String[] args)throws Exception{
        try{
            Class<?> helper=Class.forName("com.cq.popo.DuelMenuProtection");
            protection=helper.getMethod("protects",DuelSnapshot.class,int.class,long.class);
            passiveCapture=DuelSnapshot.class.getMethod("capture",PopoService.class,Bitmap.class,Bitmap.class,int.class,long.class,Rect.class,boolean.class);
        }catch(ReflectiveOperationException missing){throw new AssertionError("passive arena protection API is missing",missing);}
        scopeAndFreshness();
        File arena=args.length>0?new File(args[0]):new File("integration/duel-protection-tests/fixtures/arena-opponent-v105.png");
        File merchant=args.length>1?new File(args[1]):new File("integration/duel-protection-tests/fixtures/merchant-v105.png");
        captureAndOwnership(arena,merchant);
        System.out.println("PASS DuelMenuProtectionTest: "+assertions+" assertions");
    }
}

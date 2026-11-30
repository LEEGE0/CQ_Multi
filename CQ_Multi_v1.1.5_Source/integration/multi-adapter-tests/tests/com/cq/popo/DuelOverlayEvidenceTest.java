package com.cq.popo;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.os.Handler;
import android.os.SystemClock;
import com.cq.duel.TouchController;
import com.cq.duel.core.DuelEngine;
import com.cq.popo.core.Observation;
import java.awt.image.BufferedImage;
import java.io.File;
import java.lang.reflect.*;
import javax.imageio.ImageIO;

/** Real bridge/state/input/signature; only the Android boundary is doubled. */
public final class DuelOverlayEvidenceTest {
 static int assertions;
 static void check(boolean value,String label){assertions++;if(!value)throw new AssertionError(label);}
 static final Rect EMPTY=new Rect(),LARGE=new Rect(105,0,650,420),SMALL=new Rect(700,0,840,65);
 static final class World {
  final PopoService service;final PopoDuelBridge bridge;DuelSnapshot last;
  World()throws Exception{
   Handler.reset();service=new PopoService();bridge=new PopoDuelBridge(service,new ControlledExecutor());service.attached=true;service.enabled=true;
   Field field=PopoDuelBridge.class.getDeclaredField("touch");field.setAccessible(true);TouchController touch=(TouchController)field.get(bridge);
   Field entropy=TouchController.class.getDeclaredField("entropy");entropy.setAccessible(true);entropy.set(touch,(TouchController.Entropy)bound->0);
  }
  void panel(Rect rect){service.panel.visibility=rect.isEmpty()?8:0;service.panel.x=rect.left;service.panel.y=rect.top;service.panel.width=rect.width();service.panel.height=rect.height();}
  void frame(String fixture,Rect capturedPanel,Rect currentPanel,boolean town)throws Exception{
   Bitmap bitmap=Bitmap.createScaledBitmap(new Bitmap(ImageIO.read(new File("duel-module/tests/fixtures",fixture))),1170,540,true);
   DuelSnapshot recognized=bridge.capture(bitmap,service.gate.token(),SystemClock.uptimeMillis());check(recognized!=null,"real fixture capture available");
   int[] pixels=new int[1170*540];bitmap.getPixels(pixels,0,1170,0,0,1170,540);
   for(int y=Math.max(0,capturedPanel.top);y<Math.min(540,capturedPanel.bottom);y++)for(int x=Math.max(0,capturedPanel.left);x<Math.min(1170,capturedPanel.right);x++)pixels[y*1170+x]=0xff0066ff;
   Rect frozen=new Rect(capturedPanel);
   try{
    Constructor<DuelSnapshot> constructor=DuelSnapshot.class.getDeclaredConstructor(int.class,int.class,int.class,long.class,com.cq.duel.core.Vision.Result.class,int[].class,Rect.class);
    constructor.setAccessible(true);last=constructor.newInstance(service.gate.token(),1170,540,SystemClock.uptimeMillis(),recognized.observation,pixels,frozen);
   }catch(NoSuchMethodException old){last=new DuelSnapshot(service.gate.token(),1170,540,SystemClock.uptimeMillis(),recognized.observation,pixels);}
   // Model the UI moving after screenshot acquisition, before main-thread evidence delivery.
   panel(currentPanel);frozen.set(0,0,1,1);
   Observation observation=new Observation(town?Observation.Screen.TOWN:Observation.Screen.UNKNOWN);if(town){observation.flag("timer");observation.at("townStart",650,320);}observation.duel=last;
   bridge.onFrame(service.gate.token(),observation,new Rect(0,0,1170,540));
  }
  void team(Rect captured,Rect current)throws Exception{frame("loading_start_v216/team_actual.jpg",captured,current,false);}
  void acceptedStart(Rect captured,Rect current)throws Exception{
   frame("synthetic_black.png",EMPTY,EMPTY,true);team(captured,current);Handler.runUntil(10200);
   check(service.attempts==1&&service.last.strokes.size()==1,"START physically accepted from real TEAM fixture");
   Handler.runUntil(10235);service.complete();Handler.runUntil(10235);check(service.attempts==1,"START delivery alone does not arm combat");
  }
  void changedOutsidePanel(Rect captured,Rect current)throws Exception{
   Handler.runUntil(10300);frame("synthetic_black.png",captured,current,false);Handler.runUntil(10300);
   check(last.observation.screen==DuelEngine.Screen.UNKNOWN,"positive transition regression arms from UNKNOWN without LOADING/BATTLE recognition");
   check(service.attempts==2&&service.last.strokes.size()==2,"genuine game change outside excluded panels arms A/B");
  }
  void close(){bridge.close();}
 }
 static void expansionAfterAcceptedStart()throws Exception{
  World world=new World();world.acceptedStart(EMPTY,EMPTY);Handler.runUntil(10250);world.team(LARGE,LARGE);Handler.runUntil(10250);
  check(world.service.attempts==1,"accepted START plus only panel expansion over unchanged TEAM must not arm A/B");
  world.changedOutsidePanel(LARGE,LARGE);world.close();
 }
 static void snapshotSourceSurvivesMovementBeforeDelivery()throws Exception{
  World world=new World();world.acceptedStart(LARGE,SMALL);Handler.runUntil(10250);world.team(SMALL,SMALL);Handler.runUntil(10250);
  check(world.service.attempts==1,"source overlay belongs to source screenshot, not later current panel");
  world.changedOutsidePanel(SMALL,SMALL);world.close();
 }
 static void latestSnapshotSurvivesMovementBeforeDelivery()throws Exception{
  World world=new World();world.acceptedStart(EMPTY,EMPTY);Handler.runUntil(10250);world.team(LARGE,SMALL);Handler.runUntil(10250);
  check(world.service.attempts==1,"latest screenshot overlay remains excluded when live panel has already moved");
  world.changedOutsidePanel(LARGE,SMALL);world.close();
 }
 static void captureApiFreezesControls()throws Exception{
  World world=new World();Bitmap bitmap=Bitmap.createScaledBitmap(new Bitmap(ImageIO.read(new File("duel-module/tests/fixtures/loading_start_v216/team_actual.jpg"))),1170,540,true);
  Rect controls=new Rect(LARGE);
  Method capture=DuelSnapshot.class.getMethod("capture",PopoService.class,Bitmap.class,Bitmap.class,int.class,long.class,Rect.class);
  DuelSnapshot snapshot=(DuelSnapshot)capture.invoke(null,world.service,bitmap,bitmap,world.service.gate.token(),SystemClock.uptimeMillis(),controls);
  check(snapshot!=null,"host capture overload remains available");controls.set(0,0,1,1);
  Method overlay=DuelSnapshot.class.getMethod("overlayBounds");Rect first=(Rect)overlay.invoke(snapshot);
  check(first.equals(LARGE),"snapshot owns a frozen copy of capture-time canonical controls");first.set(0,0,1,1);
  check(((Rect)overlay.invoke(snapshot)).equals(LARGE),"snapshot overlay accessor cannot mutate stored evidence");world.close();
 }
 public static void main(String[] args)throws Exception{expansionAfterAcceptedStart();snapshotSourceSurvivesMovementBeforeDelivery();latestSnapshotSurvivesMovementBeforeDelivery();captureApiFreezesControls();System.out.println("PASS DuelOverlayEvidenceTest: "+assertions+" assertions");}
}

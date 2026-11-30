package com.cq.popo;
import android.graphics.Bitmap;
import com.cq.popo.core.*;
import java.io.File;
import java.nio.file.Files;
import javax.imageio.ImageIO;

/** Actual supplied stage pixels through production pane host; transport doubled. */
public final class LatestEastStageHostReplay {
 public static void main(String[] args)throws Exception {
  MultiFarmHostTest.root=new File(args[0]);File assets=new File(args[0],"app/assets/templates");
  for(String n:Files.readAllLines(new File(assets,"catalog.txt").toPath())){n=n.trim();if(!n.isEmpty()&&!n.startsWith("#"))MultiFarmHostTest.templates.put(n,MultiFarmHostTest.rgb(new File(assets,n+".png")));}
  File extra=new File(args[0],"app/assets/challenge-stages");
  for(File f:extra.listFiles())if(f.getName().endsWith(".png"))MultiFarmHostTest.templates.put(f.getName().replace(".png",""),MultiFarmHostTest.rgb(f));
  MultiFarmHostTest.check(Controller.class.getProtectionDomain().getCodeSource().getLocation().toString().endsWith("/v105-core-original.jar"),"original APK core runtime");
  Bitmap image=new Bitmap(ImageIO.read(new File(args[1])));
  for(int id=4;id<=6;id++)for(int slot=1;slot<=2;slot++){
   MultiFarmHostTest.reset();MultiService host=new MultiService();PopoService p=MultiFarmHostTest.pane(host,slot);p.setTargetStage(id);
   PopoService.FrameRequest request=p.frameRequest();Observation o=p.inspect(request,image,image,android.os.SystemClock.now);
   System.out.println("pane="+slot+" stage_id="+id+" raw="+request.rawFarmScreen+" refined="+o.screen);
   MultiFarmHostTest.check(o.screen==Observation.Screen.STAGE,"actual valid eastern stage must not be RECOVERY pane"+slot+" id"+id);
   MultiFarmHostTest.check(o.has("stage1")&&!o.has("stage2")&&!o.has("stage3")&&o.has("boostOn"),"actual selected first row and boost preserved");
   p.frameReady(request,o);Object pending=MultiFarmHostTest.pending.get(p);MultiFarmHostTest.check(pending!=null,"known stage actionable");
   Action a=MultiFarmHostTest.action(pending);String expected=id==4?"prepare":"stage"+(id-3);
   MultiFarmHostTest.check(a.kind==Action.Kind.TAP&&a.target.equals(expected),"actual stage chooses "+expected+" without close");
   int index=host.broker.queued.size();MultiFarmHostTest.run(pending);MultiFarmHostTest.check(host.broker.deliver(index),"fresh stage callback");
   MultiFarmHostTest.check(p.running()&&p.tickets()==0&&p.keys()==0&&p.cycles()==0,"stage selection changes no unrelated counters");
   System.out.println("PASS pane="+slot+" stage_id="+id+" target="+a.target+" xy="+a.x+","+a.y);
  }
  System.out.println("PASS latest actual eastern stage through production inspect/frameReady/PendingFarm in both panes, all3 saved choices; simulated transport is not physical-device verification.");
 }
}

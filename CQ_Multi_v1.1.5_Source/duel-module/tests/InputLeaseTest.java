import com.cq.duel.core.*;
public class InputLeaseTest {
 static int n;static void check(boolean b,String s){if(!b)throw new AssertionError(s);n++;}
 public static void main(String[] args){
  InputLease l=new InputLease();check(!l.acceptFrame(1000,4000),"delayed screenshot is rejected before decision");check(!l.fresh(4000),"processing does not refresh old capture");
  check(l.acceptFrame(4000,4100),"recent screenshot accepted");Object quiz=new Object();long token=l.activate(quiz);check(l.permits(token,4000,4200),"current module capability works");
  l.invalidate();check(!l.permits(token,4000,4250),"capture failure immediately revokes hook capability");
  l.acceptFrame(4300,4400);long second=l.activate(quiz);check(second!=token,"same module activation receives new generation");check(!l.permits(token,4300,4450),"old activation never reauthorized by same object");check(l.permits(second,4300,4450),"new activation remains usable");
  l.endModule();l.acceptFrame(4500,4550);long third=l.activate(quiz);check(!l.permits(second,4500,4600),"branch exit revokes previous context");
  l.acceptFrame(6300,6350);check(!l.permits(third,4500,6400),"fresh new frames cannot revive old frame context");check(l.permits(third,6300,6400),"same activation with fresh context can proceed");
  check(!l.acceptFrame(7000,6900),"future timestamp is rejected");check(!l.fresh(6900),"future timestamp does not authorize gestures");
  Coordinates.Point p=Coordinates.clampOverlay(2340,1080,500,150,3000,1500);check(p.x==1840&&p.y==930,"whole overlay stays inside right and bottom bounds");
  p=Coordinates.clampOverlay(1080,2340,500,150,-50,-80);check(p.x==0&&p.y==0,"overlay top/left clamped");
  p=Coordinates.clampOverlay(1080,2340,500,150,1840,930);check(p.x==580&&p.y==930,"rotation reclamps previously valid x");
  System.out.println("PASS InputLeaseTest: "+n+" assertions");
 }
}

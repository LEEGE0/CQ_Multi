import com.cq.duel.core.*;
public class AsyncFrameGateTest {
 static int n;static void check(boolean b,String name){if(!b)throw new AssertionError(name);n++;}
 public static void main(String[]args){
  AsyncFrameGate frames=new AsyncFrameGate();CombatInputGate battle=new CombatInputGate();battle.begin();battle.observeForeground(CombatInputGate.Foreground.GAME);battle.updateGeometry(2340,1080);
  int beforeDeparture=frames.token();battle.observeForeground(CombatInputGate.Foreground.OTHER);frames.invalidate();battle.endCombat();
  battle.observeForeground(CombatInputGate.Foreground.GAME);
  if(frames.current(beforeDeparture))battle.arm(DuelEngine.Screen.LOADING);
  check(!battle.combatAllowed(),"pre-departure loading frame cannot arm after game returns");
  int newFrame=frames.token();if(frames.current(newFrame))battle.arm(DuelEngine.Screen.LOADING);
  check(battle.combatAllowed(),"post-return fresh loading frame can arm normally");
  int beforeRotation=frames.token();frames.invalidate();check(!frames.current(beforeRotation),"old orientation frame is rejected");
  int beforeInterrupt=frames.token();frames.invalidate();check(!frames.current(beforeInterrupt),"pre-interrupt frame is rejected");
  int oldProbe=frames.token();frames.close();boolean newerServiceRunning=true;int retries=0;
  if(newerServiceRunning&&frames.isOpen()&&!frames.current(oldProbe))retries++;
  check(retries==0,"destroyed service cannot retry on a terminated executor when newer service runs");
  check(!frames.current(frames.token()),"closed instance rejects every callback");
  AsyncFrameGate newer=new AsyncFrameGate();check(newer.isOpen()&&newer.current(newer.token()),"new service owns independent live callback scope");
  System.out.println("PASS AsyncFrameGateTest: "+n+" assertions");
 }
}

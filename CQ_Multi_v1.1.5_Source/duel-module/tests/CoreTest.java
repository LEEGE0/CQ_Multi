import com.cq.duel.core.*;
public class CoreTest {
 static int n=0;
 static void eq(Object want,Object got,String name){if(!want.equals(got))throw new AssertionError(name+": want "+want+" got "+got);n++;}
 static DuelEngine.Action act(DuelEngine e,DuelEngine.Screen s,Integer tickets,long t){return e.update(s,tickets,true,t).action;}
 public static void main(String[] args){
  eq(DuelEngine.Action.ENTER,act(new DuelEngine(),DuelEngine.Screen.ENTRY,1,10000),"one ticket admits");
  eq(DuelEngine.Action.NO_TICKETS,act(new DuelEngine(),DuelEngine.Screen.ENTRY,0,10000),"zero uses separate hook");
  eq(DuelEngine.Action.NONE,act(new DuelEngine(),DuelEngine.Screen.ENTRY,null,10000),"unreadable never treated as zero");
  DuelEngine e=new DuelEngine();act(e,DuelEngine.Screen.ENTRY,1,10000);
  eq(DuelEngine.Action.NONE,act(e,DuelEngine.Screen.ENTRY,0,14000),"spent ticket during slow admission never invokes zero hook");
  eq(DuelEngine.Action.READY,act(e,DuelEngine.Screen.OPPONENT,0,15000),"last spent ticket still allows preparation");
  eq(DuelEngine.Action.START,act(e,DuelEngine.Screen.TEAM,0,12000),"last spent ticket still allows battle");
  eq(DuelEngine.Action.COMBAT,act(e,DuelEngine.Screen.LOADING,0,12500),"loading starts combat touches");
  eq(DuelEngine.Action.COMBAT,act(e,DuelEngine.Screen.BATTLE,0,13000),"battle continues combat touches");
  eq(DuelEngine.Action.QUIZ,act(e,DuelEngine.Screen.QUIZ,0,13500),"quiz replaces all combat input");
  eq(DuelEngine.Action.NONE,act(e,DuelEngine.Screen.UNKNOWN,null,14000),"unknown screen withholds input");
  eq(DuelEngine.Action.NONE,e.update(DuelEngine.Screen.BATTLE,10,false,15000).action,"wrong foreground withholds gestures");
  eq(DuelEngine.Action.NONE,act(e,DuelEngine.Screen.WIN,0,16000),"win animation withholds input");
  eq(DuelEngine.Action.NEXT,act(e,DuelEngine.Screen.RESULT,0,17000),"result next returns to entry gate");
  eq(DuelEngine.Action.NO_TICKETS,act(e,DuelEngine.Screen.ENTRY,0,19000),"next admission gates zero again");
  e=new DuelEngine();act(e,DuelEngine.Screen.ENTRY,10,10000);
  eq(DuelEngine.Action.NONE,act(e,DuelEngine.Screen.ENTRY,10,10500),"slow entry does not duplicate tap");
  eq(DuelEngine.Action.ENTER,act(e,DuelEngine.Screen.ENTRY,10,13000),"failed unchanged screen retries later");
  for(int i=0;i<200;i++)eq(DuelEngine.Action.ENTER,act(e,DuelEngine.Screen.ENTRY,10,16000+i*3000),"no retry exhaustion");
  Coordinates.Point a=Coordinates.referencePoint(2340,1080,1930,855), b=Coordinates.referencePoint(1920,1080,1915,1020);
  eq(1930,Math.round(a.x),"full video A x");eq(855,Math.round(a.y),"full video A y");eq(1705,Math.round(b.x),"16:9 crop B x");
  Coordinates.Point photoA=Coordinates.referencePoint(1536,709,1930,855),photoB=Coordinates.referencePoint(1536,709,1915,1020);
  eq(true,photoA.x>=1178&&photoA.x<=1388&&photoA.y>=534&&photoA.y<=575,"4803 goddess gauge contains A");
  eq(true,photoB.x>=1220&&photoB.x<=1335&&photoB.y>=590&&photoB.y<=708,"4803 last block contains B");
  TicketConsensus c=new TicketConsensus();eq(-1,c.observe(1),"first reading pending");eq(1,c.observe(1),"second reading confirms");eq(-1,c.observe(0),"changed count needs confirmation");eq(0,c.observe(0),"zero confirmed");eq(-1,c.observe(null),"missing read invalidates stale result");
  System.out.println("PASS CoreTest: "+n+" assertions");
 }
}

import com.cq.duel.core.*;
/** Actual engine decisions through rendering gaps, victory animation and exits. */
public class CombatContinuityTest {
 static int n;
 static void same(DuelEngine.Action want,DuelEngine.Decision got,String name){if(got.action!=want)throw new AssertionError(name+": want "+want+" got "+got.action);n++;}
 static DuelEngine.Decision step(DuelEngine e,DuelEngine.Screen s,Integer count,long time){return e.update(s,count,true,time);}
 public static void main(String[]args){
  DuelEngine e=new DuelEngine();
  same(DuelEngine.Action.NONE,step(e,DuelEngine.Screen.UNKNOWN,null,1000),"startup unknown cannot start touches");
  same(DuelEngine.Action.NONE,step(e,DuelEngine.Screen.WIN,null,1500),"startup win cannot start touches");
  same(DuelEngine.Action.COMBAT,step(e,DuelEngine.Screen.LOADING,null,2000),"loading arms touch intent");
  for(int i=0;i<80;i++)same(DuelEngine.Action.COMBAT,step(e,DuelEngine.Screen.UNKNOWN,null,2500+i*500),"rendering gap keeps active touches");
  same(DuelEngine.Action.COMBAT,step(e,DuelEngine.Screen.BATTLE,null,45000),"battle keeps same touch intent");
  same(DuelEngine.Action.COMBAT,step(e,DuelEngine.Screen.WIN,null,45500),"win animation continues until actual result");
  same(DuelEngine.Action.COMBAT,step(e,DuelEngine.Screen.UNKNOWN,null,46000),"result transition gap keeps intent");
  same(DuelEngine.Action.NONE,e.update(DuelEngine.Screen.UNKNOWN,null,false,46500),"foreground guard still suspends physical input");
  same(DuelEngine.Action.COMBAT,step(e,DuelEngine.Screen.UNKNOWN,null,47000),"fresh permitted frame can resume retained intent");
  same(DuelEngine.Action.NEXT,step(e,DuelEngine.Screen.RESULT,null,47500),"actual result changes to next-match action");
  same(DuelEngine.Action.NONE,step(e,DuelEngine.Screen.UNKNOWN,null,48000),"result has cleared combat intent");
  for(DuelEngine.Screen exit:new DuelEngine.Screen[]{DuelEngine.Screen.MAIN,DuelEngine.Screen.MODE_SELECT,DuelEngine.Screen.ENTRY,DuelEngine.Screen.OPPONENT,DuelEngine.Screen.TEAM,DuelEngine.Screen.QUIZ}){
   e=new DuelEngine();step(e,DuelEngine.Screen.BATTLE,null,50000);step(e,exit,null,50500);
   same(DuelEngine.Action.NONE,step(e,DuelEngine.Screen.UNKNOWN,null,51000),"recognized exit clears intent: "+exit);
  }
  e=new DuelEngine();step(e,DuelEngine.Screen.TEAM,null,52000);step(e,DuelEngine.Screen.BATTLE,null,52500);
  same(DuelEngine.Action.NONE,step(e,DuelEngine.Screen.TEAM,null,53000),"menu cooldown returns NONE");
  same(DuelEngine.Action.NONE,step(e,DuelEngine.Screen.UNKNOWN,null,53500),"cooldown exit still clears active intent");
  e=new DuelEngine();step(e,DuelEngine.Screen.LOADING,null,54000);e.reset();
  same(DuelEngine.Action.NONE,step(e,DuelEngine.Screen.UNKNOWN,null,54500),"explicit reset removes intent");
  InputLease lease=new InputLease();lease.acceptFrame(55000,55100);step(e,DuelEngine.Screen.BATTLE,null,55100);
  lease.invalidate();same(DuelEngine.Action.NONE,e.update(DuelEngine.Screen.UNKNOWN,null,lease.fresh(55200),55200),"capture invalidation suspends input");
  lease.acceptFrame(55300,55400);same(DuelEngine.Action.COMBAT,e.update(DuelEngine.Screen.UNKNOWN,null,lease.fresh(55400),55400),"fresh recapture automatically resumes ongoing battle");
  System.out.println("PASS CombatContinuityTest: "+n+" assertions");
 }
}

package com.cq.popo;
import android.os.Handler;import android.os.SystemClock;import com.cq.duel.Config;import com.cq.duel.TouchController;import com.cq.duel.core.TapTarget;
/** Catches marking a queued START accepted or aging its watchdog before physical dispatch. */
public final class TouchQueueAcceptanceTest {
 static int assertions;static void check(boolean ok,String message){if(!ok)throw new AssertionError(message);assertions++;}
 public static void main(String[] args){
  Handler.reset();final PopoService pane=new PopoService();Handler h=new Handler();final int[] accepted={0},completed={0};final boolean[] scene={true};
  TouchController t=new TouchController(pane,h,()->true,()->false,null,bound->0);t.configure(new Config(),1170,540);
  t.menu(new TapTarget(879,478,901,496),()->accepted[0]++,()->completed[0]++,()->scene[0]);Handler.runUntil(10200);
  check(accepted[0]==0,"queueing START must not record actual acceptance");check(pane.attempts==0,"shared broker owns Android dispatch");
  Handler.runUntil(12200);check(accepted[0]==0,"queue wait cannot synthesize START acceptance");pane.inject();
  check(accepted[0]==1,"actual acceptance records START once even after long queue wait");
  Handler.runUntil(13699);pane.complete();Handler.runUntil(13699);check(completed[0]==1,"callback watchdog starts at actual acceptance");
  t.menu(new TapTarget(879,478,901,496),()->accepted[0]++,()->completed[0]++,()->scene[0]);Handler.runUntil(13899);scene[0]=false;pane.inject();Handler.runUntil(13899);
  check(pane.attempts==1&&accepted[0]==1&&completed[0]==1,"scene change while in shared queue invalidates START");
  scene[0]=true;t.menu(new TapTarget(879,478,901,496),()->accepted[0]++,()->completed[0]++,()->true);Handler.runUntil(14099);t.stop();pane.inject();
  check(pane.attempts==1&&accepted[0]==1,"STOP invalidates issued epoch and request id at shared dispatch");
  final PopoService longPane=new PopoService();TouchController repeated=new TouchController(longPane,new Handler(),()->true,()->true,null,bound->0);repeated.configure(new Config(),1170,540);repeated.combat(true);Handler.runUntil(14099);longPane.inject();
  Handler.runUntil(16499);check(longPane.submissions==1,"2400ms merged repeated delivery must not expire locally");
  longPane.complete();Handler.runUntil(16499);check(longPane.submissions==2,"finished long shared batch releases next pair");longPane.inject();
  Handler.runUntil(19098);check(longPane.submissions==2,"repeat watchdog remains pending through2599ms after actual acceptance");
  Handler.runUntil(19099);check(longPane.submissions==3,"lost repeat callback recovers at2600ms");repeated.stop();
  System.out.println("PASS TouchQueueAcceptanceTest: "+assertions+" assertions");
 }
}

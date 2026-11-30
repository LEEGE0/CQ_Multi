package com.cq.popo;
import android.accessibilityservice.*;
import android.graphics.*;
import android.os.*;
import com.cq.duel.TouchController;

/** Runs the production broker against the repository's deterministic Android boundary. */
public final class BrokerFairnessTest {
  static final TouchController.Guard YES=()->true;
  static void check(boolean ok,String message){if(!ok)throw new AssertionError(message);}
  static GestureDescription pair(){
    Path a=new Path();a.moveTo(200,300);Path b=new Path();b.moveTo(800,400);
    return new GestureDescription.Builder().addStroke(new GestureDescription.StrokeDescription(a,0,20))
      .addStroke(new GestureDescription.StrokeDescription(b,60,20)).build();
  }
  static GestureDescription town(){Path p=new Path();p.moveTo(200,300);p.lineTo(800,300);return new GestureDescription.Builder().addStroke(new GestureDescription.StrokeDescription(p,0,1200)).build();}
  static final class Callback extends AccessibilityService.GestureResultCallback {int done,cancel;public void onCompleted(GestureDescription g){done++;}public void onCancelled(GestureDescription g){cancel++;}}
  static final class Fixture {
    final Handler handler; final MultiService host; final MultiGestureBroker broker; final PopoService a,b;
    Fixture(){Handler.reset();handler=new Handler();host=new MultiService();broker=new MultiGestureBroker(host,handler);
      // Exact application rectangles in the actual v1.0.5 game-record report.
      a=new PopoService(new PaneGeometry(new Rect(0,112,1080,1147)));
      b=new PopoService(new PaneGeometry(new Rect(0,1170,1080,2205)));}
  }
  static void backlogFairness(){
    Fixture f=new Fixture();Callback a=new Callback(),b=new Callback();int[] accepted={0,0};
    for(int i=0;i<16;i++){
      check(f.broker.submit(f.a,pair(),a,f.handler,()->accepted[0]++,YES,true),"A queue accepts");
      check(f.broker.submit(f.b,pair(),b,f.handler,()->accepted[1]++,YES,true),"B queue accepts");
    }
    for(int i=0;i<16;i++){
      Handler.runUntil(SystemClock.uptimeMillis()+8);
      check(f.host.sent.size()==i+1,"one physical batch per completion");
      GestureDescription batch=f.host.sent.get(i);check(batch.getStrokeCount()==4,"every backlog batch includes both A/B sources");
      int upper=0,lower=0;
      for(int j=0;j<batch.getStrokeCount();j++){
        float y=batch.getStroke(j).getPath().points.get(0)[1];if(y<1000)upper++;else if(y>1300)lower++;
      }
      check(upper==2&&lower==2,"exact upper/lower pane mapping remains independent");
      f.host.complete(i);Handler.runUntil(SystemClock.uptimeMillis()+8);
      check(a.done==i+1&&b.done==i+1,"both lane completions advance equally");
    }
    check(accepted[0]==16&&accepted[1]==16&&a.cancel==0&&b.cancel==0,"no dropped or cancelled source");
    check(f.host.replacementCancellations==0&&f.host.held.isEmpty(),"no held pointer replaced");
    System.out.println("PASS production broker: 16 continuously backlogged pairs per pane, 16 shared batches, 32 independent accepted/completed sources");
  }
  static void stopPeerDuringTownContinuation(){
    Fixture f=new Fixture();Callback town=new Callback(),combat=new Callback();
    check(f.broker.submit(f.a,town(),town,f.handler,null,YES,false),"town accepted");
    check(f.broker.submit(f.b,pair(),combat,f.handler,null,YES,true),"combat accepted");
    Handler.runUntil(8);check(f.host.sent.size()==1&&f.host.sent.get(0).getStrokeCount()>1,"simultaneous town/A-B first chunk");
    f.broker.cancel(f.b);Handler.runUntil(8);check(combat.cancel==1&&town.cancel==0,"stopping peer cancels only peer source");
    long duration=0;
    for(int i=0;town.done==0&&i<32;i++){
      check(f.host.sent.size()==i+1,"town continues after peer stop");
      duration+=f.host.sent.get(i).getStroke(0).getDuration();
      f.host.complete(i);Handler.runUntil(8);
    }
    check(duration==1200&&town.done==1&&town.cancel==0&&combat.done==0,"full original town swipe survives peer stop");
    check(f.host.replacementCancellations==0&&f.host.held.isEmpty(),"continued contact lifts normally");
    System.out.println("PASS production broker: peer stop during merged town/A-B preserves the full 1200ms swipe and cancels only peer");
  }
  public static void main(String[]args){backlogFairness();stopPeerDuringTownContinuation();}
}

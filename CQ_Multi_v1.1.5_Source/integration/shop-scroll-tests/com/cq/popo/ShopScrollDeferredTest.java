package com.cq.popo;
import android.graphics.Bitmap;import android.os.SystemClock;import com.cq.popo.core.*;
/** Read-only capture delays must not discard delivered, still-coherent endpoint work. */
final class ShopScrollDeferredTest {
 static int checks;
 static void check(boolean ok,String message){checks++;if(!ok)throw new AssertionError(message);}
 static PopoService confirmDelivered(MultiService host,Bitmap a,Bitmap b)throws Exception{
  PopoService p=MultiFarmHostTest.pane(host,2);ShopScrollHostTest.reachFirstForward(p,a,b);
  ShopScrollHostTest.frame(p,b);ShopScrollHostTest.deliver(p); // moving forward
  ShopScrollHostTest.frame(p,b);ShopScrollHostTest.deliver(p); // candidate -> reverse
  ShopScrollHostTest.frame(p,a);ShopScrollHostTest.deliver(p); // reverse -> return
  ShopScrollHostTest.frame(p,b);ShopScrollHostTest.deliver(p); // returned -> outward confirm, delivered
  return p;
 }
 static void stale(PopoService p,Bitmap b)throws Exception{
  SystemClock.now=Math.max(SystemClock.now,p.dueAt());PopoService.FrameRequest r=p.frameRequest();Observation o=p.inspect(r,b,b,SystemClock.now);
  int physical=p.host.broker.queued.size(),tickets=p.tickets(),keys=p.keys();SystemClock.now+=2122;p.frameReady(r,o);
  check(ShopScrollHostTest.pending(p)==null,"2122ms capture queues no input");check(p.host.broker.queued.size()==physical,"stale evidence cannot deliver an input");
  check(p.tickets()==tickets&&p.keys()==keys,"stale evidence changes no purchase counters");
 }
 static boolean verified(MultiService h){for(String s:h.traces)if(s.contains("shop-scroll2 evidence=verified-endpoint")&&s.contains("forward=true"))return true;return false;}
 static void deliveredConfirmSurvivesReadOnlyCaptureDelay()throws Exception{
  MultiFarmHostTest.reset();MultiService h=new MultiService();Bitmap a=ShopScrollHostTest.merchant(),b=ShopScrollHostTest.translatedRail(a,64);PopoService p=confirmDelivered(h,a,b);
  stale(p,b);ShopScrollHostTest.frame(p,b);
  check(verified(h),"fresh same endpoint must validate delivered CONFIRM after the recorded 2122ms read-only capture delay");ShopScrollHostTest.deliver(p);
  boolean closed=false;for(int i=0;i<3&&!closed;i++){Action n=ShopScrollHostTest.frame(p,b);closed=n.target.equals("close");ShopScrollHostTest.deliver(p);}
  check(closed&&ShopScrollHostTest.core(p).waitingForTimer(),"coherent endpoint completes in finite original-core checks after capture delay");check(p.tickets()==0&&p.keys()==0,"capture recovery never manufactures a purchase");
 }
 static void repeatedDelaysExpireWithoutCompletion()throws Exception{
  MultiFarmHostTest.reset();MultiService h=new MultiService();Bitmap a=ShopScrollHostTest.merchant(),b=ShopScrollHostTest.translatedRail(a,64);PopoService p=confirmDelivered(h,a,b);
  stale(p,b);SystemClock.now+=16000;stale(p,b);ShopScrollHostTest.frame(p,b);check(!verified(h),"repeated stale captures cannot extend endpoint transaction indefinitely");ShopScrollHostTest.deliver(p);
  for(int i=0;i<4;i++){Action n=ShopScrollHostTest.frame(p,b);check(!n.target.equals("close")&&!ShopScrollHostTest.core(p).waitingForTimer(),"expired capture gap needs new active endpoint proof");ShopScrollHostTest.deliver(p);}
 }
 static void freshChangedReturnAfterDelayCannotVerify()throws Exception{
  MultiFarmHostTest.reset();MultiService h=new MultiService();Bitmap a=ShopScrollHostTest.merchant(),b=ShopScrollHostTest.translatedRail(a,64),past=ShopScrollHostTest.translatedRail(a,128);PopoService p=confirmDelivered(h,a,b);
  stale(p,b);Action n=ShopScrollHostTest.frame(p,past);check(!verified(h)&&!n.target.equals("close"),"fresh off-candidate frame after capture delay revokes endpoint completion");check(!ShopScrollHostTest.core(p).waitingForTimer(),"changed rail cannot latch timer waiting");
 }
 static void absentQuizFreshnessWaitKeepsDeliveredConfirm()throws Exception{
  MultiFarmHostTest.reset();MultiService h=new MultiService();Bitmap a=ShopScrollHostTest.merchant(),b=ShopScrollHostTest.translatedRail(a,64);PopoService p=confirmDelivered(h,a,b);
  SystemClock.now=Math.max(SystemClock.now,p.dueAt());PopoService.FrameRequest r=p.frameRequest();Observation o=p.inspect(r,b,b,SystemClock.now);int submitted=h.broker.queued.size();h.quizWaits=true;p.frameReady(r,o);
  check(ShopScrollHostTest.pending(p)==null&&h.broker.queued.size()==submitted,"absent quiz freshness wait creates no input");h.quizWaits=false;
  ShopScrollHostTest.frame(p,b);check(verified(h),"fresh endpoint after absent-quiz wait validates delivered CONFIRM");check(p.tickets()==0&&p.keys()==0,"absent-quiz wait changes no purchase counters");
 }
 static void trueOwnershipStillRevokesDeferredConfirm()throws Exception{
  for(boolean quiz:new boolean[]{true,false}){
   MultiFarmHostTest.reset();MultiService h=new MultiService();Bitmap a=ShopScrollHostTest.merchant(),b=ShopScrollHostTest.translatedRail(a,64);PopoService p=confirmDelivered(h,a,b);stale(p,b);
   h.quizOwns=quiz;h.duelOwns=!quiz;p.frameReady(MultiFarmHostTest.request(p,69),new Observation(Observation.Screen.SHOP));h.quizOwns=false;h.duelOwns=false;
   Action n=ShopScrollHostTest.frame(p,b);check(!verified(h)&&!n.target.equals("close"),"actual quiz or duel ownership revokes a deferred endpoint transaction");
  }
 }
 static void decisionAfterDeadlineCannotReuseJustCapturedFrame()throws Exception{
  MultiFarmHostTest.reset();MultiService h=new MultiService();Bitmap a=ShopScrollHostTest.merchant(),b=ShopScrollHostTest.translatedRail(a,64);PopoService p=confirmDelivered(h,a,b);stale(p,b);
  long deadline=SystemClock.now+15000;SystemClock.now=deadline-100;PopoService.FrameRequest r=p.frameRequest();Observation o=p.inspect(r,b,b,SystemClock.now);SystemClock.now=deadline+100;p.frameReady(r,o);
  check(!verified(h),"decision after fixed capture-gap deadline cannot reuse evidence captured just before it");check(!ShopScrollHostTest.core(p).waitingForTimer(),"expired decision cannot latch merchant timer");
 }
 static void run()throws Exception{decisionAfterDeadlineCannotReuseJustCapturedFrame();absentQuizFreshnessWaitKeepsDeliveredConfirm();trueOwnershipStillRevokesDeferredConfirm();deliveredConfirmSurvivesReadOnlyCaptureDelay();repeatedDelaysExpireWithoutCompletion();freshChangedReturnAfterDelayCannotVerify();System.out.println("PASS ShopScrollDeferredTest "+checks+" capture-delay checks");}
}

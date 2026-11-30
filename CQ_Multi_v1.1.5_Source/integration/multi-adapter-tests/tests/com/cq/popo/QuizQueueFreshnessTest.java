package com.cq.popo;
import android.graphics.Rect;import android.os.SystemClock;import com.cq.popo.core.Observation;import example.quiz.QuizIntegration;import kr.cq.common.quiz.QuizVision;import java.lang.reflect.Constructor;
/** Catches answering an old question while its request waits in another pane's shared queue. */
public final class QuizQueueFreshnessTest {
 static int checks;static void check(boolean v,String text){if(!v)throw new AssertionError(text);checks++;}
 static Observation frame(PopoService s,long at)throws Exception{SystemClock.set(at);QuizSnapshot.Recognition owner=s.quizRecognition();Constructor<QuizSnapshot> c=QuizSnapshot.class.getDeclaredConstructor(QuizSnapshot.Recognition.class,QuizVision.Observation.class,long.class,Rect.class,int.class,int.class,QuizCaptureSession.Token.class);c.setAccessible(true);Observation o=new Observation();o.quiz=c.newInstance(owner,new QuizVision.Observation(true,0,new double[0],new double[0],42,"unknown fixture"),at,s.bounds,s.bounds.width(),s.bounds.height(),owner.captureToken(7,s.bounds,null));return o;}
 static Observation absent(PopoService s,long at)throws Exception{Observation o=frame(s,at);QuizSnapshot.Recognition owner=s.quizRecognition();Constructor<QuizSnapshot> c=QuizSnapshot.class.getDeclaredConstructor(QuizSnapshot.Recognition.class,QuizVision.Observation.class,long.class,Rect.class,int.class,int.class,QuizCaptureSession.Token.class);c.setAccessible(true);o.quiz=c.newInstance(owner,new QuizVision.Observation(false,0,new double[0],new double[0],0,"absent fixture"),at,s.bounds,s.bounds.width(),s.bounds.height(),owner.captureToken(7,s.bounds,null));return o;}
 // Prior host policy treated every true onFrame result as quiz ownership.
 static boolean owns(PopoQuizBridge bridge,boolean blocked)throws Exception{try{return (Boolean)PopoQuizBridge.class.getMethod("ownsInput").invoke(bridge);}catch(NoSuchMethodException missing){return blocked;}}
 static void absentFreshnessDoesNotOwnInput()throws Exception{
  PopoService s=new PopoService();PopoQuizBridge q=new PopoQuizBridge(s,bound->bound==5?2:0);
  Observation noQuiz=absent(s,20000);s.handler.runUntil(21786);boolean blocked=q.onFrame(7,noQuiz,s.bounds);
  check(blocked,"1786ms ordinary frame still withholds new input under quiz freshness rules");
  check(!owns(q,blocked),"stale absent quiz frame cannot claim quiz ownership or interrupt shop proof");
  check(s.attempts==0&&s.pauses==0,"absent freshness gap cannot send a click or release duel input");
  q.reset();noQuiz=absent(s,23000);s.quizRecognition().resetRecognition();s.handler.runUntil(23001);blocked=q.onFrame(7,noQuiz,s.bounds);
  check(blocked&&!owns(q,blocked),"invalidated absent snapshot remains a read-only wait without quiz ownership");
  q.reset();Observation positive=frame(s,24000);blocked=q.onFrame(7,positive,s.bounds);
  check(blocked&&owns(q,blocked),"fresh positive quiz still takes exclusive ownership");
  noQuiz=absent(s,24001);s.handler.runUntil(25787);blocked=q.onFrame(7,noQuiz,s.bounds);
  check(blocked&&owns(q,blocked),"an established quiz keeps ownership through a stale absent capture");
  q.reset();check(!owns(q,false),"reset releases established quiz ownership");
 }
 public static void main(String[] args)throws Exception{
  absentFreshnessDoesNotOwnInput();
  SystemClock.set(10000);PopoService s=new PopoService();s.defer=true;PopoQuizBridge q=new PopoQuizBridge(s,bound->bound==5?2:0);int[] calls={0};boolean[] delivered={false};q.onFrame(7,frame(s,10000),s.bounds);q.tap(357,368,45,()->true,v->{calls[0]++;delivered[0]=v;});s.handler.runUntil(10200);
  check(s.attempts==0&&q.touchBusy(),"queued quiz answer waits for shared Android dispatcher");s.handler.runUntil(10601);s.inject();s.handler.runUntil(10601);check(s.attempts==0&&calls[0]==1&&!delivered[0],"601ms frame cannot answer after a shared queue wait");
  q.onFrame(7,frame(s,10700),s.bounds);q.tap(357,368,45,()->true,v->{calls[0]++;delivered[0]=v;});s.handler.runUntil(10900);q.reset();s.inject();s.handler.runUntil(10900);check(s.attempts==0&&calls[0]==2,"reset cancels already queued quiz input exactly once");
  q.onFrame(7,frame(s,11000),s.bounds);q.tap(357,368,45,()->true,v->{calls[0]++;delivered[0]=v;});s.handler.runUntil(11200);q.onFrame(7,frame(s,11300),s.bounds);s.inject();check(s.attempts==1&&calls[0]==2,"fresh same-question evidence permits actual queued answer");s.handler.runUntil(11345);s.complete(true);s.handler.runUntil(11345);check(calls[0]==3&&delivered[0],"actual quiz completion delivered once");
  System.out.println("PASS QuizQueueFreshnessTest: "+checks+" assertions");
 }
}

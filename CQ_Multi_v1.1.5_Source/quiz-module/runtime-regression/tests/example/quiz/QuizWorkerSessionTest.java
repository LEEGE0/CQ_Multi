package example.quiz;
import java.awt.image.BufferedImage;import java.io.File;import java.util.Arrays;import javax.imageio.ImageIO;import kr.cq.common.quiz.*;
public final class QuizWorkerSessionTest{
 static int checks;
 public static void main(String[]args)throws Exception{
  BufferedImage im=ImageIO.read(new File(args[0]));Frame frame=Frame.normalize(im.getRGB(0,0,im.getWidth(),im.getHeight(),null,0,im.getWidth()),im.getWidth(),im.getHeight());
  Frame hidden=frame.copy();for(int y=113;y<204;y++)Arrays.fill(hidden.pixels,y*768+101,y*768+660,0xffeeeeee);
  QuizGate gate=new QuizGate();QuizVision vision=new QuizVision();FishingQuizAdapter.reset(gate);
  // A pre-reset queued capture can begin after reset, but carries its captured tokens.
  inspect(vision,frame,1,1,1);
  check(inspect(vision,hidden,2,2,2).rank==0,"newsessioncannotusequeuedoldquartet");
  for(int n=0;n<15;n++)check(inspect(vision,hidden,2,2,2).rank==0,"freshsessionhasnoquartet");
  QuizVision.Observation o=inspect(vision,frame,2,2,2);for(int n=0;n<30&&o.rank==0;n++)o=inspect(vision,frame,2,2,2);
  check(o.rank==3,"sametokensresumefullsearch");
  check(inspect(vision,hidden,2,2,3).rank==0,"sourcegenerationinvalidatesreference");
  inspect(vision,frame,2,2,3);FishingQuizAdapter.suspend(gate);
  check(inspect(vision,hidden,2,2,3).rank==0,"explicitlifecycleclearsreferenceevensametokens");
  inspect(vision,frame,2,2,3);
  check(FishingQuizAdapter.inspect(vision,hidden,2000,2000).rank==0,"legacyAPIcannotreuseunprovenframework");
  // A conflict stays blocked through a blank strip, then automatic replay clears it.
  o=inspect(vision,frame,3,3,3);for(int n=0;n<30&&o.rank==0;n++)o=inspect(vision,frame,3,3,3);
  Frame reverse=frame.copy();for(int y=113;y<204;y++)for(int x=101;x<660;x++)reverse.pixels[y*768+x]=frame.pixels[y*768+760-x];
  inspect(vision,reverse,3,3,3);
  check(inspect(vision,hidden,3,3,3).rank==0,"orderconflict survivesblankstrip");
  QuizGate replayGate=new QuizGate();QuizVision.Observation unknown=new QuizVision.Observation(true,0,new double[0],new double[0],42,"unknown");
  FishingQuizAdapter.step(replayGate,unknown,1000,1000,true);
  QuizGate.Decision replay=FishingQuizAdapter.step(replayGate,unknown,10000,10000,true);
  check(replay.replay,"automaticreplay remainsat9seconds");replayGate.replaySent(true);
  o=inspect(vision,reverse,3,3,3);for(int n=0;n<30&&o.rank==0;n++)o=inspect(vision,reverse,3,3,3);
  check(o.rank==2,"automaticreplay permitsfullycomparedneworder");
  QuizVision queuedVision=new QuizVision();QuizGate queuedGate=new QuizGate();
  o=inspect(queuedVision,frame,10,10,10);for(int n=0;n<30&&o.rank==0;n++)o=inspect(queuedVision,frame,10,10,10);
  FishingQuizAdapter.step(queuedGate,o,20000,20000,true);
  QuizVision.Observation cachedHidden=inspect(queuedVision,hidden,10,10,10);
  QuizGate.Decision queuedAnswer=FishingQuizAdapter.step(queuedGate,cachedHidden,20100,20100,true);
  check(queuedAnswer.answerRank==3&&FishingQuizAdapter.current(queuedGate,queuedAnswer),"savedhiddenquestionpermitsconfirmedanswer");
  QuizVision.Observation changedOrder=inspect(queuedVision,reverse,10,10,10);
  check(changedOrder.questionConflict,"freshorderconflictisstructured");
  FishingQuizAdapter.step(queuedGate,changedOrder,20200,20200,true);
  check(!FishingQuizAdapter.current(queuedGate,queuedAnswer),"orderconflictcancelsqueuedoldanswer");
  for(int n=0;n<2;n++){
   QuizVision.Observation again=inspect(queuedVision,hidden,10,10,10);
   check(again.rank==0&&again.questionConflict,"identicalhiddenframecannotreviveoldanswer");
   check(FishingQuizAdapter.step(queuedGate,again,20300+n*100,20300+n*100,true).answerRank==0,"two80msseparatedhiddenframescannotreconfirmoldanswer");
  }
  System.out.println("QuizWorkerSessionTest: "+checks+" checks passed");
 }
 static QuizVision.Observation inspect(QuizVision v,Frame f,long epoch,long policy,long source){return FishingQuizAdapter.inspect(v,f,1000,1000,epoch,policy,source);}
 static void check(boolean ok,String label){checks++;if(!ok)throw new AssertionError(label);}
}

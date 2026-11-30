package kr.cq.common.quiz;
import java.awt.image.BufferedImage;import java.io.*;import java.util.*;import javax.imageio.ImageIO;import example.quiz.FishingQuizAdapter;
/** Recorded same-question motion through production vision, evidence and Gate. */
public final class QuizVideoRuntimeTest {
 static int checks;
 public static void main(String[]args)throws Exception{
  File directory=new File(args[0]);File csv=new File(directory,"sequence.csv");
  if(args.length>1)csv=new File(args[1]);
  QuizVision vision=new QuizVision();QuizGate gate=new QuizGate();int answers=0,qualified=0,hiddenRetained=0;long firstAnswerAt=-1;boolean resultSeen=false;
  BufferedReader reader=new BufferedReader(new FileReader(csv));String line=reader.readLine();
  while((line=reader.readLine())!=null){String[]r=line.split(",");
   String name=r[0];if(name.startsWith("sequence/"))name=name.substring(9);
   long at=1000+Long.parseLong(r[r.length==3?1:2]);String phase=r[r.length-1];
   BufferedImage im=ImageIO.read(new File(directory,name));Frame frame=new Frame(im.getRGB(0,0,768,432,null,0,768));
   long began=System.nanoTime();QuizVision.Observation observation=FishingQuizAdapter.inspect(vision,frame,at,at,1,1,1);
   long age=(System.nanoTime()-began)/1_000_000L;
   if(observation.scores.length==4&&observation.rank>0){
    int winner=4-observation.rank;double second=-1;for(int i=0;i<4;i++)if(i!=winner)second=Math.max(second,observation.scores[i]);
    if(observation.scores[winner]>=.58&&observation.scores[winner]-second>=.10){check(observation.rank==3,"qualified recorded answer must be3 at "+name);qualified++;}
   }
   if(phase.startsWith("result")){check(observation.result,"success frame recognized");resultSeen=true;}
   if(name.equals("019.png")&&observation.centers.length==4)hiddenRetained++;
   // Mirrors the authoritative host's600ms frame acceptance before adapter.step.
   if(age>600)FishingQuizAdapter.suspend(gate);
   QuizGate.Decision d=age<=600?FishingQuizAdapter.step(gate,observation,at,at+age,true):null;
   if(d!=null&&d.answerRank>0){check(d.answerRank==3,"recorded input must selectthirdbutton");answers++;if(firstAnswerAt<0)firstAnswerAt=at;gate.answerSent(true);}
   if(d!=null&&d.replay)gate.replaySent(true);
   System.out.println(name+" age_ms="+age+" rank="+observation.rank+" reason="+observation.reason);
  }
  check(qualified>0,"recorded video eventually meetsunchangedconfidence");
  check(firstAnswerAt>=0&&firstAnswerAt<10000,"firstanswerarrivesbefore9secondreplay");
  check(answers==1,"recorded sequence sendsone correctthird-placeanswer");
  check(hiddenRetained>0,"samequestion keepssavedquartetwhileupperstriphidden");
  check(resultSeen,"recorded success reachesresultlifecycle");
  System.out.println("QuizVideoRuntimeTest: "+checks+" checks passed");
 }
 static void check(boolean ok,String label){checks++;if(!ok)throw new AssertionError(label);}
}

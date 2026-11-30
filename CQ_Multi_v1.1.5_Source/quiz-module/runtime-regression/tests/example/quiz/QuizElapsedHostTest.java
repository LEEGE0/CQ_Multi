package example.quiz;
import java.awt.Graphics2D;import java.awt.RenderingHints;import java.awt.image.BufferedImage;import java.io.File;import javax.imageio.ImageIO;import kr.cq.common.quiz.*;
/** Actual elapsed capture normalization/presence/inspect age is checked by the600ms host rule. */
public final class QuizElapsedHostTest{
 public static void main(String[]args)throws Exception{
  BufferedImage source=ImageIO.read(new File(args[0]));int width=1280,height=(int)Math.round(source.getHeight()*1280.0/source.getWidth());
  BufferedImage capture=new BufferedImage(width,height,BufferedImage.TYPE_INT_RGB);Graphics2D g=capture.createGraphics();g.setRenderingHint(RenderingHints.KEY_INTERPOLATION,RenderingHints.VALUE_INTERPOLATION_BILINEAR);g.drawImage(source,0,0,width,height,null);g.dispose();
  int[] pixels=capture.getRGB(0,0,width,height,null,0,width);QuizVision vision=new QuizVision();QuizGate gate=new QuizGate();int stale=0,fresh=0;boolean answered=false;
  for(int n=0;n<150&&!answered;n++){
   long at=System.nanoTime()/1_000_000L;Frame frame=Frame.normalize(pixels,width,height);
   if(vision.containsQuiz(frame))FishingQuizAdapter.detected(gate,at);
   QuizVision.Observation o=FishingQuizAdapter.inspect(vision,frame,at,System.nanoTime()/1_000_000L,1,1,1);
   long now=System.nanoTime()/1_000_000L,age=now-at;
   if(age>600){stale++;FishingQuizAdapter.suspend(gate);continue;}
   fresh++;QuizGate.Decision d=FishingQuizAdapter.step(gate,o,at,now,true);
   if(d.answerRank>0){if(d.answerRank!=3)throw new AssertionError("elapsed host must answer rank3");gate.answerSent(true);answered=true;}
   if(d.replay)gate.replaySent(true);
  }
  if(!answered)throw new AssertionError("elapsed host never answered; fresh="+fresh+" stale="+stale);
  System.out.println("QuizElapsedHostTest: fresh="+fresh+" stale="+stale+" correctanswer=3");
 }
}

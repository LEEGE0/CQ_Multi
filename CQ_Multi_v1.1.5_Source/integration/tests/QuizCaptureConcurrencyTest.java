package com.cq.popo;

import java.awt.image.BufferedImage;
import java.io.File;
import java.lang.reflect.Field;
import java.util.concurrent.atomic.AtomicReference;
import javax.imageio.ImageIO;
import kr.cq.common.quiz.Frame;
import kr.cq.common.quiz.QuizVision;

/** Overlap an old service worker and a recreated service's fresh capture using real vision. */
public final class QuizCaptureConcurrencyTest {
    public static void main(String[] args)throws Exception {
        BufferedImage im=ImageIO.read(new File("quiz-module/lighting-regression/fixtures/4601.jpg"));
        final Frame portrait=Frame.normalize(im.getRGB(0,0,im.getWidth(),im.getHeight(),null,0,im.getWidth()),im.getWidth(),im.getHeight());
        Frame blank=Frame.normalize(new int[768*432],768,432);
        Field pending=QuizVision.class.getDeclaredField("pendingSearch");pending.setAccessible(true);
        int checks=0;
        for(int trial=0;trial<24;trial++){
            QuizVision vision=new QuizVision();final QuizCaptureSession scope=new QuizCaptureSession(vision);
            final QuizCaptureSession.Token old=scope.capture(1,new int[]{1});
            final AtomicReference<Throwable> failure=new AtomicReference<Throwable>();
            Thread previousService=new Thread(new Runnable(){public void run(){
                try{scope.inspect(old,portrait,250_000_000L,new int[]{1});}
                catch(Throwable t){failure.set(t);}
            }},"previous-service-worker");
            previousService.start();long timeout=System.nanoTime()+2_000_000_000L;
            while(previousService.isAlive()&&pending.get(vision)==null&&System.nanoTime()<timeout)Thread.yield();
            scope.reset();QuizCaptureSession.Token fresh=scope.capture(2,new int[]{1});
            QuizVision.Observation current=null;
            try{current=scope.inspect(fresh,blank,250_000_000L,new int[]{1});}
            catch(Throwable t){failure.compareAndSet(null,t);}
            previousService.join(5000);
            if(previousService.isAlive())throw new AssertionError("old worker did not finish");checks++;
            if(failure.get()!=null)throw new AssertionError("concurrent old/new service recognition corrupted state at trial "+trial,failure.get());checks++;
            if(current==null||current.present||current.rank!=0)throw new AssertionError("fresh blank capture inherited old question");checks++;
            if(scope.current(old,1))throw new AssertionError("old worker token regained validity");checks++;
        }
        System.out.println("QuizCaptureConcurrencyTest: "+checks+" checks passed (24 service-recreation overlaps)");
    }
}

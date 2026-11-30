package com.cq.popo;
import android.graphics.Bitmap;import android.graphics.Rect;import android.os.Handler;import android.os.SystemClock;import java.awt.image.BufferedImage;import java.lang.reflect.Method;
/** Catches sharing recognition generation/reset between panes with equal session ids. */
public final class RecognitionIsolationTest {
 static int assertions;static void check(boolean ok,String text){if(!ok)throw new AssertionError(text);assertions++;}
 static final class Recognition {
  final Object owner;final Class<?> api;
  Recognition()throws Exception{Class<?> kind;Object instance;try{kind=Class.forName("com.cq.popo.QuizSnapshot$Recognition");instance=kind.newInstance();}catch(ClassNotFoundException old){kind=QuizSnapshot.class;instance=null;}api=kind;owner=instance;}
  QuizSnapshot capture(int session)throws Exception{Rect r=new Rect(0,0,1170,540);Object token=api.getMethod("captureToken",int.class,Rect.class,Rect.class).invoke(owner,session,r,null);Bitmap b=new Bitmap(new BufferedImage(1170,540,BufferedImage.TYPE_INT_RGB));return (QuizSnapshot)api.getMethod("capture",Bitmap.class,Rect.class,Rect.class,long.class,QuizCaptureSession.Token.class).invoke(owner,b,r,null,SystemClock.uptimeMillis(),token);}
  void reset()throws Exception{api.getMethod("resetRecognition").invoke(owner);}
 }
 public static void main(String[] args)throws Exception{Handler.reset();Recognition a=new Recognition(),b=new Recognition();QuizSnapshot aa=a.capture(7),bb=b.capture(7);check(aa.current(7)&&bb.current(7),"fresh pane snapshots valid");a.reset();check(!aa.current(7),"reset revokes owning pane");check(bb.current(7),"resetting pane A must leave pane B recognition current");QuizSnapshot newer=a.capture(7);check(newer.current(7)&&bb.current(7),"new pane A epoch does not evict pane B");System.out.println("PASS RecognitionIsolationTest: "+assertions+" assertions");}
}

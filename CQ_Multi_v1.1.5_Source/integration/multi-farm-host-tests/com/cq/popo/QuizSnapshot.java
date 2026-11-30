package com.cq.popo;
import android.graphics.Bitmap;import android.graphics.Rect;
public final class QuizSnapshot {
 public final Result observation=new Result();public static final class Result {public boolean present;}
 public static final class Recognition {
  public void resetRecognition(){}public QuizCaptureSession.Token captureToken(int session,Rect bounds,Rect controls){return new QuizCaptureSession.Token();}
  public QuizSnapshot capture(Bitmap image,Rect bounds,Rect controls,long time,QuizCaptureSession.Token token){return new QuizSnapshot();}
 }
}

package com.cq.popo;
import android.graphics.Bitmap;import android.graphics.Rect;import com.cq.duel.core.Vision;
/** Snapshot transport boundary; screen evidence is produced by the real Vision. */
public final class DuelSnapshot {
 public final int session,width,height;public final long capturedAt;public final Vision.Result observation;
 public DuelSnapshot(int session,int width,int height,long time,Vision.Result observation){this.session=session;this.width=width;this.height=height;capturedAt=time;this.observation=observation;}
 public static DuelSnapshot capture(PopoService service,Bitmap full,Bitmap nativeContent,int session,long time,Rect controls,boolean protectIdle){return service.host.capture;}
}

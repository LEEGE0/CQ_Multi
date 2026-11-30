package com.cq.duel.hooks;
import android.graphics.Bitmap;
import com.cq.duel.core.TapTarget;
/** A bitmap is valid only during onFrame. Copy it for asynchronous module work. */
public final class FrameContext {
    public interface Touch {
        void tap(float displayX,float displayY);
        /** Provide the verified button interior to enable bounded random position. */
        default void tapWithin(float left,float top,float right,float bottom){tap(new TapTarget(left,top,right,bottom));}
        default void tap(TapTarget target){tap((target.left+target.right)/2,(target.top+target.bottom)/2);}
    }
    public final Bitmap screenshot;
    public final String gamePackage;
    public final long elapsedRealtime;
    public final Touch touch;
    public FrameContext(Bitmap screenshot,String gamePackage,long elapsedRealtime,Touch touch){this.screenshot=screenshot;this.gamePackage=gamePackage;this.elapsedRealtime=elapsedRealtime;this.touch=touch;}
}

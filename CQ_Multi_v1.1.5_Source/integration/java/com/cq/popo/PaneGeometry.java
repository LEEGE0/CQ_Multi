package com.cq.popo;

import android.graphics.Matrix;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;

/** Immutable per-window crop and inverse mapping for the legacy 1170x540 frame. */
public final class PaneGeometry {
    public static final int CANONICAL_WIDTH=1170, CANONICAL_HEIGHT=540;
    public static final int CONTENT_LEFT=105, CONTENT_RIGHT=1065;
    private final Rect window,content;
    private final float scaleX,scaleY;

    /** Intersect task and root bounds; edge-to-edge roots may still include display bars. */
    public static Rect applicationBounds(Rect windowBounds,Rect rootBounds){
        if(windowBounds==null||windowBounds.isEmpty())throw new IllegalArgumentException("empty window bounds");
        if(rootBounds!=null&&!rootBounds.isEmpty()){
            int left=Math.max(windowBounds.left,rootBounds.left),top=Math.max(windowBounds.top,rootBounds.top);
            int right=Math.min(windowBounds.right,rootBounds.right),bottom=Math.min(windowBounds.bottom,rootBounds.bottom);
            if((long)right-left>=2&&bottom>top)return new Rect(left,top,right,bottom);
        }
        return new Rect(windowBounds);
    }

    /**
     * Clip the resolved client before fitting game content. Null display metadata
     * preserves the existing fallback; a known empty/disjoint client is unusable.
     */
    public static Rect applicationBounds(Rect windowBounds,Rect rootBounds,Rect displayClient){
        Rect application=applicationBounds(windowBounds,rootBounds);
        if(displayClient==null)return application;
        int left=Math.max(application.left,displayClient.left),top=Math.max(application.top,displayClient.top);
        int right=Math.min(application.right,displayClient.right),bottom=Math.min(application.bottom,displayClient.bottom);
        if(right<=left||bottom<=top)return new Rect(0,0,0,0);
        return new Rect(left,top,right,bottom);
    }

    public PaneGeometry(Rect bounds){
        if(bounds==null||bounds.isEmpty())throw new IllegalArgumentException("empty pane bounds");
        window=new Rect(bounds);
        int width=bounds.width(),height=bounds.height();
        if((long)width*9>(long)height*16)width=(int)((long)height*16/9);
        else height=(int)((long)width*9/16);
        if(width<=0||height<=0)throw new IllegalArgumentException("pane is too small");
        int left=bounds.left+(bounds.width()-width)/2;
        int top=bounds.top+(bounds.height()-height)/2;
        content=new Rect(left,top,left+width,top+height);
        scaleX=width/960f;scaleY=height/540f;
    }
    public Rect windowBounds(){return new Rect(window);}
    public Rect contentBounds(){return new Rect(content);}
    public float canonicalToScreenX(float x){return content.left+(x-CONTENT_LEFT)*scaleX;}
    public float canonicalToScreenY(float y){return content.top+y*scaleY;}
    public float screenToCanonicalX(float x){return CONTENT_LEFT+(x-content.left)/scaleX;}
    public float screenToCanonicalY(float y){return (y-content.top)/scaleY;}
    public float screenX(float x){return canonicalToScreenX(x);}
    public float screenY(float y){return canonicalToScreenY(y);}
    public float canonicalX(float x){return screenToCanonicalX(x);}
    public float canonicalY(float y){return screenToCanonicalY(y);}
    public Matrix canonicalToScreenMatrix(){
        Matrix matrix=new Matrix();
        matrix.setValues(new float[]{scaleX,0,content.left-CONTENT_LEFT*scaleX,0,scaleY,content.top,0,0,1});
        return matrix;
    }
    public Path canonicalToScreen(Path path){
        if(path==null)throw new IllegalArgumentException("null path");
        Path result=new Path();path.transform(canonicalToScreenMatrix(),result);return result;
    }
    /** Bounds containment conservatively excludes curves crossing the crop or margins. */
    public boolean containsCanonicalPath(Path path){
        if(path==null)return false;
        RectF bounds=new RectF();path.computeBounds(bounds,true);
        return finite(bounds.left)&&finite(bounds.top)&&finite(bounds.right)&&finite(bounds.bottom)&&
                bounds.left>=CONTENT_LEFT&&bounds.right<CONTENT_RIGHT&&
                bounds.top>=0&&bounds.bottom<CANONICAL_HEIGHT;
    }
    private static boolean finite(float v){return !Float.isNaN(v)&&!Float.isInfinite(v);}
    @Override public boolean equals(Object value){return value instanceof PaneGeometry&&window.equals(((PaneGeometry)value).window);}
    @Override public int hashCode(){return window.hashCode();}
}

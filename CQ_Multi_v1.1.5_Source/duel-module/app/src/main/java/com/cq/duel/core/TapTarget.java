package com.cq.duel.core;

/** Caller-proven safe target; right and bottom are exclusive. */
public final class TapTarget {
    public final float left,top,right,bottom;
    private final boolean point;
    public TapTarget(float left,float top,float right,float bottom){this(left,top,right,bottom,false);}
    private TapTarget(float left,float top,float right,float bottom,boolean point){
        if(!finite(left)||!finite(top)||!finite(right)||!finite(bottom)
            || (point?(left!=right||top!=bottom):(left>=right||top>=bottom)))throw new IllegalArgumentException("Invalid tap target");
        this.left=left;this.top=top;this.right=right;this.bottom=bottom;this.point=point;
    }
    public static TapTarget point(float x,float y){return new TapTarget(x,y,x,y,true);}
    public boolean isPoint(){return point;}
    public boolean inside(int width,int height){
        return width>0&&height>0&&left>=0&&top>=0
            && (point?left<width&&top<height:right<=width&&bottom<=height);
    }
    public TapTarget scale(float x,float y){return new TapTarget(left*x,top*y,right*x,bottom*y,point);}
    private static boolean finite(float x){return !Float.isNaN(x)&&!Float.isInfinite(x);}
}

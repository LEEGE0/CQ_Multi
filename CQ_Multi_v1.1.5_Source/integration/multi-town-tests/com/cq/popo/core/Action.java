package com.cq.popo.core;
/** Original immutable action boundary; production Action remains the recovered Smali. */
public final class Action {
    public enum Kind { NONE, TAP, SWIPE }
    public final Kind kind;
    public final String target;
    public final float x,y,x2,y2;
    public final int duration=1200,delay=1500;
    public Action(String target,float x,float y,float x2,float y2){this.kind=Kind.SWIPE;this.target=target;this.x=x;this.y=y;this.x2=x2;this.y2=y2;}
    public static Action town(boolean left){return new Action("town_scroll",384,177.5f,left?637.44f:130.56f,177.5f);}
}

package com.cq.popo.core;
/** Compile-only original APK API. NEVER package this class. */
public final class Action {
    public enum Kind { NONE, TAP, SWIPE }
    public Kind kind;
    public String target;
    public String message;
    public float x,y,x2,y2;
    public int delay,duration;
    public static Action tap(String target,Observation.Point point,String message){return null;}
    public static Action swipe(float x,float y,float x2,float y2,String message){return null;}
    public static Action waitFor(String message){return null;}
}

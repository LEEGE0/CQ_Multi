package com.cq.popo.core;
/** Compile-only exact original Smali API. NEVER packaged. */
public final class Controller {
 public int cycles,tickets,keys;
 public Controller(){}
 public static String stageName(int index){return "";}
 public void setTargetStage(int stage){}
 public void start(){} public void stop(){} public boolean isRunning(){return false;}
 public void resetCounters(){} public Action next(long elapsed,Observation observation){return null;}
 public void onUnavailable(){} public boolean waitingForTimer(){return false;} public void onActionCancelled(Action action){}
}

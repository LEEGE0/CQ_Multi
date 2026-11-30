package com.cq.popo;
/** Immutable ownership of a farm action, including its source screenshot lifetime. */
final class PaneActionFence {
 private final int session;
 private final long generation,ownership,capturedAt;
 private final String sourceScreen;
 private volatile boolean sceneCurrent=true;
 PaneActionFence(int session,long generation,long ownership,long capturedAt){this(session,generation,ownership,capturedAt,null);}
 PaneActionFence(int session,long generation,long ownership,long capturedAt,String sourceScreen){this.session=session;this.generation=generation;this.ownership=ownership;this.capturedAt=capturedAt;this.sourceScreen=sourceScreen;}
 boolean observe(String screen){if(sourceScreen!=null&&!sourceScreen.equals(screen))sceneCurrent=false;return sceneCurrent;}
 boolean sceneCurrent(){return sceneCurrent;}
 boolean owns(int currentSession,long currentGeneration,long currentOwnership,boolean running,boolean duelActive){
  return running&&!duelActive&&session==currentSession&&generation==currentGeneration&&ownership==currentOwnership;
 }
 boolean fresh(long now){return capturedAt>0&&capturedAt<=now&&now-capturedAt<1800;}
}

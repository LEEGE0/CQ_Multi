package com.cq.popo;
public final class PaneActionFenceTest {
 private static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
 public static void main(String[] args){
  PaneActionFence oldFarm=new PaneActionFence(4,12,8,1000);
  check(oldFarm.owns(4,12,8,true,false),"same farm action owns its callback");
  check(!oldFarm.owns(5,12,8,true,false),"old run cannot roll back a restarted controller");
  check(!oldFarm.owns(4,13,8,true,false),"old geometry cannot roll back current state");
  check(!oldFarm.owns(4,12,9,true,false),"quiz takeover invalidates old farm callback");
  check(!oldFarm.owns(4,12,8,true,true),"armed duel rejects farm rollback");
  check(!oldFarm.owns(4,12,8,false,false),"STOP revokes old action");
  check(oldFarm.fresh(1000)&&oldFarm.fresh(2799),"fresh capture eligibility");
  check(!oldFarm.fresh(2800),"queued action expires at dispatch");
  check(!oldFarm.fresh(999),"future screenshot timestamp rejected");
  check(!new PaneActionFence(4,12,8,0).fresh(1000),"missing screenshot timestamp rejected");
  PaneActionFence menu=new PaneActionFence(4,12,8,1000,"TOWN");
  check(menu.observe("TOWN")&&menu.sceneCurrent(),"fresh same-screen capture permits the queued farm action");
  check(!menu.observe("TEAM")&&!menu.sceneCurrent(),"manually opened scene revokes queued farm action");
  check(!menu.observe("TOWN"),"old queued action cannot revive when original screen returns");
  check(menu.owns(4,12,8,true,false),"ordinary scene revocation still permits its own farm cancellation rollback");
  check(!menu.owns(4,12,9,true,true),"scene revocation followed by duel adoption never rolls back duel state");
  System.out.println("PaneActionFenceTest: 15 checks passed");
 }
}

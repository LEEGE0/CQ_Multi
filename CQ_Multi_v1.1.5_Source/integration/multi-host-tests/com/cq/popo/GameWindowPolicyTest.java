package com.cq.popo;
import java.util.*;
public final class GameWindowPolicyTest {
 private static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
 private static GameWindowPolicy.Candidate w(String pkg,int id,int x,int y,int right,int bottom){return new GameWindowPolicy.Candidate(pkg,id,x,y,right,bottom,1);}
 public static void main(String[] args){
  String cq=GameWindowPolicy.CQ_PACKAGE;
  GameWindowPolicy.Candidate a=w(cq,7,0,0,750,709),b=w(cq,11,768,0,1536,709);
  List<GameWindowPolicy.Candidate> two=GameWindowPolicy.candidates(Arrays.asList(b,a,w("com.android.settings",2,0,0,750,709),w("foreign.game",3,0,0,750,709)));
  check(two.size()==2,"two window IDs from the same package must stay distinct");
  check(GameWindowPolicy.selected(two,cq,7)==a,"selected identity");
  check(GameWindowPolicy.selected(Collections.singletonList(b),cq,7)==null,"lost window must not rebind");
  check(GameWindowPolicy.selected(two,"foreign.game",7)==null,"ID alone is not identity");
  check("왼쪽".equals(GameWindowPolicy.position(a,two)),"landscape label");
  GameWindowPolicy.Candidate top=w(cq,7,0,0,709,750),bottom=w(cq,11,0,768,709,1536);
  check("아래쪽".equals(GameWindowPolicy.position(bottom,Arrays.asList(top,bottom))),"portrait label");
  check(GameWindowPolicy.candidates(Arrays.asList(a,a,w(cq,99,0,0,0,10))).size()==1,"duplicates and empty windows");
  check(GameWindowPolicy.candidates(Collections.singletonList(w(cq,99,0,0,1,10))).isEmpty(),"one-pixel window cannot form a game crop");
  check(!GameWindowPolicy.gamePackage("com.nhnent.SKQUEST.fake"),"prefix match would admit foreign apps");
  check(!GameWindowPolicy.unobscured(a,0,170,750,590,Arrays.asList(new GameWindowPolicy.Cover(99,2,100,200,300,400,false))),"foreign foreground cover revokes input");
  check(GameWindowPolicy.unobscured(a,0,170,750,590,Arrays.asList(new GameWindowPolicy.Cover(99,2,800,200,1200,400,false))),"cover over the other pane does not suspend this pane");
  check(GameWindowPolicy.unobscured(a,0,170,750,590,Arrays.asList(new GameWindowPolicy.Cover(99,0,100,200,300,400,false))),"lower layer is not foreground");
  check(GameWindowPolicy.unobscured(a,0,170,750,590,Arrays.asList(new GameWindowPolicy.Cover(99,2,100,200,300,400,true))),"own overlay is excluded here and checked against gesture paths");
  check(!GameWindowPolicy.unobscured(a,0,170,750,590,Arrays.asList(new GameWindowPolicy.Cover(99,2,0,170,750,591,false))),"full system or input-method cover revokes input");
  check(GameWindowPolicy.unobscured(a,0,170,750,590,Arrays.asList(new GameWindowPolicy.Cover(7,2,0,170,750,590,false))),"selected window is not its own cover");
  GameWindowPolicy.Candidate clone=new GameWindowPolicy.Candidate("com.example.cqclone",13,0,0,750,709,1,false);
  check(!clone.valid(),"unknown application cannot auto-bind");
  GameWindowPolicy.Candidate approved=new GameWindowPolicy.Candidate("com.example.cqclone",13,0,0,750,709,1,true);
  check(approved.valid(),"explicitly approved clone may bind");
  check(GameWindowPolicy.selected(Collections.singletonList(approved),"com.example.cqclone",13)==approved,"manual approval still uses exact package plus window ID");
  check(!new GameWindowPolicy.Candidate("com.android.settings",13,0,0,750,709,1,true).valid(),"system application cannot be manually approved");
  check(!GameWindowPolicy.manualPackage("com.cq.popo.multi"),"own app excluded from game choices");
  check(GameWindowPolicy.automaticCandidates(Arrays.asList(a,b,approved)).size()==2,"prior manual approvals never expand automatic pairing");
  check(GameWindowPolicy.clampPanelAxis(1100,709,350)==359,"rotation brings panel back inside portrait display");
  check(GameWindowPolicy.clampPanelAxis(700,709,132)==577,"compact strip stays reachable at right edge");
  check(GameWindowPolicy.clampPanelAxis(500,709,800)==0,"oversized expanded panel keeps STOP header at top");
  System.out.println("GameWindowPolicyTest: 24 checks passed");
 }
}

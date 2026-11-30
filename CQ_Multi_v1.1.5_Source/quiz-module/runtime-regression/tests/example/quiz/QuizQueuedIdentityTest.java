package example.quiz;
import java.util.*;import kr.cq.common.quiz.*;
/** A queued answer belongs to the confirmed question, including guard/completion identity. */
public final class QuizQueuedIdentityTest{
 static int checks;static double[] centers={290,330,370,410};
 static QuizVision.Observation q(int rank,long hash){double[]s={.1,.1,.1,.1};s[4-rank]=.7;return new QuizVision.Observation(true,rank,s,centers,hash,"medium");}
 static QuizVision.Observation waitSame(){return new QuizVision.Observation(true,0,new double[0],centers,42,"movingstrip");}
 public static void main(String[]args)throws Exception{
  QuizGate gate=new QuizGate();FishingQuizAdapter.step(gate,q(3,42),1000,1000,true);QuizGate.Decision old=FishingQuizAdapter.step(gate,q(3,42),1100,1100,true);
  check(old.answerRank==3&&FishingQuizAdapter.current(gate,old),"confirmedansweriscurrent");
  FishingQuizAdapter.step(gate,waitSame(),1150,1150,true);check(FishingQuizAdapter.current(gate,old),"freshsamesignaturemotionkeepsconfirmedanswer");
  FishingQuizAdapter.step(gate,q(2,42^2047),1200,1200,true);check(!FishingQuizAdapter.current(gate,old),"newtargetinvalidatesqueuedoldanswer");
  Host host=new Host();QuizIntegration integration=new QuizIntegration(host);QuizIntegration.Coordinates xy=new CenteredCropCoordinates(768,432,0,0,768,432);
  host.now=2000;integration.onObservation(q(3,42),2000,xy);host.now=2100;integration.onObservation(q(3,42),2100,xy);Request first=host.requests.get(0);
  host.now=2150;integration.onObservation(waitSame(),2150,xy);check(first.guard.allowed(),"standalonequeuedanswerretainedthroughmotion");
  host.now=2200;integration.onObservation(q(2,42^2047),2200,xy);check(!first.guard.allowed(),"standaloneguardrejectschangedtarget");
  first.completion.completed(true);
  host.now=2300;integration.onObservation(q(2,42^2047),2300,xy);check(host.requests.size()==2,"stalecompletioncannotmarknewquestionanswered");
  check(host.requests.get(1).guard.allowed(),"newquestiongetsownvalidrequest");
  QuizVision.Observation conflict=new QuizVision.Observation(true,0,new double[0],centers,42,"orderconflict",true);
  check(new QuizEvidence().filter(conflict,3000).questionConflict,"confidencefilterpreservesstructuredconflict");
  QuizGate conflictGate=new QuizGate();FishingQuizAdapter.step(conflictGate,q(3,42),3000,3000,true);
  QuizGate.Decision queued=FishingQuizAdapter.step(conflictGate,q(3,42),3100,3100,true);
  FishingQuizAdapter.step(conflictGate,conflict,3100,3110,true);
  check(FishingQuizAdapter.current(conflictGate,queued),"duplicateconflictcannotinvalidatefreshrequest");
  FishingQuizAdapter.step(conflictGate,conflict,3200,3200,true);
  check(!FishingQuizAdapter.current(conflictGate,queued),"samesignatureorderconflictinvalidatesqueuedanswer");
  Host conflictHost=new Host();QuizIntegration conflictIntegration=new QuizIntegration(conflictHost);
  conflictHost.now=4000;conflictIntegration.onObservation(q(3,42),4000,xy);conflictHost.now=4100;conflictIntegration.onObservation(q(3,42),4100,xy);
  Request stale=conflictHost.requests.get(0);conflictHost.now=4200;conflictIntegration.onObservation(conflict,4200,xy);
  check(!stale.guard.allowed(),"standaloneguardrejectssametargetorderconflict");stale.completion.completed(true);
  conflictHost.now=4300;conflictIntegration.onObservation(q(3,42),4300,xy);conflictHost.now=4400;conflictIntegration.onObservation(q(3,42),4400,xy);
  check(conflictHost.requests.size()==2,"staleconflictcompletiondoesnotsuppressfreshconfirmedanswer");
  QuizGate resultGate=new QuizGate();FishingQuizAdapter.step(resultGate,q(3,42),5000,5000,true);QuizGate.Decision beforeResult=FishingQuizAdapter.step(resultGate,q(3,42),5100,5100,true);
  FishingQuizAdapter.step(resultGate,QuizVision.Observation.result(true),5200,5200,true);check(!FishingQuizAdapter.current(resultGate,beforeResult),"resultinvalidatesqueuedanswer");
  Host busyHost=new Host();busyHost.busy=true;QuizIntegration busyIntegration=new QuizIntegration(busyHost);
  busyHost.now=6000;busyIntegration.onObservation(q(3,42),6000,xy);busyHost.now=6100;busyIntegration.onObservation(q(3,42),6100,xy);
  check(busyHost.requests.isEmpty(),"busyhostdefersconfirmedanswer");busyHost.busy=false;
  busyHost.now=6200;busyIntegration.onObservation(q(2,42^2047),6200,xy);
  check(busyHost.requests.isEmpty(),"deferredoldcandidatecannotbelabeledasnewquestion");
  busyHost.now=6300;busyIntegration.onObservation(q(2,42^2047),6300,xy);
  check(busyHost.requests.size()==1&&busyHost.lastX==260,"deferredhostanswersnewconfirmedrank2");
  Host failedHost=new Host();QuizIntegration failedIntegration=new QuizIntegration(failedHost);
  failedHost.now=7000;failedIntegration.onObservation(q(3,42),7000,xy);failedHost.now=7100;failedIntegration.onObservation(q(3,42),7100,xy);
  failedHost.requests.get(0).completion.completed(false);
  failedHost.now=7200;failedIntegration.onObservation(q(2,42^2047),7200,xy);
  check(failedHost.requests.size()==1,"failedoldcandidatecannotbelabeledasnewquestion");
  failedHost.now=7300;failedIntegration.onObservation(q(2,42^2047),7300,xy);
  check(failedHost.requests.size()==2&&failedHost.lastX==260,"failedrequestrecoverswithnewquestionrank2");
  System.out.println("QuizQueuedIdentityTest: "+checks+" checks passed");
 }
 static class Request{QuizIntegration.Guard guard;QuizIntegration.Completion completion;Request(QuizIntegration.Guard g,QuizIntegration.Completion c){guard=g;completion=c;}}
 static class Host implements QuizIntegration.Host{long now;boolean busy;float lastX;List<Request>requests=new ArrayList<Request>();public long nowMillis(){return now;}public boolean gameActive(){return true;}public boolean touchBusy(){return busy;}public void releaseNormalGesture(){}public void tap(float x,float y,long duration,QuizIntegration.Guard g,QuizIntegration.Completion c){lastX=x;requests.add(new Request(g,c));}}
 static void check(boolean ok,String label){checks++;if(!ok)throw new AssertionError(label);}
}

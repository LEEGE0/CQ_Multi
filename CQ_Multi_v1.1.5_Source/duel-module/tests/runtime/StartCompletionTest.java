import com.cq.duel.*;
import com.cq.duel.core.*;
import android.os.Handler;
import android.os.SystemClock;
import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;
import java.awt.image.BufferedImage;
import java.io.File;
import java.io.FileInputStream;
import javax.imageio.ImageIO;

/** A completed START is ordinary input; only a recognized loading/battle screen starts A/B. */
public final class StartCompletionTest {
    private static int assertions;
    private static void check(boolean value,String message){if(!value)throw new AssertionError(message);assertions++;}
    private static final class Flow {
        final Handler handler=new Handler();
        final AccessibilityService service=new AccessibilityService();
        final CombatInputGate gate=new CombatInputGate();
        final DuelEngine engine=new DuelEngine();
        final InputLease lease=new InputLease();
        final TouchController touch;
        DuelEngine.Screen scene=DuelEngine.Screen.UNKNOWN;
        long sceneEpoch,commandEpoch;
        int sampledDelay=200;
        boolean active=true;
        Flow(){
            SystemClock.reset();SystemClock.setUptimeMillis(10000);
            gate.begin();gate.observeForeground(CombatInputGate.Foreground.GAME);gate.updateGeometry(2340,1080);
            touch=new TouchController(service,handler,()->active&&gate.commandsAllowed()&&lease.fresh(SystemClock.uptimeMillis()),()->active&&gate.combatAllowed(),null,bound->bound==601?sampledDelay-200:0);
            touch.configure(new Config(),2340,1080);
        }
        void observe(DuelEngine.Screen found){
            lease.acceptFrame(SystemClock.uptimeMillis(),SystemClock.uptimeMillis());
            if(scene!=found)sceneEpoch++;scene=found;
            final long expectedScene=sceneEpoch,expectedCommands=commandEpoch;
            gate.observeScene(found,SystemClock.uptimeMillis());
            DuelEngine.Decision decision=engine.update(found,TicketState.UNKNOWN,null,true,SystemClock.uptimeMillis());
            TouchController.Guard current=()->active&&sceneEpoch==expectedScene&&commandEpoch==expectedCommands&&scene==found;
            touch.refreshCombat(()->{
                if(!current.allowed())return;
                TapTarget target=MenuTargets.forAction(decision.action);
                if(target!=null)touch.menu(target,null,current);
            });
        }
        void until(long time){handler.runUntil(time);}
        void stop(){active=false;commandEpoch++;gate.stop();touch.stop();}
    }
    private static void ordinaryStart(Flow f,int attempt,String message){
        check(f.service.attempts==attempt,message+" request count");
        GestureDescription gesture=f.service.last;
        check(gesture.strokes.size()==1,message+" is an ordinary single click");
        float x=gesture.strokes.get(0).path.x,y=gesture.strokes.get(0).path.y;
        check(x>=1758&&x<1802&&y>=956&&y<992,message+" stays in START button interior");
    }
    private static void waiting(Flow f,int attempts,String message){
        check(!f.gate.combatAllowed()&&f.service.attempts==attempts,message);
    }
    private static void pair(Flow f,int attempt,String message){
        check(f.service.attempts==attempt,message+" request count");
        GestureDescription gesture=f.service.last;
        check(gesture.strokes.size()==2,message+" emits A and B");
        check(gesture.strokes.get(0).path.x==1930&&gesture.strokes.get(0).path.y==855&&gesture.strokes.get(1).path.x==1915&&gesture.strokes.get(1).path.y==1020,message+" keeps combat coordinates fixed");
        check(gesture.strokes.get(0).start==0&&gesture.strokes.get(1).start==60,message+" retains independent A/B phases");
    }
    private static DuelEngine.Screen classify(Vision vision,String name)throws Exception{
        BufferedImage image=ImageIO.read(new File("tests/fixtures",name));
        return vision.analyze(new Pixels(image.getWidth(),image.getHeight(),image.getRGB(0,0,image.getWidth(),image.getHeight(),null,0,image.getWidth()))).screen;
    }
    public static void main(String[] args)throws Exception{
        Vision vision=new Vision(path->new FileInputStream(new File("app/src/main/assets",path)));
        DuelEngine.Screen actualTeam=classify(vision,"team_start_v018/team_android.png");
        DuelEngine.Screen actualLoading=classify(vision,"loading_027.jpg");
        DuelEngine.Screen actualBattle=classify(vision,"battle_035.jpg");
        check(actualTeam==DuelEngine.Screen.TEAM,"reported team screen remains TEAM");
        check(actualLoading==DuelEngine.Screen.LOADING,"supplied waiting screenshot recognizes loading before battle");
        check(actualBattle==DuelEngine.Screen.BATTLE,"supplied first combat screenshot recognizes battle");

        Flow completed=new Flow();completed.observe(actualTeam);completed.until(10200);
        ordinaryStart(completed,1,"initial START");waiting(completed,1,"START acceptance cannot authorize A/B on TEAM");
        completed.until(10235);completed.service.complete();completed.until(10235);
        waiting(completed,1,"successful START completion still waits for the loading screen");
        completed.until(10450);completed.observe(actualTeam);completed.until(10450);
        waiting(completed,1,"unchanged TEAM after successful click cannot start A/B");
        completed.until(11000);completed.observe(DuelEngine.Screen.UNKNOWN);completed.until(11000);
        waiting(completed,1,"an unknown transition after START is not proof of loading");
        completed.until(11200);completed.observe(actualLoading);completed.until(11200);
        pair(completed,2,"recognized waiting screen starts A/B immediately");
        check(completed.service.attemptTimes.get(1)==11200,"loading start has no ordinary200..800ms delay");
        completed.until(11295);completed.service.complete();completed.until(11319);
        check(completed.service.attempts==2,"next pair does not run ahead of the120ms deadline");
        completed.until(11320);pair(completed,3,"next120ms combat deadline");
        completed.until(11330);completed.observe(DuelEngine.Screen.UNKNOWN);completed.until(11330);
        completed.until(11415);completed.service.complete();completed.until(11440);
        pair(completed,4,"UNKNOWN after loading keeps the input clock running");
        completed.until(11450);completed.observe(actualBattle);completed.until(11450);
        check(completed.service.attempts==4&&completed.gate.combatAllowed(),"first battle frame neither pauses nor restarts the active pair");
        completed.until(11535);completed.service.complete();completed.until(11560);
        pair(completed,5,"first battle preserves original120ms deadline");
        check(completed.service.overlapCancellations==0,"loading to battle never replaces an unfinished gesture");completed.stop();

        Flow cancelled=new Flow();cancelled.observe(actualTeam);cancelled.until(10200);
        AccessibilityService.GestureResultCallback cancelledCallback=cancelled.service.callback;
        GestureDescription cancelledGesture=cancelled.service.last;
        cancelled.service.cancel();cancelled.until(10200);cancelled.until(10500);
        waiting(cancelled,1,"cancelled START never starts A/B");
        cancelledCallback.onCompleted(cancelledGesture);cancelled.until(10500);
        waiting(cancelled,1,"late completion after cancellation cannot start A/B");
        cancelled.until(12200);cancelled.sampledDelay=800;cancelled.observe(actualTeam);cancelled.until(12999);
        check(cancelled.service.attempts==1,"cancelled START retry retains newly sampled800ms delay");
        cancelled.until(13000);ordinaryStart(cancelled,2,"cancelled START retry");
        cancelled.until(13035);cancelled.service.complete();cancelled.until(13035);
        waiting(cancelled,2,"successful retry still needs loading evidence");
        cancelled.until(13100);cancelled.observe(actualLoading);cancelled.until(13100);
        pair(cancelled,3,"recognized loading after a successful retry starts A/B");cancelled.stop();

        Flow timeout=new Flow();timeout.observe(actualTeam);timeout.until(10200);
        AccessibilityService.GestureResultCallback timedOutCallback=timeout.service.callback;
        GestureDescription timedOutGesture=timeout.service.last;
        timeout.until(11700);waiting(timeout,1,"missing START callback times out without A/B");
        timedOutCallback.onCompleted(timedOutGesture);timeout.until(11700);
        waiting(timeout,1,"late completion after timeout cannot start A/B");
        timeout.until(12200);timeout.observe(actualTeam);timeout.until(12400);ordinaryStart(timeout,2,"timed out START retry");
        timeout.until(12435);timeout.service.complete();timeout.until(12435);
        waiting(timeout,2,"completed timeout retry cannot substitute for a waiting screen");timeout.stop();

        Flow rejected=new Flow();rejected.service.accepts=false;rejected.observe(actualTeam);rejected.until(10200);
        waiting(rejected,1,"rejected START cannot start A/B");
        rejected.until(12200);rejected.service.accepts=true;rejected.observe(actualTeam);rejected.until(12400);
        ordinaryStart(rejected,2,"rejected START retries without manual resume");
        rejected.until(12435);rejected.service.complete();rejected.until(12435);
        waiting(rejected,2,"accepted retry still waits for loading");rejected.stop();

        Flow transitionGap=new Flow();transitionGap.observe(actualTeam);transitionGap.until(10200);
        transitionGap.until(10210);transitionGap.observe(DuelEngine.Screen.UNKNOWN);transitionGap.until(10210);
        transitionGap.until(10220);transitionGap.observe(DuelEngine.Screen.UNKNOWN);transitionGap.until(10220);
        transitionGap.until(10235);transitionGap.service.complete();transitionGap.until(10500);
        waiting(transitionGap,1,"repeated UNKNOWN before loading cannot start A/B even after START completion");transitionGap.stop();

        Flow unknownBeforeDispatch=new Flow();unknownBeforeDispatch.sampledDelay=800;
        unknownBeforeDispatch.observe(actualTeam);unknownBeforeDispatch.until(10400);
        unknownBeforeDispatch.observe(DuelEngine.Screen.UNKNOWN);unknownBeforeDispatch.until(10800);
        waiting(unknownBeforeDispatch,0,"UNKNOWN during random delay cancels an unsent START");unknownBeforeDispatch.stop();

        Flow sameTeam=new Flow();sameTeam.sampledDelay=800;sameTeam.observe(actualTeam);sameTeam.until(10450);
        sameTeam.observe(actualTeam);sameTeam.until(10799);
        waiting(sameTeam,0,"fresh same TEAM preserves the full800ms menu delay");
        sameTeam.until(10800);ordinaryStart(sameTeam,1,"same TEAM refresh preserves delayed START");
        sameTeam.until(10835);sameTeam.service.complete();sameTeam.until(10835);
        waiting(sameTeam,1,"fresh TEAM and completed START do not prearm combat");
        sameTeam.until(10900);sameTeam.observe(actualLoading);sameTeam.until(10900);
        pair(sameTeam,2,"800ms menu delay is not added again after recognized loading");sameTeam.stop();

        Flow loaded=new Flow();loaded.observe(actualTeam);loaded.until(10200);
        loaded.until(10210);loaded.observe(actualLoading);loaded.until(10210);
        check(loaded.gate.combatAllowed()&&loaded.service.attempts==1,"loading authorizes A/B without cancelling an unfinished START");
        loaded.until(10234);check(loaded.service.attempts==1,"in-flight START retains its release");
        loaded.until(10235);loaded.service.complete();loaded.until(10235);
        pair(loaded,2,"loading seen before START release runs A/B at release");
        check(loaded.service.overlapCancellations==0,"loading cannot cancel its own START request");loaded.stop();

        Flow earlyLoading=new Flow();earlyLoading.sampledDelay=800;earlyLoading.observe(actualTeam);earlyLoading.until(10400);
        earlyLoading.observe(actualLoading);earlyLoading.until(10400);
        pair(earlyLoading,1,"actual loading preempts a now-obsolete unsent START immediately");
        earlyLoading.until(10800);check(earlyLoading.service.attempts==1,"old800ms START timer cannot fire during an active pair");earlyLoading.stop();

        Flow result=new Flow();result.observe(actualTeam);result.until(10200);
        result.until(10210);result.observe(DuelEngine.Screen.RESULT);result.until(10210);
        result.until(10235);result.service.complete();result.until(10235);
        waiting(result,1,"result before START completion cannot start A/B");
        result.until(10410);check(result.service.last.strokes.size()==1,"result keeps ordinary next-match input instead of A/B");result.stop();

        Flow quiz=new Flow();quiz.observe(actualLoading);quiz.until(10000);pair(quiz,1,"loading starts before quiz");
        quiz.until(10010);quiz.observe(DuelEngine.Screen.QUIZ);quiz.until(10010);
        quiz.until(10095);quiz.service.complete();quiz.until(10500);
        waiting(quiz,1,"recognized quiz stops A/B and stale completion cannot restart it");quiz.stop();

        Flow stopped=new Flow();stopped.observe(actualTeam);stopped.until(10200);
        AccessibilityService.GestureResultCallback stoppedCallback=stopped.service.callback;
        GestureDescription stoppedGesture=stopped.service.last;
        stopped.stop();stopped.until(10235);stopped.service.complete();stopped.until(10235);
        stoppedCallback.onCompleted(stoppedGesture);stopped.until(10500);
        waiting(stopped,1,"stop and duplicate START completion cannot restart input");

        Flow retries=new Flow();
        for(int attempt=0;attempt<24;attempt++){
            long at=10000+attempt*3000L;
            retries.until(at);retries.sampledDelay=attempt%2==0?200:800;retries.observe(actualTeam);
            retries.until(at+retries.sampledDelay-1);
            check(retries.service.attempts==attempt,"repeated retry never bypasses sampled delay"+attempt);
            retries.until(at+retries.sampledDelay);ordinaryStart(retries,attempt+1,"unlimited unchanged TEAM retry"+attempt);
            if(attempt%3==0){retries.until(at+retries.sampledDelay+35);retries.service.complete();retries.until(at+retries.sampledDelay+35);}
            else if(attempt%3==1){retries.service.cancel();retries.until(at+retries.sampledDelay);}
            else retries.until(at+retries.sampledDelay+1500);
            waiting(retries,attempt+1,"neither completion cancellation nor timeout replaces loading evidence"+attempt);
        }
        for(GestureDescription gesture:retries.service.gestures)check(gesture.strokes.size()==1,"unrecognized loading never receives an A/B gesture during retries");retries.stop();
        System.out.println("PASS StartCompletionTest: "+assertions+" assertions");
    }
}

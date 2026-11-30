import com.cq.duel.*;
import com.cq.duel.core.*;
import android.os.Handler;
import android.os.SystemClock;
import android.accessibilityservice.AccessibilityService;
import java.util.HashSet;
import java.util.Random;

/** User-facing delays and bounded tap positions; combat must remain untouched. */
public final class TapRandomizationTest {
    private static int assertions;
    private static void check(boolean value,String message){if(!value)throw new AssertionError(message);assertions++;}
    private static TouchController controller(AccessibilityService service,Handler handler,TouchController.Entropy entropy){
        TouchController result=new TouchController(service,handler,()->true,()->false,null,entropy);
        result.configure(new Config(),2340,1080);return result;
    }
    public static void main(String[] args){
        for(boolean maximum:new boolean[]{false,true}){
            SystemClock.reset();Handler h=new Handler();AccessibilityService service=new AccessibilityService();
            TouchController touch=controller(service,h,bound->maximum?bound-1:0);
            int[] accepted={0};touch.menu(new TapTarget(400,300,420,320),()->accepted[0]++,()->true);
            long delay=maximum?800:200;
            check(SystemClock.uptimeMillis()==0 && service.attempts==0,"queueing never blocks the caller");
            h.runUntil(delay-1);check(service.attempts==0 && accepted[0]==0,"menu respects sampled random delay");
            h.runUntil(delay);check(service.attempts==1 && accepted[0]==1,"both delay endpoints are accepted once");
            float x=service.last.strokes.get(0).path.x,y=service.last.strokes.get(0).path.y;
            check(x>=800 && x<840 && y>=600 && y<640,"normalized menu rectangle maps inside target pixels");
            check(x==(maximum?839:800) && y==(maximum?639:600),"position entropy covers both legal rectangle edges");
            check(service.last.strokes.size()==1,"random navigation remains a single click");touch.stop();
        }
        SystemClock.reset();Handler absHandler=new Handler();AccessibilityService absService=new AccessibilityService();TouchController absolute=controller(absService,absHandler,bound->0);
        absolute.absolute(new TapTarget(120,240,140,260),()->true);absHandler.runUntil(199);
        check(absService.attempts==0,"module target receives the same 200ms minimum delay");absHandler.runUntil(200);
        check(absService.last.strokes.get(0).path.x==120 && absService.last.strokes.get(0).path.y==240,"module rectangle uses display pixels without scaling");absolute.stop();

        SystemClock.reset();Handler tinyHandler=new Handler();AccessibilityService tinyService=new AccessibilityService();TouchController tiny=controller(tinyService,tinyHandler,bound->0);
        float edge=Math.nextAfter(120f,Double.POSITIVE_INFINITY);tiny.absolute(new TapTarget(120,240,edge,Math.nextAfter(240f,Double.POSITIVE_INFINITY)),()->true);tinyHandler.runUntil(200);
        check(tinyService.attempts==1 && tinyService.last.strokes.get(0).path.x>=120 && tinyService.last.strokes.get(0).path.x<edge,"subpixel target never rounds a sampled point onto its exclusive edge");tiny.stop();

        SystemClock.reset();Handler legacyHandler=new Handler();AccessibilityService legacyService=new AccessibilityService();TouchController legacy=controller(legacyService,legacyHandler,bound->0);
        legacy.menu(820,468);legacyHandler.runUntil(199);check(legacyService.attempts==0,"legacy menu is delayed too");legacyHandler.runUntil(200);
        check(legacyService.last.strokes.get(0).path.x==1640 && legacyService.last.strokes.get(0).path.y==936,"legacy point does not invent unsafe jitter");
        legacyHandler.runUntil(235);legacyService.complete();legacyHandler.runUntil(235);legacy.absolute(120,240);legacyHandler.runUntil(434);
        check(legacyService.attempts==1,"legacy module point is delayed too");legacyHandler.runUntil(435);
        check(legacyService.attempts==2 && legacyService.last.strokes.get(0).path.x==120 && legacyService.last.strokes.get(0).path.y==240,"legacy module keeps its exact known-safe point");legacy.stop();

        SystemClock.reset();Handler staleHandler=new Handler();AccessibilityService staleService=new AccessibilityService();TouchController stale=controller(staleService,staleHandler,bound->0);boolean[] current={true};
        stale.menu(new TapTarget(400,300,420,320),null,()->current[0]);current[0]=false;staleHandler.runUntil(1000);
        check(staleService.attempts==0,"screen change invalidates a waiting random action");
        current[0]=true;stale.menu(new TapTarget(400,300,420,320),null,()->current[0]);stale.stop();staleHandler.advance(1000);
        check(staleService.attempts==0,"stop cancels the waiting action");
        stale.menu(new TapTarget(400,300,420,320),null,()->true);stale.configure(new Config(),1920,1080);staleHandler.advance(1000);
        check(staleService.attempts==0,"geometry change cancels waiting action even outside combat");

        SystemClock.reset();Handler duplicateHandler=new Handler();AccessibilityService duplicateService=new AccessibilityService();TouchController duplicate=controller(duplicateService,duplicateHandler,bound->0);
        duplicate.menu(new TapTarget(400,300,420,320),null,()->true);duplicate.menu(new TapTarget(800,300,820,320),null,()->true);duplicateHandler.runUntil(200);
        check(duplicateService.attempts==1 && duplicateService.last.strokes.get(0).path.x==800,"only one navigation action can be pending");duplicate.stop();

        SystemClock.reset();Handler replaceHandler=new Handler();AccessibilityService replaceService=new AccessibilityService();TouchController replace=controller(replaceService,replaceHandler,bound->0);boolean[] oldCurrent={true};
        replace.absolute(new TapTarget(100,200,140,240),()->oldCurrent[0]);oldCurrent[0]=false;
        replace.absolute(new TapTarget(300,400,340,440),()->true);replaceHandler.runUntil(200);
        check(replaceService.attempts==1 && replaceService.last.strokes.get(0).path.x==300,"a stale pending action does not block the new screen's action");replace.stop();

        SystemClock.reset();Handler combatHandler=new Handler();AccessibilityService combatService=new AccessibilityService();TouchController combat=new TouchController(combatService,combatHandler,()->true,()->true,null,bound->{throw new AssertionError("combat must not consume entropy");});combat.configure(new Config(),2340,1080);combat.combat(true);combatHandler.runUntil(0);
        check(combatService.attempts==1,"combat begins immediately without random delay");
        check(combatService.last.strokes.get(0).path.x==1930 && combatService.last.strokes.get(0).path.y==855 && combatService.last.strokes.get(1).path.x==1915 && combatService.last.strokes.get(1).path.y==1020,"combat positions have no jitter");
        combatHandler.runUntil(95);combatService.complete();combatHandler.runUntil(120);
        check(combatService.attempts==2 && combatService.attemptTimes.get(1)==120,"combat cadence remains120ms");combat.stop();

        SystemClock.reset();Handler preemptHandler=new Handler();AccessibilityService preemptService=new AccessibilityService();TouchController preempt=new TouchController(preemptService,preemptHandler,()->true,()->true,null,bound->0);preempt.configure(new Config(),2340,1080);
        preempt.menu(new TapTarget(400,300,420,320),null,()->true);preempt.combat(true);preemptHandler.runUntil(0);
        check(preemptService.attempts==1 && preemptService.last.strokes.size()==2,"waiting navigation never blocks immediate combat");preemptHandler.runUntil(200);
        check(preemptService.attempts==1,"combat invalidates the pending random menu");preempt.stop();

        SystemClock.reset();Handler variedHandler=new Handler();AccessibilityService variedService=new AccessibilityService();Random seeded=new Random(17);TouchController varied=controller(variedService,variedHandler,seeded::nextInt);HashSet<Long> delays=new HashSet<Long>();HashSet<String> positions=new HashSet<String>();
        for(int i=0;i<100;i++){
            long queued=SystemClock.uptimeMillis();varied.absolute(new TapTarget(100,200,140,240),()->true);variedHandler.runUntil(queued+199);
            check(variedService.attempts==i,"each new attempt has a fresh lower-bounded delay");variedHandler.runUntil(queued+800);
            long delay=variedService.attemptTimes.get(i)-queued;float x=variedService.last.strokes.get(0).path.x,y=variedService.last.strokes.get(0).path.y;
            check(delay>=200 && delay<=800 && x>=100 && x<140 && y>=200 && y<240,"all sampled attempts stay within delay and rectangle bounds");delays.add(delay);positions.add(x+","+y);
            variedService.complete();variedHandler.runUntil(SystemClock.uptimeMillis());
        }
        check(delays.size()>20 && positions.size()>20,"fresh attempts vary both delay and touch position");varied.stop();
        System.out.println("PASS TapRandomizationTest: "+assertions+" assertions");
    }
}

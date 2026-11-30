package com.cq.popo;

import android.accessibilityservice.GestureDescription;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.os.Handler;
import android.os.SystemClock;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityWindowInfo;
import com.cq.duel.TouchController;
import com.cq.popo.core.Observation;
import java.io.File;
import java.lang.reflect.Field;
import javax.imageio.ImageIO;

/** Production bridge + production vision/state/input; doubles stop at Android and the farm host. */
public final class DuelBridgeRuntimeTest {
    private static int assertions;
    private static void check(boolean value,String label){if(!value)throw new AssertionError(label);assertions++;}
    private static final Rect BOUNDS=new Rect(0,0,1170,540);
    private static final class World {
        final PopoService service;
        final PopoDuelBridge bridge;
        final ControlledExecutor foreground=new ControlledExecutor();
        final int menuDelay;
        long clockOffset;
        boolean disableStart,animateHeroes,pressStart,paintOverlay,blankTickets;
        DuelSnapshot lastSnapshot;
        Rect bounds=BOUNDS;
        Observation.Point townStart=new Observation.Point(650,320);
        World(int delay)throws Exception{
            Handler.reset();service=new PopoService();
            menuDelay=delay;
            bridge=new PopoDuelBridge(service,foreground); // Context methods must not run before attach.
            service.attached=true;service.enabled=true;
            Field field=PopoDuelBridge.class.getDeclaredField("touch");field.setAccessible(true);
            TouchController touch=(TouchController)field.get(bridge);
            Field entropy=TouchController.class.getDeclaredField("entropy");entropy.setAccessible(true);
            entropy.set(touch,(TouchController.Entropy)bound->bound==601?delay-200:0);
        }
        boolean frame(Observation.Screen host,String fixture,boolean timer)throws Exception{
            return frameAt(host,fixture,timer,SystemClock.uptimeMillis()-clockOffset);
        }
        boolean frameAt(Observation.Screen host,String fixture,boolean timer,long captured)throws Exception{
            return frameNativeAt(host,fixture,timer,captured,1170,540);
        }
        boolean frameNativeAt(Observation.Screen host,String fixture,boolean timer,long captured,int nativeWidth,int nativeHeight)throws Exception{
            Observation o=new Observation(host);
            if(townStart!=null)o.at("townStart",townStart.x,townStart.y);
            if(timer)o.flag("timer");
            java.awt.image.BufferedImage source=ImageIO.read(new File("duel-module/tests/fixtures",fixture));
            if(disableStart){
                for(int y=459*source.getHeight()/540;y<507*source.getHeight()/540;y++)
                    for(int x=831*source.getWidth()/1170;x<956*source.getWidth()/1170;x++){
                        int c=source.getRGB(x,y),r=c>>16&255,g=c>>8&255,b=c&255;
                        if(g>120&&b>120&&g>r*1.25&&b>r*1.25)source.setRGB(x,y,0xff999999);
                    }
            }
            if(animateHeroes){
                for(int y=75*source.getHeight()/540;y<205*source.getHeight()/540;y++)for(int x=230*source.getWidth()/1170;x<960*source.getWidth()/1170;x++)source.setRGB(x,y,0xff20ff30);
                for(int y=260*source.getHeight()/540;y<440*source.getHeight()/540;y++)for(int x=220*source.getWidth()/1170;x<960*source.getWidth()/1170;x++)source.setRGB(x,y,0xffff2040);
            }
            if(pressStart)for(int y=459*source.getHeight()/540;y<507*source.getHeight()/540;y++)for(int x=831*source.getWidth()/1170;x<956*source.getWidth()/1170;x++)source.setRGB(x,y,0xff777777);
            if(paintOverlay&&service.panel.visibility==0){
                for(int y=Math.max(0,service.panel.y*source.getHeight()/nativeHeight);y<Math.min(source.getHeight(),(service.panel.y+service.panel.height)*source.getHeight()/nativeHeight);y++)
                    for(int x=Math.max(0,service.panel.x*source.getWidth()/nativeWidth);x<Math.min(source.getWidth(),(service.panel.x+service.panel.width)*source.getWidth()/nativeWidth);x++)source.setRGB(x,y,0xff0066ff);
            }
            if(blankTickets)for(int y=0;y<48*source.getHeight()/540;y++)for(int x=(int)(source.getWidth()*.60);x<source.getWidth();x++)source.setRGB(x,y,0xff111111);
            Bitmap bitmap=new Bitmap(source);
            bitmap=Bitmap.createScaledBitmap(bitmap,nativeWidth,nativeHeight,true);
            o.duel=DuelSnapshot.capture(service,bitmap,service.gate.token(),captured+clockOffset);lastSnapshot=o.duel;
            return bridge.onFrame(service.gate.token(),o,bounds);
        }
        boolean town(boolean timer)throws Exception{return frame(Observation.Screen.TOWN,"synthetic_black.png",timer);}
        boolean arena(String fixture)throws Exception{return frame(Observation.Screen.UNKNOWN,fixture,false);}
        void until(long n){Handler.runUntil(n+clockOffset);}
        void release(long n){until(n);service.complete();until(n);}
        /** Deliver Android callbacks at each gesture's own nominal UP deadline. */
        void liveUntil(long n){
            long end=n+clockOffset;
            while(SystemClock.uptimeMillis()<end){
                long at=Math.min(end,SystemClock.uptimeMillis()+5);Handler.runUntil(at);
                if(service.inFlight){
                    long finish=service.acceptedTimes.get(service.acceptedTimes.size()-1);
                    long duration=0;for(GestureDescription.StrokeDescription stroke:service.last.strokes)duration=Math.max(duration,stroke.start+stroke.duration);
                    if(at>=finish+duration){service.complete();Handler.runUntil(at);}
                }
            }
        }
        /** Real START setup; later assertions count input after its menu gesture. */
        void started()throws Exception{
            long now=SystemClock.uptimeMillis();town(true);arena("team_start_v018/team_android.png");
            Handler.runUntil(now+menuDelay);Handler.runUntil(now+menuDelay+35);
            service.complete();Handler.runUntil(now+menuDelay+35);
            arena("loading_027.jpg");Handler.runUntil(now+menuDelay+35);
            check(service.last.strokes.size()==2,"combat fixture requires completed own START plus positive black loading");
            clockOffset+=menuDelay+35;
            service.attempts--; // Exclude the setup START from this scenario's observed window.
        }
        void close(){bridge.close();}
    }
    private static void pair(World w,int expected,String label){
        check(w.service.attempts==expected,label+" dispatch count");
        check(w.service.last.strokes.size()==2,label+" independent goddess and block strokes");
        check(w.service.last.strokes.get(0).start==0&&w.service.last.strokes.get(1).start==60,label+" independent timing");
    }
    private static void oneIn(World w,float left,float top,float right,float bottom,String label){
        GestureDescription g=w.service.last;
        check(g.strokes.size()==1,label+" is a single ordinary menu input");
        float x=g.strokes.get(0).path.x,y=g.strokes.get(0).path.y;
        check(x>=left&&x<right&&y>=top&&y<bottom,label+" stays inside verified target");
    }
    private static void acceptsAnyStartTransition()throws Exception{
        World fight=new World(200);fight.town(true);fight.arena("loading_start_v216/team_actual.jpg");fight.until(10200);fight.release(10235);
        fight.until(10250);fight.arena("battle_035.jpg");fight.until(10250);
        pair(fight,2,"missed black loading must still start A/B when own START changes to a battle screen");fight.close();
        World unknown=new World(200);unknown.town(true);unknown.arena("loading_start_v216/team_actual.jpg");unknown.until(10200);unknown.release(10235);
        unknown.until(10250);unknown.arena("synthetic_black.png");unknown.until(10250);
        pair(unknown,2,"own START screen transition does not require LOADING/BATTLE recognition");unknown.close();
    }
    private static void transitionIgnoresLocalNoise()throws Exception{
        World idle=new World(200);idle.town(true);idle.arena("loading_start_v216/team_actual.jpg");idle.until(10200);idle.release(10235);
        idle.animateHeroes=true;idle.pressStart=true;idle.until(10250);idle.arena("loading_start_v216/team_actual.jpg");idle.until(10250);
        check(idle.service.attempts==1,"hero animation and START pressed color are not a game screen transition");
        idle.animateHeroes=false;idle.pressStart=false;idle.until(10270);idle.arena("team_050.jpg");idle.until(10270);
        check(idle.service.attempts==1,"another held-out TEAM image with changed hero art remains pre-transition");idle.close();
        World panel=new World(200);panel.service.panel.visibility=0;panel.service.panel.x=550;panel.service.panel.y=0;panel.service.panel.width=250;panel.service.panel.height=65;panel.paintOverlay=true;
        panel.town(true);panel.arena("loading_start_v216/team_actual.jpg");panel.until(10200);panel.release(10235);
        oneIn(panel,879,478,901,496,"overlay fixture has a real delivered START");
        panel.service.panel.x=520;panel.service.panel.y=450;panel.until(10250);panel.arena("loading_start_v216/team_actual.jpg");panel.until(10250);
        check(panel.service.attempts==1,"moving the floating panel alone cannot start A/B");panel.close();
    }
    private static void adoptsManualDuelWithoutTimer()throws Exception{
        for(Observation.Screen host:new Observation.Screen[]{Observation.Screen.UNKNOWN,Observation.Screen.TOWN,Observation.Screen.SHOP,Observation.Screen.BUY,Observation.Screen.COMBAT}){
            World direct=new World(200);direct.service.controller.waiting=false;
            check(direct.frame(host,"entry_9_045.jpg",false),"manual ENTRY owns frame regardless farm phase "+host);
            direct.until(10450);direct.frame(host,"entry_9_045.jpg",false);direct.until(10650);
            oneIn(direct,808,458,832,478,"manual ENTRY proceeds without timer "+host);direct.close();
        }
    }
    private static void manualDuelRouteResets()throws Exception{
        World team=new World(200);team.service.controller.waiting=false;
        check(team.frame(Observation.Screen.SHOP,"loading_start_v216/team_actual.jpg",false),"explicit manual TEAM outranks a stale SHOP host phase");team.until(10200);
        oneIn(team,879,478,901,496,"direct manual TEAM starts from its current screen");team.release(10235);
        team.until(10250);team.arena("battle_035.jpg");team.until(10250);pair(team,2,"direct manual TEAM can start input after its own screen transition");team.close();
        World opponent=new World(200);opponent.service.controller.waiting=false;
        check(opponent.arena("opponent_010.jpg"),"direct opponent adopts without merchant wait");opponent.until(10200);
        oneIn(opponent,808,458,832,478,"direct opponent chooses READY instead of reopening portals");opponent.close();
        World off=new World(200);off.service.enabled=false;off.service.controller.waiting=false;
        check(!off.arena("entry_9_045.jpg"),"OFF does not adopt a direct duel ENTRY");off.until(10500);check(off.service.attempts==0,"OFF manual ENTRY sends no input");off.close();
        World stopped=new World(200);stopped.service.gate.running=false;
        check(!stopped.arena("entry_9_045.jpg"),"global stopped automation does not start from a manually opened duel");stopped.close();
        World stale=new World(200);stale.service.controller.waiting=false;
        check(!stale.arena("main_001.jpg"),"normal portals before timer wait remain with the farm");stale.until(10500);
        check(!stale.frameAt(Observation.Screen.UNKNOWN,"entry_9_045.jpg",false,10000),"old ENTRY frame cannot take manual ownership");
        stale.until(10510);check(stale.arena("entry_9_045.jpg"),"a fresh actual ENTRY can take ownership after the stale one");stale.close();
        World returning=new World(800);returning.service.controller.waiting=false;returning.arena("synthetic_entry_0.png");returning.until(10450);returning.arena("synthetic_entry_0.png");returning.until(10500);returning.arena("synthetic_entry_0.png");returning.until(11250);
        oneIn(returning,902,64,912,76,"ordinary repeated zero ENTRY preserves its pending close");returning.release(11285);
        returning.until(11300);returning.arena("mode_002.jpg");returning.until(11350);returning.arena("entry_9_045.jpg");returning.until(11800);returning.arena("entry_9_045.jpg");returning.until(12600);
        oneIn(returning,808,458,832,478,"fresh forward manual ENTRY overrides a stale return route");
        check(menus(returning)==2,"manual forward route cancels obsolete mode-close input");returning.close();
        World pending=new World(200);pending.town(true);pending.arena("loading_start_v216/team_actual.jpg");pending.until(10200);pending.release(10235);
        pending.until(10300);pending.arena("entry_9_045.jpg");pending.until(10300);
        check(pending.service.attempts==1,"first explicit ENTRY re-entry does not arm A/B as a screen transition");
        pending.until(10400);pending.frameAt(Observation.Screen.UNKNOWN,"entry_9_045.jpg",false,10300);pending.until(10400);
        check(pending.service.attempts==1,"duplicated manual ENTRY cannot bypass its independent-confirmation hold");
        pending.until(10750);pending.arena("entry_9_045.jpg");pending.until(11100);pending.arena("entry_9_045.jpg");pending.until(11300);
        oneIn(pending,808,458,832,478,"stable manual ENTRY replaces an old START wait with its admission route");check(menus(pending)==2,"manual ENTRY does not replay START or the merchant route");pending.close();
    }
    private static void manualEntryHoldSurvivesOverlay()throws Exception{
        World hold=new World(200);hold.town(true);hold.arena("loading_start_v216/team_actual.jpg");hold.until(10200);hold.release(10235);
        hold.service.panel.visibility=0;hold.service.panel.x=940;hold.service.panel.y=380;hold.service.panel.width=200;hold.service.panel.height=100;
        hold.until(10300);hold.arena("entry_9_045.jpg");hold.until(10350);hold.arena("entry_9_045.jpg");hold.until(10550);
        check(hold.service.attempts==1,"temporary A/B obstruction cannot erase logical START or bypass450ms manual ENTRY proof");
        hold.until(10750);hold.arena("entry_9_045.jpg");hold.until(11100);hold.arena("entry_9_045.jpg");hold.until(11300);
        oneIn(hold,808,458,832,478,"manual ENTRY proceeds only after independent confirmation even with A/B covered");
        check(menus(hold)==2,"temporary obstruction never spends another ticket before manual route adoption");hold.close();
    }
    private static void stalePublishedStartDoesNotBlockManualEntry()throws Exception{
        World race=new World(200);race.town(true);race.arena("loading_start_v216/team_actual.jpg");race.until(10200);
        Field pending=PopoDuelBridge.class.getDeclaredField("pendingStart");pending.setAccessible(true);Object old=pending.get(race.bridge);
        check(old!=null,"race fixture begins with an actually accepted START");
        java.lang.reflect.Method adopt=PopoDuelBridge.class.getDeclaredMethod("adoptManualDuel",boolean.class);adopt.setAccessible(true);adopt.invoke(race.bridge,true);
        // Recreate the proven cross-thread publication seam: acceptedStart had
        // passed its old guard, then publishes after main's manual takeover.
        pending.set(race.bridge,old);race.service.completeWithoutCallback();
        race.until(10300);race.arena("entry_9_045.jpg");race.until(10750);race.arena("entry_9_045.jpg");race.until(10950);
        oneIn(race,808,458,832,478,"an invalid late START pointer cannot swallow the newly adopted ENTRY route");
        check(menus(race)==2,"new ENTRY reaches exactly one admission after the obsolete START");
        for(GestureDescription gesture:race.service.gestures)check(gesture.strokes.size()==1,"obsolete START cannot authorize any A/B after manual takeover");race.close();
    }
    private static void startWaitsForBlackLoading()throws Exception{
        World fight=new World(200);fight.town(true);fight.arena("loading_start_v216/team_actual.jpg");fight.until(10200);fight.release(10235);
        check(fight.service.attempts==1,"successful START release in real TEAM must not send goddess/block before black loading");
        fight.until(10240);fight.arena("loading_start_v216/team_actual.jpg");fight.until(10240);
        check(fight.service.attempts==1,"still-visible real TEAM must retain zero A/B");
        fight.until(10250);fight.arena("loading_027.jpg");fight.until(10250);
        pair(fight,2,"fresh own-START black loading starts A/B immediately");fight.close();
    }
    private static int menus(World w){int n=0;for(GestureDescription g:w.service.gestures)if(g.strokes.size()==1)n++;return n;}
    private static void loadingBeforeStartRelease()throws Exception{
        World fight=new World(200);fight.town(true);fight.arena("loading_start_v216/team_actual.jpg");fight.until(10200);
        fight.until(10210);fight.arena("loading_027.jpg");fight.until(10210);
        check(fight.service.attempts==1,"positive loading during START still waits for the START UP");
        fight.release(10235);pair(fight,2,"buffered scoped loading starts A/B exactly after own START UP");
        check(fight.service.attemptTimes.get(1)==10235,"buffered loading adds no polling or fixed delay after UP");
        check(fight.service.overlapCancellations==0,"loading-before-UP never cancels or overlaps START");fight.close();
    }
    private static void loadingRequiresOwnFreshStart()throws Exception{
        World equal=new World(200);equal.town(true);equal.arena("loading_start_v216/team_actual.jpg");equal.until(10200);equal.release(10235);
        equal.until(10240);equal.frameAt(Observation.Screen.UNKNOWN,"loading_027.jpg",false,10200);equal.until(10240);
        check(equal.service.attempts==1,"same-millisecond loading timestamp cannot prove capture after START dispatch");
        equal.until(10250);equal.arena("loading_027.jpg");equal.until(10250);pair(equal,2,"strictly later loading capture arms the completed own START");equal.close();
        for(String fixture:new String[]{"loading_027.jpg","battle_035.jpg","synthetic_black.png"}){
            World alone=new World(200);alone.town(true);alone.arena(fixture);alone.until(10500);
            check(alone.service.attempts==0,"no own START means no A/B on "+fixture);alone.close();
        }
        World fight=new World(200);fight.town(true);fight.arena("loading_start_v216/team_actual.jpg");fight.until(10200);fight.release(10235);
        check(fight.service.scheduled==350,"pending loading uses screenshot-safe350ms polling independently from120ms A/B");
        fight.until(10250);fight.frameAt(Observation.Screen.UNKNOWN,"loading_027.jpg",false,10199);fight.until(10250);
        check(fight.service.attempts==1,"loading captured before actual START dispatch cannot arm it");
        fight.until(12050);fight.frameAt(Observation.Screen.UNKNOWN,"loading_027.jpg",false,10210);fight.until(12050);
        check(fight.service.attempts==1,"stale loading capture cannot arm a completed START");
        fight.until(12060);fight.arena("loading_027.jpg");fight.until(12060);pair(fight,2,"fresh loading resumes pending own START despite prior capture gaps");fight.close();
        World queued=new World(800);queued.town(true);queued.arena("loading_start_v216/team_actual.jpg");queued.until(10100);queued.arena("loading_027.jpg");queued.until(11000);
        check(queued.service.attempts==0,"loading before an unsent START cannot arm or dispatch that obsolete menu");queued.close();
    }
    private static void loadingDuringUndispatchedRetry()throws Exception{
        World fight=new World(200);fight.town(true);fight.arena("loading_start_v216/team_actual.jpg");fight.until(10200);fight.release(10235);
        fight.until(12200);fight.arena("loading_start_v216/team_actual.jpg");fight.until(12200);
        fight.until(12250);fight.arena("loading_027.jpg");fight.until(12250);
        pair(fight,2,"loading during an unsent retry still belongs to the completed first START");
        check(fight.service.attemptTimes.get(1)==12250,"pending retry cannot delay first A/B after loading");
        fight.until(12400);check(menus(fight)==1,"loading cancels the obsolete queued retry instead of issuing another START");fight.close();
        World late=new World(800);late.town(true);late.arena("loading_start_v216/team_actual.jpg");late.until(10800);
        late.until(12200);late.arena("loading_start_v216/team_actual.jpg");late.until(12200);
        late.until(12240);late.arena("loading_027.jpg");late.until(12240);
        check(late.service.attempts==1,"accepted first START remains in flight while a retry cannot queue over it");
        late.release(12250);pair(late,2,"late successful first START release retains its loading across a refused retry");
        check(late.service.overlapCancellations==0,"refused retry never overlaps the first START");late.close();
    }
    private static void loadingSurvivesLostStartCallback()throws Exception{
        World missing=new World(200);missing.town(true);missing.arena("loading_start_v216/team_actual.jpg");missing.until(10200);
        missing.until(10210);missing.arena("loading_027.jpg");missing.until(10210);
        check(missing.service.attempts==1,"loading intent cannot overlap the still-delivering START gesture");
        missing.until(10235);missing.service.completeWithoutCallback();missing.until(11699);
        check(missing.service.attempts==1,"missing callback keeps actual A/B serialized until the existing watchdog");
        missing.until(11700);pair(missing,2,"positive loading plus missing START callback autonomously begins A/B at watchdog");
        check(missing.service.overlapCancellations==0,"lost callback after native UP never overlaps physical START");
        int count=missing.service.attempts;missing.service.callbacks.get(0).onCompleted(missing.service.gestures.get(0));missing.until(11700);
        check(missing.service.attempts==count,"late START callback after watchdog cannot duplicate A/B");missing.close();
        World noLoading=new World(200);noLoading.town(true);noLoading.arena("loading_start_v216/team_actual.jpg");noLoading.until(10200);
        noLoading.until(10235);noLoading.service.completeWithoutCallback();noLoading.until(12000);
        check(noLoading.service.attempts==1,"missing START callback without positive black loading never starts A/B");noLoading.close();
        World cancelled=new World(200);cancelled.town(true);cancelled.arena("loading_start_v216/team_actual.jpg");cancelled.until(10200);
        cancelled.until(10210);cancelled.arena("loading_027.jpg");cancelled.until(10210);
        cancelled.until(10235);cancelled.service.cancel();cancelled.until(10254);
        check(cancelled.service.attempts==1,"cancel callback keeps existing20ms retry spacing before first A/B");
        cancelled.until(10255);pair(cancelled,2,"accepted START cancellation after positive loading still makes autonomous progress");
        check(cancelled.service.overlapCancellations==0,"cancel callback drains START before A/B");cancelled.close();
    }
    private static void pendingLoadingSafety()throws Exception{
        for(String reason:new String[]{"quiz","foreign","geometry","screen","lock","stop","restart","result"}){
            World fight=new World(200);fight.town(true);fight.arena("loading_start_v216/team_actual.jpg");fight.until(10200);fight.release(10235);
            fight.until(10240);
            if(reason.equals("quiz"))fight.bridge.pauseForQuiz();
            if(reason.equals("foreign")){fight.service.windows.clear();fight.service.windows.add(new AccessibilityWindowInfo(1,"browser"));fight.bridge.onAccessibilityEvent(new AccessibilityEvent(32));fight.until(10240);}
            if(reason.equals("geometry")){fight.service.gameBounds=new Rect(10,0,1160,540);fight.bridge.onAccessibilityEvent(new AccessibilityEvent(AccessibilityEvent.TYPE_WINDOWS_CHANGED));fight.until(10240);}
            if(reason.equals("screen")){fight.service.power.interactive=false;fight.bridge.onUnavailable();}
            if(reason.equals("lock")){fight.service.lock.locked=true;fight.bridge.onUnavailable();}
            if(reason.equals("stop"))fight.service.gate.running=false;
            if(reason.equals("restart")){fight.service.gate.generation++;fight.bridge.reset();}
            if(reason.equals("result")){fight.arena("result_044.jpg");fight.until(10240);}
            fight.service.callbacks.get(0).onCompleted(fight.service.gestures.get(0));fight.until(10245);
            fight.service.power.interactive=true;fight.service.lock.locked=false;
            fight.service.windows.clear();fight.service.windows.add(new AccessibilityWindowInfo(1,"game"));fight.bridge.onAccessibilityEvent(new AccessibilityEvent(32));fight.until(10250);
            if(reason.equals("geometry"))fight.bounds=new Rect(fight.service.gameBounds);
            fight.until(10300);fight.arena("loading_027.jpg");fight.until(10300);
            check(fight.service.attempts==1,"revoked completed START cannot gain A/B from later loading after "+reason);fight.close();
        }
    }
    private static void ignoredDeliveredStart()throws Exception{
        World fight=new World(200);fight.town(true);fight.arena("loading_start_v216/team_actual.jpg");fight.until(10200);fight.release(10235);
        check(fight.service.attempts==1,"ignored START in real TEAM sends zero A/B");fight.service.enabled=false;
        for(int i=0;i<5;i++){
            long at=12500+i*2600;fight.until(at);fight.arena("loading_start_v216/team_actual.jpg");fight.until(at+199);
            check(menus(fight)==i+1,"ordinary START retry retains minimum200ms delay "+i);
            fight.until(at+200);oneIn(fight,879,478,901,496,"ignored START ordinary retry "+i);fight.release(at+235);
            check(fight.service.attempts==i+2,"paid admitted TEAM retries START indefinitely after OFF with zero A/B "+i);
        }
        check(fight.service.overlapCancellations==0,"ignored START retry never overlaps a delivered menu");
        fight.until(23200);fight.arena("loading_027.jpg");fight.until(23200);pair(fight,7,"last successful ordinary retry can then arm from black loading");fight.close();
    }
    /** A/B begins on positive black loading, then ignores all later capture timing. */
    private static void immediateStart()throws Exception{
        World fight=new World(200);fight.town(true);fight.arena("team_start_v018/team_android.png");fight.until(10199);
        check(fight.service.attempts==0,"START retains its ordinary200ms menu delay");fight.until(10200);oneIn(fight,879,478,901,496,"ordinary START");
        fight.release(10235);check(fight.service.attempts==1,"successful START UP alone never starts A/B");
        fight.until(10240);fight.arena("loading_027.jpg");fight.until(10240);pair(fight,2,"black loading immediately starts A/B");
        check(fight.service.attemptTimes.get(1)==10240,"first pair adds no menu delay after loading confirmation");
        for(int i=0;i<20;i++){fight.release(10335+i*120);fight.until(10360+i*120);pair(fight,i+3,"no screenshots for over1.8seconds keeps fixed input cadence");}
        fight.until(12700);fight.arena("team_start_v018/team_android.png");fight.until(12700);
        check(fight.service.last.strokes.size()==2,"post-loading false TEAM never queues a repeated START");fight.close();
    }
    private static void startCompletionTransitions()throws Exception{
        for(String fixture:new String[]{"synthetic_black.png","loading_027.jpg","battle_035.jpg","team_start_v018/team_android.png"}){
            World fight=new World(200);fight.town(true);fight.arena("team_start_v018/team_android.png");fight.until(10200);
            fight.until(10210);fight.arena(fixture);fight.bridge.onUnavailable();fight.release(10235);
            if(!fixture.equals("team_start_v018/team_android.png"))pair(fight,2,"fresh source-screen departure buffered through capture outage starts after UP "+fixture);
            else check(fight.service.attempts==1,"unchanged TEAM after START remains idle");
            fight.close();
        }
        World same=new World(200);same.town(true);same.arena("team_start_v018/team_android.png");same.until(10200);
        same.until(10210);AccessibilityEvent changed=new AccessibilityEvent(AccessibilityEvent.TYPE_WINDOWS_CHANGED);changed.changes=AccessibilityEvent.WINDOWS_CHANGE_BOUNDS;
        same.bridge.onAccessibilityEvent(changed);same.release(10235);check(same.service.attempts==1,"same-geometry event does not replace missing loading proof");
        same.until(10250);same.arena("loading_027.jpg");same.until(10250);pair(same,2,"fresh loading after same-bounds event arms normally");same.close();
    }
    private static void failedStartCompletion()throws Exception{
        for(int kind=0;kind<3;kind++){
            World fight=new World(200);fight.town(true);fight.arena("team_start_v018/team_android.png");
            if(kind==0)fight.service.accepts=false;
            fight.until(10200);if(kind==1){fight.until(10235);fight.service.cancel();fight.until(10235);}
            fight.until(12100);fight.arena("loading_027.jpg");fight.until(12100);
            if(kind!=0){fight.service.callbacks.get(0).onCompleted(fight.service.gestures.get(0));fight.until(12110);}
            if(kind==0)check(fight.service.attempts==1,"rejected START cannot arm even when a later loading frame appears");
            else pair(fight,2,"accepted cancelled/missing callback START can arm from later positive loading kind="+kind);
            fight.close();
        }
    }
    private static void startCompletionSafety()throws Exception{
        for(String reason:new String[]{"quiz","foreign","geometry","screen","lock","stop","restart"}){
            World fight=new World(200);fight.town(true);fight.arena("team_start_v018/team_android.png");fight.until(10200);
            fight.until(10210);
            if(reason.equals("quiz"))fight.bridge.pauseForQuiz();
            if(reason.equals("foreign")){fight.service.windows.clear();fight.service.windows.add(new AccessibilityWindowInfo(1,"browser"));fight.bridge.onAccessibilityEvent(new AccessibilityEvent(32));}
            if(reason.equals("geometry")){fight.service.gameBounds=new Rect(10,0,1160,540);fight.bridge.onAccessibilityEvent(new AccessibilityEvent(AccessibilityEvent.TYPE_WINDOWS_CHANGED));}
            if(reason.equals("screen")){fight.service.power.interactive=false;fight.bridge.onUnavailable();}
            if(reason.equals("lock")){fight.service.lock.locked=true;fight.bridge.onUnavailable();}
            if(reason.equals("stop"))fight.service.gate.running=false;
            if(reason.equals("restart")){fight.service.gate.generation++;fight.bridge.reset();}
            fight.release(10235);check(fight.service.attempts==1,reason+" before START completion prevents the first A/B pair");
            // An old success callback cannot create retained combat intent.
            fight.service.callbacks.get(0).onCompleted(fight.service.gestures.get(0));fight.until(10240);
            fight.service.power.interactive=true;fight.service.lock.locked=false;
            fight.service.windows.clear();fight.service.windows.add(new AccessibilityWindowInfo(1,"game"));
            fight.bridge.onAccessibilityEvent(new AccessibilityEvent(32));fight.until(10250);
            if(reason.equals("geometry"))fight.bounds=new Rect(fight.service.gameBounds);
            fight.until(10260);fight.arena("synthetic_black.png");fight.until(10261);fight.arena("loading_027.jpg");fight.until(10261);
            check(fight.service.attempts==1,reason+" recovery without a completed START cannot resurrect input");fight.close();
        }
    }
    private static void resultBeforeStartCompletion()throws Exception{
        for(String fixture:new String[]{"result_044.jpg","result_empty_v017/empty.png"}){
            World fight=new World(200);fight.town(true);fight.arena("team_start_v018/team_android.png");fight.until(10200);
            fight.until(10210);fight.arena(fixture);fight.release(10235);
            check(fight.service.attempts==1,"positive result before START callback fences A/B "+fixture);
            fight.until(10250);fight.arena("loading_027.jpg");fight.until(10410);
            check(fight.service.attempts==2,"late LOADING preserves the pending result menu "+fixture);
            oneIn(fight,fixture.equals("result_044.jpg")?679:468,fixture.equals("result_044.jpg")?448:442,
                fixture.equals("result_044.jpg")?704:492,fixture.equals("result_044.jpg")?466:462,"fenced result menu");
            fight.service.callbacks.get(0).onCompleted(fight.service.gestures.get(0));fight.until(10410);
            check(fight.service.attempts==2,"late callback cannot replace the result menu "+fixture);fight.release(10445);
            if(fixture.equals("result_044.jpg")){
                fight.until(10500);fight.arena("team_start_v018/team_android.png");fight.until(10700);fight.release(10735);
                fight.arena("loading_027.jpg");fight.until(10735);pair(fight,4,"new bout needs its own completed START and loading");
                fight.service.callbacks.get(0).onCompleted(fight.service.gestures.get(0));fight.until(10735);
                pair(fight,4,"old START callback cannot create another clock in the new bout");
            }
            fight.close();
        }
    }
    private static void retainedStartResume()throws Exception{
        World quiz=new World(200);quiz.started();quiz.until(10010);quiz.bridge.pauseForQuiz();quiz.release(10095);
        quiz.until(10100);quiz.arena("synthetic_black.png");quiz.until(10100);
        pair(quiz,2,"fresh safe UNKNOWN resumes completed START after quiz without battle recognition");quiz.close();

        World foreign=new World(200);foreign.started();foreign.until(10010);
        foreign.service.windows.clear();foreign.service.windows.add(new AccessibilityWindowInfo(1,"browser"));foreign.bridge.onAccessibilityEvent(new AccessibilityEvent(32));foreign.until(10010);
        foreign.release(10095);check(foreign.service.attempts==1,"verified foreign app pauses retained START");
        foreign.until(10100);foreign.service.windows.clear();foreign.service.windows.add(new AccessibilityWindowInfo(1,"game"));foreign.bridge.onAccessibilityEvent(new AccessibilityEvent(32));foreign.until(10100);
        pair(foreign,2,"verified game return resumes retained START without another screenshot");foreign.close();
    }
    private static void offRaces()throws Exception{
        World town=new World(800);check(town.town(true),"timer town is initially owned");town.until(10400);
        town.service.enabled=false;town.until(10800);
        check(town.service.attempts==0,"OFF after town departure queued cancels it without another frame");town.close();
        World entry=new World(800);entry.town(true);entry.until(10001);entry.arena("entry_6_user_4793.png");entry.until(10450);
        entry.arena("entry_6_user_4793.png");entry.until(10800);entry.service.enabled=false;entry.until(11250);
        check(entry.service.attempts==0,"OFF after ENTER queued prevents ticket spending without another frame");entry.close();
    }
    private static void overlappingTown()throws Exception{
        World result=new World(200);result.started();result.until(10000);
        result.until(10010);
        check(result.frame(Observation.Screen.TOWN,"result_044.jpg",true),"duel result over a town-like background must retain duel ownership");
        result.until(10210);oneIn(result,679,448,704,466,"overlapping normal result keeps NEXT without yielding farm");result.close();
        World entry=new World(200);entry.town(true);entry.until(10001);entry.frame(Observation.Screen.TOWN,"synthetic_entry_0.png",true);entry.until(10450);
        check(entry.frame(Observation.Screen.TOWN,"synthetic_entry_0.png",true),"duel entry over a town-like background must retain duel ownership");
        entry.until(10650);check(entry.service.attempts==1,"overlapping zero entry closes after binary confirmation");
        oneIn(entry,902,64,912,76,"overlapping entry cannot use the hidden town-start point");entry.close();
    }
    private static void restartedSession()throws Exception{
        World restart=new World(200);restart.started();restart.until(10000);pair(restart,1,"first run START");
        restart.until(10010);restart.service.gate.generation++;restart.bridge.reset();
        restart.started();restart.until(10010);
        pair(restart,2,"same-size restarted run loading must restore gate geometry");restart.close();
    }
    private static void timerDisappears()throws Exception{
        World missing=new World(800);missing.town(true);missing.until(10400);
        check(missing.town(false),"scrolling the timer offscreen before departure retains duel ownership");missing.until(10800);
        check(missing.bridge.active()&&missing.service.attempts==1,"timer visibility cannot cancel an eligible queued departure");missing.close();
        World rejected=new World(200);rejected.service.accepts=false;rejected.town(true);rejected.until(10200);
        rejected.until(10300);check(rejected.town(false),"timer loss after rejected departure keeps the handoff");
        rejected.until(12200);check(rejected.town(false),"fresh timer-hidden town retries a rejected portal click");
        rejected.until(12400);check(rejected.service.attempts==2,"rejected departure retries without requiring the timer to reappear");rejected.close();
    }
    private static void initialScrolledHandoff()throws Exception{
        World town=new World(800);
        check(town.town(false),"finished shop's waiting latch admits town after user already scrolled the timer away");
        town.until(10800);check(town.service.attempts==1,"initial timer-hidden town still dispatches its verified portal target");town.close();
        String[] menus={"main_001.jpg","mode_002.jpg","entry_6_user_4793.png"};
        for(String menu:menus){
            World moved=new World(200);
            check(moved.arena(menu),"finished shop's waiting latch adopts manually reached duel menu "+menu);
            check(moved.bridge.active(),"adopted menu retains duel ownership "+menu);moved.close();
            World early=new World(200);early.service.controller.waiting=false;
            check(early.arena(menu)==menu.startsWith("entry_"),"only explicit duel ENTRY overrides an unfinished farm phase "+menu);early.close();
            World off=new World(200);off.service.enabled=false;
            check(!off.arena(menu),"OFF never adopts a manually reached duel menu "+menu);off.close();
        }
        World shop=new World(200);
        check(!shop.frame(Observation.Screen.SHOP,"synthetic_black.png",false),"waiting latch never swallows the shop frame that Popo must close");
        check(!shop.frame(Observation.Screen.SHOP,"main_001.jpg",false),"unowned shop remains with Popo even if arena vision sees a background menu");shop.close();
    }
    private static void townDuringHandoff()throws Exception{
        World moved=new World(800);moved.town(true);moved.until(10100);moved.arena("main_001.jpg");
        moved.until(10200);check(moved.town(false),"town-looking portal transition after MAIN never resumes Popo searching");
        check(moved.bridge.active(),"unrecognized town overlay retains accepted duel ownership");
        moved.until(10900);check(moved.service.attempts==0,"ambiguous town transition does not replay a farm or portal click");
        moved.until(11000);moved.arena("mode_002.jpg");moved.until(11800);
        check(moved.service.attempts==1,"fresh recognized duel UI resumes navigation after ambiguous town capture");
        oneIn(moved,303,270,327,294,"recognized mode navigation after town-like transition");moved.close();
    }
    private static void townDepartureSourceChanges()throws Exception{
        World moved=new World(800);moved.town(true);moved.until(10400);
        moved.townStart=new Observation.Point(710,300);moved.town(true);moved.until(10800);
        check(moved.service.attempts==0,"fresh moved townStart fences the old delayed portal target");
        moved.until(11200);check(moved.service.attempts==1,"moved townStart receives a new ordinary randomized delay");
        oneIn(moved,1077,451,1087,462,"fresh shifted portal target");moved.close();
        World missing=new World(800);missing.town(true);missing.until(10400);missing.townStart=null;
        check(missing.town(true),"missing portal anchor holds duel ownership for a fresh view");missing.until(10800);
        check(missing.service.attempts==0,"missing fresh townStart cancels the stale portal target");
        missing.until(10900);missing.townStart=new Observation.Point(700,310);missing.town(false);missing.until(11700);
        check(missing.service.attempts==1,"reappearing portal anchor can resume without timer visibility");missing.close();
        World unknown=new World(800);unknown.town(true);unknown.until(10400);unknown.arena("synthetic_black.png");unknown.until(10800);
        check(unknown.service.attempts==0,"leaving the verified town view invalidates its delayed portal target");
        check(unknown.bridge.active(),"unknown transition retains the handoff while waiting for real duel UI");unknown.close();
    }
    private static void manualBackToTown()throws Exception{
        World back=new World(200);back.town(true);back.arena("main_001.jpg");back.until(10100);
        check(back.town(false),"first actual-town capture after manual Back stays owned");
        back.until(10550);back.frameAt(Observation.Screen.TOWN,"synthetic_black.png",false,10100);back.until(10750);
        check(back.service.attempts==0,"repeated screenshot timestamp cannot confirm a return to town");
        back.until(10800);back.town(false);back.until(11000);
        check(back.service.attempts==1,"two independent stable town captures recover the pre-admission portal departure");
        oneIn(back,985,480,997,493,"verified manual-Back town recovery");back.close();

        World reset=new World(200);reset.town(true);reset.arena("main_001.jpg");reset.until(10100);reset.town(false);
        reset.until(10550);reset.townStart=null;reset.town(false);
        reset.until(10600);reset.townStart=new Observation.Point(650,320);reset.town(false);
        reset.until(11049);reset.town(false);reset.until(11050);
        check(reset.service.attempts==0,"missing anchor resets recovery confirmation and449ms cannot confirm it");
        reset.town(false);reset.until(11250);check(reset.service.attempts==1,"fresh stable anchor recovers only after a new450ms interval");reset.close();

        World moved=new World(200);moved.town(true);moved.arena("main_001.jpg");moved.until(10100);moved.town(false);
        moved.until(10550);moved.townStart=new Observation.Point(700,310);moved.town(false);moved.until(10999);moved.town(false);
        moved.until(11000);check(moved.service.attempts==0,"changed anchor resets actual-town recovery evidence");
        moved.town(false);moved.until(11200);check(moved.service.attempts==1,"two stable captures of the changed anchor recover navigation");
        oneIn(moved,1061,467,1072,477,"changed anchor recovery uses the new portal source");moved.close();

        World stale=new World(200);stale.town(true);stale.arena("main_001.jpg");stale.until(10100);stale.town(false);
        stale.until(12000);stale.frameAt(Observation.Screen.TOWN,"synthetic_black.png",false,10100);
        stale.until(12010);stale.town(false);stale.until(12210);
        check(stale.service.attempts==0,"expired screenshot discards prior actual-town recovery evidence");
        stale.until(12460);stale.town(false);stale.until(12660);
        check(stale.service.attempts==1,"recovery resumes only after two fresh post-expiry town captures");stale.close();

        World gap=new World(200);gap.town(true);gap.arena("main_001.jpg");gap.until(10100);gap.town(false);
        gap.until(10550);gap.arena("synthetic_black.png");gap.until(10600);gap.town(false);gap.until(10800);
        check(gap.service.attempts==0,"non-town unknown transition resets actual-town recovery evidence");gap.close();

        World quiz=new World(200);quiz.town(true);quiz.arena("main_001.jpg");quiz.until(10100);quiz.town(false);
        quiz.until(10550);quiz.bridge.pauseForQuiz();quiz.until(10600);quiz.town(false);quiz.until(10800);
        check(quiz.service.attempts==0,"quiz pause resets actual-town recovery evidence");quiz.close();

        World paid=new World(200);paid.town(true);paid.until(10001);paid.arena("entry_6_user_4793.png");paid.until(10450);paid.arena("entry_6_user_4793.png");paid.until(10650);paid.release(10685);
        paid.until(10700);paid.town(false);paid.until(11150);paid.town(false);paid.until(11350);
        check(paid.service.attempts==1&&paid.bridge.active(),"potentially charged admission cannot recover by replaying a town portal");paid.close();
    }
    private static void manualBackSourceOrder(boolean missing)throws Exception{
        World source=new World(200);source.arena("main_001.jpg");source.until(10100);source.town(false);
        source.until(10200);source.townStart=missing?null:new Observation.Point(700,310);source.town(false);
        source.until(10550);source.townStart=new Observation.Point(650,320);
        source.frameAt(Observation.Screen.TOWN,"synthetic_black.png",false,10000);
        source.until(10600);source.town(false);source.until(10800);
        check(source.service.attempts==0,"delayed older anchor cannot seed recovery after a newer "+(missing?"missing":"moved")+" anchor");
        source.until(11050);source.town(false);source.until(11250);
        check(source.service.attempts==1,"two new stable captures recover after source-order rejection");
        oneIn(source,985,480,997,493,"source-order recovery uses the current portal");source.close();
    }
    private static void offAfterIgnoredEntry()throws Exception{
        for(boolean cancel:new boolean[]{true,false}){
            World entry=new World(200);entry.town(true);entry.until(10001);entry.arena("entry_6_user_4793.png");entry.until(10450);
            entry.arena("entry_6_user_4793.png");entry.until(10650);
            check(entry.service.attempts==1,"positive consensus sends one ENTER before OFF");
            entry.until(10685);if(cancel)entry.service.cancel();else entry.service.complete();entry.until(10685);
            entry.service.enabled=false;entry.until(13000);entry.arena("entry_6_user_4793.png");entry.until(13200);
            check(entry.service.attempts==2,"OFF escapes an unchanged positive ENTRY after cancelled or ignored admission");
            oneIn(entry,902,64,912,76,"OFF failed admission closes ENTRY instead of stranding or spending");entry.release(13235);
            entry.until(13300);entry.arena("main_001.jpg");entry.until(13500);oneIn(entry,190,460,210,480,"OFF failed admission returns from main to town");
            entry.release(13535);entry.until(13600);check(!entry.town(true),"OFF failed admission restores original timer wait");entry.close();
        }
        World charged=new World(200);charged.town(true);charged.until(10001);charged.arena("synthetic_entry_1.png");charged.until(10450);charged.arena("synthetic_entry_1.png");charged.until(10650);
        charged.release(10685);charged.service.enabled=false;charged.until(10700);charged.arena("synthetic_entry_0.png");
        charged.until(10900);charged.arena("opponent_010.jpg");charged.until(11100);
        check(charged.service.attempts==2,"OFF after last-ticket charge still prepares already admitted opponent");
        oneIn(charged,808,458,832,478,"last-ticket paid match retains READY");charged.release(11135);
        charged.until(11150);charged.arena("team_start_v018/team_android.png");charged.until(11350);oneIn(charged,879,478,901,496,"OFF paid bout still issues START");
        charged.release(11385);charged.arena("loading_027.jpg");charged.until(11385);pair(charged,4,"OFF never abandons an already paid last-ticket match after START release");charged.close();
    }
    private static void delayedForeground()throws Exception{
        World held=new World(200);held.foreground.auto=false;
        held.started();held.until(10000);pair(held,1,"loading does not await a stalled foreground query");
        check(held.foreground.pending()==1&&held.service.foregroundQueries==0,"foreground Binder query stays on its pending executor");
        held.release(10095);held.until(10120);pair(held,2,"pending foreground query cannot delay the120ms deadline");
        held.until(10130);held.arena("synthetic_black.png");held.release(10215);held.until(10240);pair(held,3,"unknown frame keeps cadence while foreground Binder work is held");
        held.until(10250);held.arena("battle_035.jpg");held.release(10335);held.until(10360);pair(held,4,"first battle keeps cadence while foreground Binder work is held");
        check(held.service.foregroundQueries==0,"capture and input Handlers never execute the held Binder work");held.close();

        World event=new World(200);event.started();event.until(10000);pair(event,1,"loading before delayed stale probe");
        event.foreground.auto=false;event.until(10010);event.service.windows.clear();event.service.windows.add(new AccessibilityWindowInfo(1,"browser"));
        event.bridge.onAccessibilityEvent(new AccessibilityEvent(32));event.foreground.runOne(); // Foreign result awaits its main-Handler commit.
        event.service.windows.clear();event.service.windows.add(new AccessibilityWindowInfo(1,"game"));
        event.bridge.onAccessibilityEvent(new AccessibilityEvent(32)); // New window observation invalidates that result.
        event.until(10010);event.release(10095);event.until(10120);
        pair(event,2,"obsolete foreign result cannot override a newer window observation");
        check(event.foreground.pending()==1,"new observation requests a replacement probe on the worker");event.close();

        World reset=new World(200);reset.started();reset.until(10000);
        reset.foreground.auto=false;reset.until(10010);reset.service.windows.clear();reset.service.windows.add(new AccessibilityWindowInfo(1,"browser"));
        reset.bridge.onAccessibilityEvent(new AccessibilityEvent(32));reset.foreground.runOne();
        reset.service.gate.generation++;reset.bridge.reset();reset.service.windows.clear();reset.service.windows.add(new AccessibilityWindowInfo(1,"game"));
        reset.started();reset.until(10010);
        pair(reset,2,"previous-session foreign probe cannot revoke a newly confirmed loading frame");reset.close();
    }
    private static void changedWindowBounds()throws Exception{
        World resized=new World(200);resized.started();resized.until(10000);pair(resized,1,"loading before window bounds change");
        resized.until(10010);resized.service.gameBounds=new Rect(10,0,1160,540);
        AccessibilityEvent changed=new AccessibilityEvent(AccessibilityEvent.TYPE_WINDOWS_CHANGED);changed.changes=AccessibilityEvent.WINDOWS_CHANGE_BOUNDS;
        resized.bridge.onAccessibilityEvent(changed);resized.release(10095);resized.until(10120);
        check(resized.service.attempts==1,"verified game-window bounds event revokes the old mapping");
        resized.until(10130);resized.arena("loading_027.jpg");resized.until(10130);
        check(resized.service.attempts==1,"a queued old-bounds screenshot cannot rearm loading");
        resized.bounds=new Rect(resized.service.gameBounds);resized.until(10140);resized.arena("synthetic_black.png");resized.until(10140);
        pair(resized,2,"fresh verified UNKNOWN bounds restore retained START without battle recognition");resized.close();
    }
    private static void geometryBeforeProbe()throws Exception{
        World moving=new World(200);moving.started();moving.until(10000);pair(moving,1,"loading before delayed bounds query");moving.release(10095);
        moving.until(10100);moving.foreground.auto=false;moving.service.gameBounds=new Rect(10,0,1160,540);
        AccessibilityEvent changed=new AccessibilityEvent(AccessibilityEvent.TYPE_WINDOWS_CHANGED);changed.changes=AccessibilityEvent.WINDOWS_CHANGE_BOUNDS;
        moving.bridge.onAccessibilityEvent(changed);
        moving.frameAt(Observation.Screen.UNKNOWN,"loading_027.jpg",false,10050);moving.until(10100);
        check(moving.service.attempts==1,"old pre-event LOADING capture cannot rearm while bounds query is pending");
        moving.until(10110);moving.arena("loading_027.jpg");moving.until(10110);
        check(moving.service.attempts==1,"new timestamp with still-unverified old bounds cannot rearm loading");
        moving.foreground.runOne();moving.until(10110);
        check(moving.service.attempts==1,"accepted game-bounds probe alone does not replace a matching fresh frame");
        moving.foreground.runOne();moving.until(10110); // The proven mapping change fences the first probe's old epoch.
        moving.bounds=new Rect(moving.service.gameBounds);moving.frameAt(Observation.Screen.UNKNOWN,"loading_027.jpg",false,10050);moving.until(10110);
        check(moving.service.attempts==1,"matching bounds with an old pre-event timestamp cannot rearm loading");
        moving.frameAt(Observation.Screen.UNKNOWN,"loading_027.jpg",false,10100);moving.until(10110);
        check(moving.service.attempts==1,"matching bounds captured in the event millisecond cannot rearm loading");
        moving.until(10111);moving.arena("synthetic_black.png");moving.until(10111);
        pair(moving,2,"post-event matching fresh UNKNOWN frame resumes retained START");moving.close();

        World physical=new World(200);physical.started();physical.until(10000);pair(physical,1,"loading before physical display size change");physical.release(10095);
        physical.until(10100);physical.foreground.auto=false;physical.service.display.width=1172;physical.service.gameBounds=new Rect(0,0,1172,540);
        physical.bridge.onUnavailable();physical.frameAt(Observation.Screen.UNKNOWN,"loading_027.jpg",false,10050);physical.until(10100);
        check(physical.service.attempts==1,"old full-display capture cannot rearm while changed-size probe is pending");
        physical.until(10110);physical.arena("loading_027.jpg");physical.until(10110);
        check(physical.service.attempts==1,"new timestamp with old full-display pixels cannot rearm");
        physical.foreground.runOne();physical.until(10110);physical.foreground.runOne();physical.until(10110);
        check(physical.service.attempts==1,"new physical-display bounds probe alone cannot resume input");
        physical.bounds=new Rect(physical.service.gameBounds);physical.until(10111);
        physical.frameNativeAt(Observation.Screen.UNKNOWN,"synthetic_black.png",false,10111,1172,540);physical.until(10111);
        pair(physical,2,"post-event native-size capture resumes with the new display mapping");physical.close();
    }
    private static void continuousTickets()throws Exception{
        World chain=new World(200);chain.started();chain.until(10000);pair(chain,1,"first admitted bout");chain.release(10095);
        chain.service.controller.waiting=false; // The original timer can expire while the arena is away from town.
        chain.until(10100);check(chain.arena("result_044.jpg"),"normal result remains owned by the continuous duel run");chain.until(10300);
        check(chain.service.attempts==2,"normal result issues one next-match input");
        oneIn(chain,679,448,704,466,"positive-ticket normal result selects NEXT instead of returning town");chain.release(10335);
        check(chain.bridge.active(),"normal result keeps duel ownership after the original timer expired");
        chain.until(10400);check(chain.arena("entry_6_user_4793.png"),"NEXT enters ticket confirmation directly without a town frame");chain.until(10850);chain.arena("entry_6_user_4793.png");chain.until(11050);
        check(chain.service.attempts==3,"fresh positive consensus admits another bout even if the farm timer is over");oneIn(chain,808,458,832,478,"second bout ENTER");chain.release(11085);
        chain.until(11100);chain.arena("opponent_010.jpg");chain.until(11300);oneIn(chain,808,458,832,478,"second bout READY");chain.release(11335);
        chain.until(11400);chain.arena("team_start_v018/team_android.png");chain.until(11600);oneIn(chain,879,478,901,496,"second bout START");chain.release(11635);
        chain.until(11650);chain.arena("loading_027.jpg");chain.until(11650);pair(chain,6,"second bout starts immediately after its START release");chain.release(11745);
        chain.until(11750);chain.arena("result_044.jpg");chain.until(12000);oneIn(chain,679,448,704,466,"another normal result still selects NEXT");chain.release(12035);
        chain.until(12100);chain.arena("synthetic_entry_1.png");chain.until(12550);chain.arena("synthetic_entry_1.png");chain.until(12750);
        check(chain.service.attempts==8,"last available ticket admits a third bout without a town visit; attempts="+chain.service.attempts+" status="+chain.service.status);oneIn(chain,808,458,832,478,"last-ticket ENTER");chain.release(12785);
        chain.until(12790);chain.arena("opponent_010.jpg");chain.until(12990);oneIn(chain,808,458,832,478,"last-ticket READY");chain.release(13025);
        chain.until(13050);chain.arena("team_start_v018/team_android.png");chain.until(13250);oneIn(chain,879,478,901,496,"last-ticket START");chain.release(13285);
        chain.until(13300);chain.arena("loading_027.jpg");chain.until(13300);pair(chain,11,"last paid bout completes before zero handling");chain.release(13395);
        chain.until(13400);chain.arena("result_empty_v017/empty.png");chain.until(13600);
        check(chain.service.attempts==12,"zero-ticket result finally requests town return");oneIn(chain,468,442,492,462,"zero-ticket result returns town");chain.release(13635);
        chain.until(13650);check(!chain.town(false),"only after ticket exhaustion is the town frame yielded to original timer handling");
        check(!chain.bridge.active(),"zero-ticket town restores farm ownership");chain.close();

        World toggled=new World(800);toggled.started();toggled.until(10000);toggled.release(10095);
        toggled.until(10100);toggled.arena("result_044.jpg");toggled.until(10500);toggled.service.enabled=false;toggled.until(10900);
        check(toggled.service.attempts==1,"OFF cancels a queued NEXT without requiring another captured frame");
        toggled.until(10950);toggled.arena("result_044.jpg");toggled.until(11750);
        check(toggled.service.attempts==2,"OFF at a completed bout replaces the cancelled NEXT with return");oneIn(toggled,468,442,492,462,"OFF after queued NEXT returns town");toggled.close();
    }
    private static void admissionEvidenceAcrossResult()throws Exception{
        World gap=new World(200);gap.town(true);gap.until(10001);gap.arena("entry_6_user_4793.png");gap.until(10450);gap.arena("entry_6_user_4793.png");gap.until(10650);
        check(gap.service.attempts==1,"first paid admission is accepted before a capture gap");gap.release(10685);
        gap.until(10700);gap.arena("result_044.jpg");gap.until(10900);
        check(gap.service.attempts==2,"result after skipped intermediate captures continues to NEXT");oneIn(gap,679,448,704,466,"capture-gap result NEXT");gap.release(10935);
        gap.until(11000);gap.arena("synthetic_entry_5.png");gap.service.enabled=false;
        gap.until(11450);gap.arena("synthetic_entry_5.png");gap.until(11650);
        check(gap.service.attempts==3,"old admission evidence cannot protect a new unentered match after OFF");
        oneIn(gap,902,64,912,76,"OFF after a result capture gap closes the new ENTRY");gap.close();
    }
    private static void admissionAcceptanceRace()throws Exception{
        World moved=new World(200);moved.town(true);moved.until(10001);moved.arena("entry_6_user_4793.png");moved.until(10450);moved.arena("entry_6_user_4793.png");
        moved.service.onDispatch=()->{
            moved.service.onDispatch=null;
            try{moved.arena("result_044.jpg");}catch(Exception e){throw new AssertionError(e);}
        };
        moved.until(10650);check(moved.service.attempts==1,"ENTER is accepted while a newer RESULT frame arrives inside dispatch");moved.release(10685);
        moved.until(10700);moved.arena("synthetic_entry_5.png");moved.service.enabled=false;
        moved.until(11150);moved.arena("synthetic_entry_5.png");moved.until(11350);
        check(moved.service.attempts==2,"late ENTER acceptance cannot restore admission evidence after a newer RESULT");
        oneIn(moved,902,64,912,76,"post-result late acceptance cannot strand a new ENTRY after OFF");moved.close();

        World same=new World(200);same.town(true);same.until(10001);same.arena("synthetic_entry_1.png");same.until(10450);same.arena("synthetic_entry_1.png");
        same.service.onDispatch=()->{same.service.onDispatch=null;same.service.enabled=false;};
        same.until(10650);check(same.service.attempts==1,"ENTER accepts before OFF becomes visible to its callback");same.release(10685);
        same.until(10700);same.arena("synthetic_entry_0.png");same.until(11150);same.arena("synthetic_entry_0.png");
        same.until(11200);same.arena("opponent_010.jpg");same.until(11400);
        check(same.service.attempts==2,"same-scene ENTER accepted during OFF still protects the paid last-ticket match");
        oneIn(same,808,458,832,478,"same-scene accepted admission reaches READY instead of aborting");same.release(11435);
        same.until(11450);same.arena("team_start_v018/team_android.png");same.until(11650);oneIn(same,879,478,901,496,"OFF admission reaches ordinary START");
        same.release(11685);same.arena("loading_027.jpg");same.until(11685);pair(same,4,"OFF during accepted ENTER never abandons an already paid bout after START release");same.close();
    }
    /** A proposed ENTER is not evidence that the game admitted or charged a bout. */
    private static void emptyEntryAfterUndeliveredAdmission()throws Exception{
        for(boolean rejected:new boolean[]{false,true}){
            World empty=new World(200);empty.town(true);empty.until(10001);empty.arena("entry_6_user_4793.png");
            empty.until(10450);empty.arena("entry_6_user_4793.png");
            if(rejected){
                empty.service.accepts=false;empty.until(10650);empty.service.accepts=true;
                check(empty.service.attempts==1,"Android refused the proposed ENTER");
            }else{
                empty.bridge.onUnavailable();empty.until(10650);
                check(empty.service.attempts==0,"capture loss revoked ENTER before Android accepted it");
            }
            int before=empty.service.attempts;
            empty.until(10700);empty.arena("synthetic_entry_0.png");empty.until(10900);
            check(empty.service.attempts==before,"one zero observation cannot invent an empty admission");
            empty.until(11150);empty.arena("synthetic_entry_0.png");empty.until(11350);
            check(empty.service.attempts==before+1,"confirmed zero after an undelivered ENTER closes the arena instead of waiting for an unpaid opponent; rejected="+rejected+" status="+empty.service.status);
            oneIn(empty,902,64,912,76,"empty admission closes ENTRY");empty.release(11385);
            empty.until(11400);empty.arena("mode_002.jpg");empty.until(11600);
            oneIn(empty,1017,23,1033,39,"empty admission closes mode selection");empty.release(11635);
            empty.until(11650);empty.arena("main_001.jpg");empty.until(11850);
            oneIn(empty,190,460,210,480,"empty admission returns to town");empty.release(11885);
            empty.until(11900);check(!empty.frame(Observation.Screen.SHOP,"synthetic_black.png",false),"confirmed merchant on zero-ticket return yields without clearing the same-cycle zero latch");check(!empty.town(true)&&!empty.bridge.active(),"empty admission yields its first town frame to the Popo timer controller");
            empty.until(12000);check(!empty.town(true),"confirmed zero cannot restart arena waiting in the same Popo timer cycle");
            check(empty.service.attempts==before+3,"empty admission performs only the three return-navigation inputs");empty.close();
        }
    }
    /** A classifier refresh cannot revoke an already START-authorized bout. */
    private static void combatLatch()throws Exception{
        World fight=new World(200);fight.town(true);fight.arena("team_start_v018/team_android.png");fight.until(10200);
        check(fight.service.attempts==1,"combat latch starts with ordinary START");fight.release(10235);
        fight.arena("loading_027.jpg");fight.until(10235);pair(fight,2,"black loading after START authorizes the combat clock");
        String[] ambiguous={"team_start_v018/team_android.png","synthetic_entry_0.png","opponent_010.jpg","main_001.jpg","synthetic_black.png","battle_035.jpg"};
        for(int i=0;i<ambiguous.length;i++){
            long at=10235+i*120;fight.until(at+10);
            check(fight.frame(i==4?Observation.Screen.TOWN:Observation.Screen.UNKNOWN,ambiguous[i],i==4),"admitted combat retains frame ownership "+ambiguous[i]);
            fight.release(at+95);fight.until(at+120);pair(fight,i+3,"classifier label cannot pause admitted combat "+ambiguous[i]);
        }
        // Captures may stop for longer than the menu freshness deadline.
        for(int i=0;i<20;i++){
            long at=10955+i*120;fight.until(at+10);fight.bridge.onUnavailable();fight.release(at+95);fight.until(at+120);
            pair(fight,i+9,"capture outage keeps the same120ms clock "+i);
        }
        check(fight.bridge.active(),"last-ticket-looking ENTRY and farm-looking UNKNOWN do not release the admitted bout");
        check(fight.service.overlapCancellations==0,"recognition refreshes never replace an in-flight pair");
        fight.until(13365);fight.arena("result_044.jpg");fight.until(13565);
        check(fight.service.attempts==29,"positive result ends combat and queues one normal NEXT");
        oneIn(fight,679,448,704,466,"latched combat ends only at a positive result");fight.close();
    }
    /** Window transition metadata is not evidence that the actual mapping changed. */
    private static void unchangedBoundsTransition()throws Exception{
        World fight=new World(200);fight.started();fight.until(10000);pair(fight,1,"loading before same-bounds event");
        fight.foreground.auto=false;fight.until(10010);
        AccessibilityEvent changed=new AccessibilityEvent(AccessibilityEvent.TYPE_WINDOWS_CHANGED);changed.changes=AccessibilityEvent.WINDOWS_CHANGE_BOUNDS;
        fight.bridge.onAccessibilityEvent(changed);fight.release(10095);fight.until(10120);
        pair(fight,2,"unverified same-bounds event cannot pause the loading clock");
        fight.foreground.runOne();fight.until(10120);fight.release(10215);fight.until(10240);
        pair(fight,3,"verified unchanged mapping continues without another screenshot");fight.close();
    }
    private static void endedBoutFence()throws Exception{
        World fight=new World(200);fight.started();fight.until(10000);pair(fight,1,"loading before ended-bout fence");fight.release(10095);
        fight.until(10100);fight.arena("result_044.jpg");fight.until(10100);
        fight.until(10110);fight.arena("battle_035.jpg");fight.until(10110);
        check(fight.service.attempts==1,"BATTLE after a positive result cannot resurrect the completed bout");
        fight.until(10115);fight.arena("loading_027.jpg");fight.until(10115);
        check(fight.service.attempts==1,"LOADING after a positive result cannot resurrect the completed bout");
        fight.until(10120);fight.arena("synthetic_black.png");fight.until(10300);
        check(fight.service.attempts==2,"post-result BATTLE and UNKNOWN cannot cancel the valid pending NEXT");
        oneIn(fight,679,448,704,466,"completed bout keeps its correct NEXT action");fight.release(10335);
        fight.until(10400);fight.arena("team_start_v018/team_android.png");fight.until(10600);
        check(fight.service.attempts==3,"fresh team opens the next bout's ordinary START");oneIn(fight,879,478,901,496,"next-bout START");fight.release(10635);
        fight.until(10700);fight.arena("loading_027.jpg");fight.until(10700);pair(fight,4,"new loading begins a new combat latch");fight.close();
    }
    /** Confirmed merchant UI is farm-owned until a physical paid admission exists. */
    private static void unexpectedFarmMenuDuringDeparture()throws Exception{
        World older=new World(800);older.town(true);older.until(10400);
        check(older.frameAt(Observation.Screen.SHOP,"synthetic_black.png",false,9999)&&older.bridge.active(),"an older SHOP capture cannot release newer confirmed town navigation");older.close();
        for(Observation.Screen menu:new Observation.Screen[]{Observation.Screen.SHOP,Observation.Screen.BUY}){
            World w=new World(800);check(w.town(true),"waiting town begins automatic duel departure");w.until(10400);
            check(!w.frame(menu,"synthetic_black.png",false),"fresh confirmed "+menu+" before admission yields the exact frame to farm");
            check(!w.bridge.active()&&w.service.controller.waiting,"farm-menu yield releases only duel ownership and preserves host timer wait");
            w.until(10800);check(w.service.attempts==0,"farm menu invalidates the old delayed town portal target");
            w.until(10900);check(w.town(true),"fresh town after farm close may retry the waiting-period duel");w.until(11700);
            check(w.service.attempts==1,"only fresh post-close town queues a departure retry");w.close();
        }
        World accepted=new World(200);accepted.town(true);accepted.until(10200);accepted.release(10235);accepted.until(10400);
        check(!accepted.frame(Observation.Screen.SHOP,"synthetic_black.png",false),"confirmed SHOP also recovers after an accepted uncharged departure tap");
        check(accepted.service.attempts==1&&!accepted.bridge.active(),"merchant recovery never invents another duel menu input");accepted.close();
        World pending=new World(200);pending.arena("entry_6_user_4793.png");pending.until(10450);pending.arena("entry_6_user_4793.png");pending.until(10650);pending.release(10685);pending.until(10700);
        check(pending.frame(Observation.Screen.SHOP,"synthetic_black.png",false)&&pending.bridge.active(),"physically accepted ENTER retains potentially charged admission despite a farm-looking transition");pending.close();
        World paid=new World(200);paid.arena("opponent_010.jpg");paid.until(10100);
        check(paid.frame(Observation.Screen.SHOP,"synthetic_black.png",false)&&paid.bridge.active(),"confirmed admitted opponent retains paid-bout ownership through a SHOP-looking transition");paid.close();
        World started=new World(200);started.started();started.until(10000);
        check(started.frame(Observation.Screen.SHOP,"synthetic_black.png",false)&&started.bridge.active(),"own START-protected bout never yields a farm-looking transition");started.close();
    }
    private static void queuedEntryLosesPositiveEvidence()throws Exception{
        World entry=new World(800);
        entry.town(true);entry.until(10001);entry.arena("entry_6_user_4793.png");
        entry.until(10450);entry.arena("entry_6_user_4793.png");entry.until(10500);
        check(entry.service.attempts==0,"two AVAILABLE captures queue only a delayed new admission");
        entry.blankTickets=true;entry.arena("entry_6_user_4793.png");
        check(entry.lastSnapshot.observation.screen==com.cq.duel.core.DuelEngine.Screen.ENTRY&&entry.lastSnapshot.observation.ticketState==com.cq.duel.core.TicketState.UNKNOWN,"actual ENTRY image with unreadable native HUD stays UNKNOWN, not empty or available");
        entry.until(11250);
        check(entry.service.attempts==0,"newer UNKNOWN cancels an unaccepted delayed ENTER");
        entry.blankTickets=false;
        entry.until(11300);entry.arena("entry_6_user_4793.png");entry.until(11750);entry.arena("entry_6_user_4793.png");entry.until(12550);
        check(entry.service.attempts==0,"recovered positive consensus still respects the existing ENTER cooldown");
        entry.until(12650);entry.arena("entry_6_user_4793.png");entry.until(13450);
        check(entry.service.attempts==1,"two new AVAILABLE confirmations permit a later admission after the normal cooldown");
        oneIn(entry,808,458,832,478,"reconfirmed ticket admission uses only the original ENTER target");
        entry.close();
    }

    private static void queuedEntrySeesZeroBoundary()throws Exception{
        World entry=new World(800);
        entry.town(true);entry.until(10001);entry.arena("entry_6_user_4793.png");
        entry.until(10450);entry.arena("entry_6_user_4793.png");entry.until(10500);
        check(entry.service.attempts==0,"two AVAILABLE captures have not physically admitted a bout yet");
        entry.arena("synthetic_entry_0.png");
        check(entry.lastSnapshot.observation.screen==com.cq.duel.core.DuelEngine.Screen.ENTRY&&entry.lastSnapshot.observation.ticketState==com.cq.duel.core.TicketState.ZERO,"production Vision sees the explicit new zero boundary");
        entry.until(11250);
        check(entry.service.attempts==0,"first ZERO breaks positive admission proof without inventing confirmed empty status");
        entry.until(11300);entry.arena("synthetic_entry_0.png");entry.until(12099);
        check(entry.service.attempts==0,"confirmed zero keeps the ordinary menu delay before closing");
        entry.until(12100);
        check(entry.service.attempts==1,"second ZERO closes exactly once rather than dispatching old ENTER");
        oneIn(entry,902,64,912,76,"unpaid zero-boundary exit uses ENTRY close");
        entry.release(12135);entry.until(12200);entry.arena("synthetic_entry_0.png");entry.until(13000);
        check(entry.service.attempts==1,"repeated confirmed zero does not duplicate the close inside its existing cooldown");
        entry.close();
    }


    /** Old ENTRY captures cannot replace the latest independently observed ticket state. */
    private static void olderEntryCannotRestoreAdmission()throws Exception{
        World entry=new World(800);entry.town(true);entry.until(10001);entry.arena("entry_6_user_4793.png");
        entry.until(10450);entry.arena("entry_6_user_4793.png");entry.until(10500);
        entry.blankTickets=true;entry.arena("entry_6_user_4793.png");entry.blankTickets=false;
        entry.frameAt(Observation.Screen.UNKNOWN,"entry_6_user_4793.png",false,10450);
        entry.frameAt(Observation.Screen.UNKNOWN,"entry_6_user_4793.png",false,10460);
        entry.until(11250);check(entry.service.attempts==0,"older positive ENTRY captures cannot restore a delayed ENTER after newer unreadable tickets");
        // A first fresh positive is still only one confirmation; stale captures
        // must not seed a streak that authorizes a new attempt after cooldown.
        entry.until(12650);entry.arena("entry_6_user_4793.png");entry.until(13450);
        check(entry.service.attempts==0,"older ENTRY evidence cannot contribute to fresh positive consensus");
        entry.until(13500);entry.arena("entry_6_user_4793.png");entry.until(14300);
        check(entry.service.attempts==1,"two genuinely advancing positive captures restore admission after the normal cooldown");
        entry.close();
    }

    /** Actual disabled zero-ticket capture reaches the existing ordinary return route. */
    private static void actualDisabledEntryReturnsTown()throws Exception{
        World empty=new World(200);empty.town(true);empty.until(10001);
        check(empty.frame(Observation.Screen.RECOVERY,"entry_empty_v110/actual.png",false),"actual disabled ENTRY is owned before the farm recovery close");
        check(empty.lastSnapshot.observation.screen==com.cq.duel.core.DuelEngine.Screen.ENTRY&&empty.lastSnapshot.observation.ticketState==com.cq.duel.core.TicketState.ZERO,"actual production vision supplies ENTRY and explicit zero to the bridge");
        empty.until(10201);check(empty.service.attempts==0,"one zero observation never authorizes admission or premature exit");
        empty.until(10451);empty.frame(Observation.Screen.RECOVERY,"entry_empty_v110/actual.png",false);empty.until(10651);
        check(empty.service.attempts==1,"two advancing actual zero frames issue one close and no ENTER");oneIn(empty,902,64,912,76,"actual disabled ENTRY closes through its original target");empty.release(10686);
        empty.until(10700);empty.arena("mode_002.jpg");empty.until(10900);oneIn(empty,1017,23,1033,39,"actual empty route closes mode");empty.release(10935);
        empty.until(10950);empty.arena("main_001.jpg");empty.until(11150);oneIn(empty,190,460,210,480,"actual empty route returns main to town");empty.release(11185);
        empty.until(11200);check(!empty.town(true)&&!empty.bridge.active(),"actual empty route yields the next town frame to the original timer owner");
        empty.until(11300);check(!empty.town(true)&&empty.service.attempts==3,"zero latch prevents reopening the arena in the same merchant wait");empty.close();
    }
    public static void main(String[] args)throws Exception{
        if(args.length>0&&args[0].equals("actual-empty-entry")){actualDisabledEntryReturnsTown();System.out.println("PASS actual-empty-entry: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("tickets-source-order")){olderEntryCannotRestoreAdmission();System.out.println("PASS tickets-source-order: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("tickets-revoke-unknown")){queuedEntryLosesPositiveEvidence();System.out.println("PASS tickets-revoke-unknown: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("tickets-revoke-zero")){queuedEntrySeesZeroBoundary();System.out.println("PASS tickets-revoke-zero: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("handoff-shop-return")){unexpectedFarmMenuDuringDeparture();System.out.println("PASS handoff-shop-return: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("tickets")){actualDisabledEntryReturnsTown();emptyEntryAfterUndeliveredAdmission();admissionAcceptanceRace();queuedEntryLosesPositiveEvidence();queuedEntrySeesZeroBoundary();olderEntryCannotRestoreAdmission();offAfterIgnoredEntry();continuousTickets();System.out.println("PASS DuelBridgeRuntimeTest tickets: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("empty-entry")){emptyEntryAfterUndeliveredAdmission();System.out.println("PASS DuelBridgeRuntimeTest empty-entry: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("screen-transition")){acceptsAnyStartTransition();transitionIgnoresLocalNoise();System.out.println("PASS screen-transition: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("manual-adopt")){adoptsManualDuelWithoutTimer();manualDuelRouteResets();stalePublishedStartDoesNotBlockManualEntry();manualEntryHoldSurvivesOverlay();System.out.println("PASS manual-adopt: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("loading-callback-loss")){loadingSurvivesLostStartCallback();System.out.println("PASS loading-callback-loss: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("loading-start")){startWaitsForBlackLoading();loadingBeforeStartRelease();loadingRequiresOwnFreshStart();loadingDuringUndispatchedRetry();loadingSurvivesLostStartCallback();pendingLoadingSafety();ignoredDeliveredStart();System.out.println("PASS loading-start: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("ignored-start")){ignoredDeliveredStart();System.out.println("PASS ignored-start: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("immediate-start")){immediateStart();startCompletionTransitions();failedStartCompletion();System.out.println("PASS DuelBridgeRuntimeTest immediate-start: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("start-safety")){startCompletionSafety();resultBeforeStartCompletion();retainedStartResume();System.out.println("PASS DuelBridgeRuntimeTest start-safety: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("handoff-initial")){initialScrolledHandoff();System.out.println("PASS DuelBridgeRuntimeTest handoff-initial: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("handoff-timer")){timerDisappears();System.out.println("PASS DuelBridgeRuntimeTest handoff-timer: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("handoff-transition")){townDuringHandoff();System.out.println("PASS DuelBridgeRuntimeTest handoff-transition: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("handoff-anchor")){townDepartureSourceChanges();System.out.println("PASS DuelBridgeRuntimeTest handoff-anchor: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("handoff-back")){manualBackToTown();System.out.println("PASS DuelBridgeRuntimeTest handoff-back: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("handoff-source-order")){manualBackSourceOrder(false);System.out.println("PASS DuelBridgeRuntimeTest handoff-source-order: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("handoff-missing-order")){manualBackSourceOrder(true);System.out.println("PASS DuelBridgeRuntimeTest handoff-missing-order: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("ended-bout")){endedBoutFence();System.out.println("PASS DuelBridgeRuntimeTest ended-bout: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("combat-latch")){combatLatch();unchangedBoundsTransition();endedBoutFence();System.out.println("PASS DuelBridgeRuntimeTest combat-latch: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("off")){offRaces();System.out.println("PASS DuelBridgeRuntimeTest OFF: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("overlap")){overlappingTown();System.out.println("PASS DuelBridgeRuntimeTest overlap: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("restart")){restartedSession();System.out.println("PASS DuelBridgeRuntimeTest restart: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("foreground")){delayedForeground();System.out.println("PASS DuelBridgeRuntimeTest foreground: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("ignored-entry")){offAfterIgnoredEntry();System.out.println("PASS DuelBridgeRuntimeTest ignored-entry: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("bounds")){changedWindowBounds();System.out.println("PASS DuelBridgeRuntimeTest bounds: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("bounds-before-probe")){geometryBeforeProbe();System.out.println("PASS DuelBridgeRuntimeTest bounds-before-probe: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("continuous")){continuousTickets();System.out.println("PASS DuelBridgeRuntimeTest continuous: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("admission-gap")){admissionEvidenceAcrossResult();System.out.println("PASS DuelBridgeRuntimeTest admission-gap: "+assertions+" assertions");return;}
        if(args.length>0&&args[0].equals("acceptance-race")){admissionAcceptanceRace();queuedEntryLosesPositiveEvidence();queuedEntrySeesZeroBoundary();olderEntryCannotRestoreAdmission();System.out.println("PASS DuelBridgeRuntimeTest acceptance-race: "+assertions+" assertions");return;}
        World off=new World(800);off.service.enabled=false;
        check(!off.town(true)&&!off.bridge.active(),"OFF leaves confirmed waiting town to original controller");
        off.until(12000);check(off.service.attempts==0,"OFF performs no duel injection");
        off.service.enabled=true;off.service.controller.waiting=false;
        check(!off.town(true),"enabled before merchant purchases finish cannot begin a duel");off.close();

        World town=new World(800);check(town.town(true),"confirmed timer wait enables departure");town.until(10450);
        check(town.town(true),"unchanged town remains owned during random delay");town.until(10799);
        check(town.service.attempts==0,"same-town captures preserve full800ms delay");town.until(10800);
        check(town.service.attempts==1,"town departure dispatches at800ms");
        oneIn(town,985,480,997,493,"town departure");town.close();

        offRaces();
        overlappingTown();
        restartedSession();delayedForeground();
        timerDisappears();initialScrolledHandoff();unexpectedFarmMenuDuringDeparture();townDuringHandoff();townDepartureSourceChanges();manualBackToTown();manualBackSourceOrder(false);manualBackSourceOrder(true);offAfterIgnoredEntry();
        changedWindowBounds();
        geometryBeforeProbe();
        continuousTickets();
        admissionEvidenceAcrossResult();
        admissionAcceptanceRace();queuedEntryLosesPositiveEvidence();queuedEntrySeesZeroBoundary();olderEntryCannotRestoreAdmission();
        actualDisabledEntryReturnsTown();emptyEntryAfterUndeliveredAdmission();
        combatLatch();unchangedBoundsTransition();endedBoutFence();

        acceptsAnyStartTransition();transitionIgnoresLocalNoise();adoptsManualDuelWithoutTimer();manualDuelRouteResets();stalePublishedStartDoesNotBlockManualEntry();manualEntryHoldSurvivesOverlay();
        startWaitsForBlackLoading();loadingBeforeStartRelease();loadingRequiresOwnFreshStart();loadingDuringUndispatchedRetry();loadingSurvivesLostStartCallback();pendingLoadingSafety();ignoredDeliveredStart();
        immediateStart();startCompletionTransitions();failedStartCompletion();startCompletionSafety();resultBeforeStartCompletion();retainedStartResume();
        World fight=new World(200);fight.started();pair(fight,1,"completed START before foreground transitions");
        fight.release(10095);fight.until(10120);pair(fight,2,"START keeps120ms cadence");
        fight.until(10130);fight.arena("synthetic_black.png");fight.release(10215);fight.until(10240);pair(fight,3,"UNKNOWN preserves START clock");
        fight.until(10250);fight.arena("battle_035.jpg");fight.release(10335);fight.until(10360);pair(fight,4,"BATTLE classification preserves clock");
        fight.until(10370);fight.bridge.onUnavailable();fight.release(10455);fight.until(10480);pair(fight,5,"capture failure preserves already started clock");
        fight.until(10490);fight.service.windows.clear();fight.service.windows.add(new AccessibilityWindowInfo(2,"com.android.systemui"));
        fight.bridge.onAccessibilityEvent(new AccessibilityEvent(32));fight.release(10575);fight.until(10600);pair(fight,6,"system metadata preserves confirmed game input");
        check(fight.bridge.acceptsHost(fight.service.gate.token(),"com.android.systemui"),"duel owner permits host capture through unknown system metadata");
        fight.until(10610);fight.service.windows.clear();fight.service.windows.add(new AccessibilityWindowInfo(1,"browser"));fight.bridge.onAccessibilityEvent(new AccessibilityEvent(32));
        int beforeForeign=fight.service.attempts;fight.release(10695);fight.until(11000);
        check(fight.service.attempts==beforeForeign,"verified foreign application stops A/B");
        check(!fight.bridge.acceptsHost(fight.service.gate.token(),"browser"),"verified foreign application cannot bypass host gate");fight.close();

        World result=new World(200);result.started();result.until(10000);pair(result,1,"loading before result");
        result.until(10010);check(result.arena("result_empty_v017/empty.png"),"zero-ticket result is owned for timer return");result.until(10210);
        check(result.service.attempts==2,"zero-ticket result requests one return input");oneIn(result,468,442,492,462,"zero-ticket result village return");
        result.release(10245);result.until(10300);result.arena("loading_027.jpg");result.until(10500);
        check(result.service.attempts==2,"stale loading cannot undo a latched result return");
        result.until(10550);check(!result.town(true),"confirmed returning town yields the original controller this exact frame");
        check(!result.bridge.active(),"returning town releases duel ownership");
        result.until(10600);check(!result.town(true),"zero result prevents a repeated ticket check during the same waiting cycle");result.close();

        World expired=new World(200);expired.town(true);expired.arena("result_empty_v017/empty.png");expired.until(10200);expired.release(10235);
        expired.until(10300);check(!expired.town(false),"timer absence on return yields original expiry confirmation");
        expired.until(10800);check(!expired.town(false),"timer remains absent without a new duel");expired.close();

        World empty=new World(200);empty.town(true);empty.until(10001);empty.arena("synthetic_entry_0.png");empty.until(10450);empty.arena("synthetic_entry_0.png");empty.until(10650);
        check(empty.service.attempts==1,"two confirmed zero frames close ENTRY once");oneIn(empty,902,64,912,76,"zero-ticket close");empty.release(10685);
        empty.until(10700);check(!empty.town(true),"zero ticket return yields original timer wait");
        empty.until(10800);check(!empty.town(true),"zero latch blocks reentry throughout same waiting cycle");
        empty.service.controller.waiting=false;empty.until(10900);check(!empty.town(false),"normal controller ending wait clears the zero latch");
        empty.service.controller.waiting=true;empty.until(11000);check(empty.town(true),"new timer cycle may recheck replenished tickets");empty.close();

        World quiz=new World(200);quiz.started();quiz.until(10000);pair(quiz,1,"loading before quiz");
        quiz.until(10010);quiz.bridge.pauseForQuiz();quiz.release(10095);quiz.until(10500);
        check(quiz.service.attempts==1,"quiz preemption synchronously stops combat and fences its completion");quiz.close();

        World pending=new World(800);pending.town(true);pending.until(10400);pending.bridge.onUnavailable();pending.until(10800);
        check(pending.service.attempts==0,"capture failure revokes pending menu while preserving combat separately");pending.close();

        World disabledMidBout=new World(200);disabledMidBout.started();disabledMidBout.until(10000);
        disabledMidBout.service.enabled=false;disabledMidBout.until(10010);disabledMidBout.arena("battle_035.jpg");
        disabledMidBout.release(10095);disabledMidBout.until(10120);pair(disabledMidBout,2,"OFF finishes the already admitted current bout");
        disabledMidBout.until(10130);disabledMidBout.arena("result_044.jpg");disabledMidBout.until(10330);
        oneIn(disabledMidBout,468,442,492,462,"OFF current bout still returns to town");
        disabledMidBout.release(10365);disabledMidBout.until(10400);check(!disabledMidBout.town(true),"OFF returns control to existing wait");
        disabledMidBout.until(10500);check(!disabledMidBout.town(true),"OFF does not reenter another bout");disabledMidBout.close();

        World obscured=new World(200);obscured.started();obscured.until(10000);
        obscured.service.panel.visibility=0;obscured.service.panel.x=940;obscured.service.panel.y=410;obscured.service.panel.width=100;obscured.service.panel.height=125;
        obscured.until(10010);obscured.bridge.onAccessibilityEvent(new AccessibilityEvent(32));obscured.release(10095);obscured.until(10200);
        check(obscured.service.attempts==1,"overlay covering goddess or block prevents the next injected pair");obscured.close();

        World stale=new World(800);stale.town(true);stale.until(10400);stale.service.gate.generation++;stale.bridge.reset();stale.until(10800);
        check(stale.service.attempts==0,"new host session fences pending inputs");
        Bitmap bitmap=new Bitmap(ImageIO.read(new File("duel-module/tests/fixtures/loading_027.jpg")));
        check(DuelSnapshot.capture(stale.service,bitmap,1,SystemClock.uptimeMillis())==null,"capture retains original request session instead of relabeling it");stale.close();
        System.out.println("PASS DuelBridgeRuntimeTest: "+assertions+" assertions");
    }
}

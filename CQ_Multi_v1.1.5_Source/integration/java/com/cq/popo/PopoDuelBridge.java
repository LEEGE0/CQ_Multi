package com.cq.popo;

import android.app.KeyguardManager;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.PowerManager;
import android.os.SystemClock;
import android.util.Log;
import android.view.accessibility.AccessibilityEvent;
import com.cq.duel.Config;
import com.cq.duel.TouchController;
import com.cq.duel.core.*;
import com.cq.popo.core.Observation;
import java.io.IOException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** A single-owner sidecar: Popo remains the app, controller and merchant-timer owner. */
public final class PopoDuelBridge {
    private final PopoService service;
    private final Handler main;
    private final HandlerThread inputThread;
    private final ExecutorService foregroundWorker;
    private final TouchController touch;
    private final CombatInputGate inputGate=new CombatInputGate();
    private final DuelEngine engine=new DuelEngine();
    private final TicketConsensus tickets=new TicketConsensus();
    private final DuelWaitPolicy policy=new DuelWaitPolicy();
    private final Object visionLock=new Object();
    private Vision vision;
    private volatile int session,width,height;
    private volatile long commandEpoch,sceneEpoch,capturedAt=-1;
    private volatile DuelEngine.Screen scene=DuelEngine.Screen.UNKNOWN;
    private volatile boolean closed,quizPaused;
    private boolean foregroundBusy,foregroundAgain,gameWasConfirmed;
    private int probeWindowId=-1;
    private volatile int gameWindowId=-1;
    private volatile Rect verifiedViewport;
    private volatile boolean geometryUnverified;
    private volatile long geometryGeneration;
    private long geometryChangedAt=-1,probedGeometryGeneration=-1;
    private volatile Rect viewport=new Rect(),overlay=new Rect();
    private String lastAux="";
    private long lastAuxAt=-100000;
    private volatile TapTarget townDepartureTarget;
    private TapTarget townReturnCandidate;
    private long townReturnCapturedAt=-1,townReturnLatestAt=-1;
    private long entryAcceptedAt=-1;
    private volatile long boutEndedAt=-1,boutGeneration,startedGeneration=-1;
    private long latestFrameAt=-1,manualEntryAt=-1,manualEntryLatestAt=-1;
    private TicketState manualEntryState=TicketState.UNKNOWN;
    private boolean departedAdmission;

    private static final class StartAttempt {
        final int session;
        final long bout,combat,mapping,queuedAt;
        final DuelSnapshot.FrameSignature source;
        final Rect sourceOverlay;
        volatile long acceptedAt=-1,loadingAt=-1,latestAt=-1;
        StartAttempt(int session,long bout,long combat,long mapping,long queuedAt,DuelSnapshot.FrameSignature source,Rect sourceOverlay){
            this.session=session;this.bout=bout;this.combat=combat;this.mapping=mapping;this.queuedAt=queuedAt;this.source=source;this.sourceOverlay=new Rect(sourceOverlay);
        }
    }
    private volatile StartAttempt pendingStart;
    private StartAttempt geometryPendingStart;
    // Android screenshot requests require more than333ms between requests.
    // This capture cadence is independent from the120ms A/B input clock.
    private static final int LOADING_POLL_MS=350;
    private Integer entryCountBefore;
    private volatile TicketState entryAvailability=TicketState.UNKNOWN;
    private final Config config=new Config();
    private static final TapTarget TOWN=new TapTarget(190,460,210,480);
    private static final TapTarget ENTRY_CLOSE=new TapTarget(902,64,912,76);
    private static final TapTarget MODE_CLOSE=new TapTarget(1017,23,1033,39);

    public PopoDuelBridge(PopoService service){this(service,Executors.newSingleThreadExecutor());}
    PopoDuelBridge(PopoService service,ExecutorService foregroundWorker){
        this.service=service;main=PopoService.access$4(service);
        this.foregroundWorker=foregroundWorker;
        inputThread=new HandlerThread("cq-popo-duel-input");inputThread.start();
        touch=new TouchController(service,new Handler(inputThread.getLooper()),
            ()->validSession()&&!quizPaused&&!geometryUnverified&&inputGate.commandsAllowed()&&fresh()&&screenOn(),
            ()->validSession()&&startedBout()&&!quizPaused&&!geometryUnverified&&policy.active()&&!policy.returning()&&inputGate.combatAllowed()&&screenOn()&&combatPointsSafe(),
            message->Log.d("CQ_DuelInput",message));
        DuelSnapshot.register(service,this);
        reset();
    }
    public boolean active(){return policy.active();}
    private boolean validSession(){return !closed&&PopoService.access$5(service).running()&&PopoService.access$5(service).token()==session;}
    private boolean requestCurrent(int requested){return !closed&&PopoService.access$5(service).running()&&PopoService.access$5(service).token()==requested;}
    private boolean fresh(){long now=SystemClock.uptimeMillis();return capturedAt>0&&now>=capturedAt&&now-capturedAt<1800;}
    private boolean screenOn(){
        PowerManager power=(PowerManager)service.getSystemService("power");
        KeyguardManager lock=(KeyguardManager)service.getSystemService("keyguard");
        return power!=null&&lock!=null&&power.isInteractive()&&!lock.isKeyguardLocked();
    }
    /** Worker-only recognition. Legacy OFF and idle calls bypass frame work. */
    DuelSnapshot capture(Bitmap full,int requested,long time){return capture(full,full,requested,time);}
    DuelSnapshot capture(Bitmap full,Bitmap nativeContent,int requested,long time){return capture(full,nativeContent,requested,time,null);}
    DuelSnapshot capture(Bitmap full,Bitmap nativeContent,int requested,long time,Rect controls){
        return capture(full,nativeContent,requested,time,controls,false);
    }
    /** Passive recognition does not activate policy or authorize any duel input. */
    DuelSnapshot capture(Bitmap full,Bitmap nativeContent,int requested,long time,Rect controls,boolean protectIdle){
        if(!requestCurrent(requested)||(!protectIdle&&!policy.active()&&!DuelSettings.enabled(service)))return null;
        long now=SystemClock.uptimeMillis();
        if(full==null||time<=0||time>now||now-time>=1800)return null;
        int w=full.getWidth(),h=full.getHeight();if(w<=h||nativeContent==null)return null;
        int nativeWidth=nativeContent.getWidth(),nativeHeight=nativeContent.getHeight();if(nativeWidth<=nativeHeight||nativeHeight<=0)return null;
        Bitmap normalized=null;
        try{
            normalized=Bitmap.createScaledBitmap(full,1170,540,true);
            int[] pixels=new int[1170*540];normalized.getPixels(pixels,0,1170,0,0,1170,540);
            // Ticket glyphs retain native resolution; padding/resampling can erase zero evidence.
            int bandHeight=Math.min(nativeHeight,(int)Math.ceil(nativeHeight*48.0/540));
            int[] band=new int[nativeWidth*bandHeight];nativeContent.getPixels(band,0,nativeWidth,0,0,nativeWidth,bandHeight);
            Vision.Result found;
            synchronized(visionLock){
                if(vision==null)vision=new Vision(path->service.getAssets().open(path));
                found=vision.analyze(new Pixels(1170,540,pixels),new Pixels(nativeWidth,bandHeight,band),nativeHeight);
            }
            if(!requestCurrent(requested))return null;
            return new DuelSnapshot(requested,1170,540,time,found,pixels,controls);
        }catch(IOException|RuntimeException error){Log.w("CQ_DuelInput","duel frame unavailable",error);return null;}
        finally{if(normalized!=null&&normalized!=full)normalized.recycle();}
    }

    /** True consumes this frame so the original farm controller cannot issue competing input. */
    public boolean onFrame(int requested,Observation host,Rect bounds){
        if(closed||!requestCurrent(requested))return false;
        if(session!=requested)reset();
        boolean waiting=PopoService.access$9(service).waitingForTimer();
        policy.observeWaiting(waiting);
        boolean enabled=DuelSettings.enabled(service);
        DuelSnapshot snapshot=host.duel;
        long now=SystemClock.uptimeMillis();
        if(snapshot==null||snapshot.session!=requested||snapshot.capturedAt<=0||snapshot.capturedAt>now||now-snapshot.capturedAt>=1800){
            if(policy.active()){onUnavailable();blocked("결투장 최신 화면 재확인 중");return true;}
            return false;
        }
        if(width>0&&(width!=snapshot.width||height!=snapshot.height))invalidateGeometry(false);
        if(geometryUnverified){
            Rect verified=verifiedViewport;
            if(probedGeometryGeneration!=geometryGeneration||snapshot.capturedAt<=geometryChangedAt||verified==null||!verified.equals(bounds)){
                refreshSecurity();
                if(policy.active()){blocked("결투장 새 화면 영역 확인 중");return true;}
                return false;
            }
            // A probe alone never restores input. This fresh post-event frame
            // must independently agree with the currently verified mapping.
            geometryUnverified=false;
        }
        Rect nextViewport=new Rect(bounds);
        if(!viewport.equals(nextViewport)){viewport=nextViewport;commandEpoch++;}
        if(width!=snapshot.width||height!=snapshot.height){
            width=snapshot.width;height=snapshot.height;commandEpoch++;
            inputGate.observeForeground(CombatInputGate.Foreground.UNKNOWN);
            inputGate.updateGeometry(width,height);touch.configure(config,width,height);engine.endCombat();
        }
        // The original host accepted this fresh game capture. Prime once per
        // run without waiting for Binder; later foreign-app evidence can only
        // be replaced by the asynchronous verified-window probe.
        if(!gameWasConfirmed&&PopoService.access$5(service).accepts(requested,PopoService.access$7(service))){
            gameWasConfirmed=true;inputGate.observeForeground(CombatInputGate.Foreground.GAME);
        }
        refreshSecurity();
        Rect verifiedBounds=verifiedViewport;
        if(verifiedBounds!=null&&!verifiedBounds.equals(bounds)){
            invalidateGeometry(false);
            if(policy.active()){blocked("결투장 화면 영역 재확인 중");return true;}
            return false;
        }
        quizPaused=false;
        DuelEngine.Screen found=snapshot.observation.screen;
        if(snapshot.capturedAt>latestFrameAt&&found!=DuelEngine.Screen.ENTRY)entryAvailability=TicketState.UNKNOWN;
        if((host.screen==Observation.Screen.SHOP||host.screen==Observation.Screen.BUY)&&found==DuelEngine.Screen.UNKNOWN&&
                snapshot.capturedAt>latestFrameAt&&!startedBout()&&currentPendingStart()==null&&policy.yieldUnchargedFarm()){
            releaseOwner();
            return false; // The unchanged farm controller closes this exact fresh dialog.
        }
        boolean returningTown=policy.returning()&&host.screen==Observation.Screen.TOWN&&found==DuelEngine.Screen.UNKNOWN;
        if(boutEndedAt>=0&&!returningTown&&(snapshot.capturedAt<=boutEndedAt||found==DuelEngine.Screen.LOADING||found==DuelEngine.Screen.BATTLE||
                found==DuelEngine.Screen.UNKNOWN||found==DuelEngine.Screen.WIN||found==DuelEngine.Screen.RESULT_WAIT)){
            // A late combat/transition frame cannot resurrect the finished bout
            // or invalidate the result button's still-current delayed action.
            // It also cannot refresh that button's original screenshot age.
            touch.refreshCombat();blocked("결투 결과 처리 중 · 다음 화면 확인");return true;
        }
        boolean advancing=snapshot.capturedAt>latestFrameAt;
        if(advancing)latestFrameAt=snapshot.capturedAt;
        DuelEngine.Screen previousScene=scene;
        boolean uniqueDuel=found==DuelEngine.Screen.ENTRY||found==DuelEngine.Screen.OPPONENT||found==DuelEngine.Screen.TEAM;
        boolean forwardReturn=policy.returning()&&(found==DuelEngine.Screen.OPPONENT||found==DuelEngine.Screen.TEAM||
            found==DuelEngine.Screen.ENTRY&&(previousScene==DuelEngine.Screen.MODE_SELECT||previousScene==DuelEngine.Screen.MAIN));
        if(advancing&&enabled&&uniqueDuel&&(!policy.active()||forwardReturn))adoptManualDuel(false);
        boolean manualEntryPending=observeManualEntry(snapshot,advancing,enabled);
        if(policy.active()&&(found==DuelEngine.Screen.OPPONENT||found==DuelEngine.Screen.TEAM||found==DuelEngine.Screen.LOADING||found==DuelEngine.Screen.BATTLE))departedAdmission=true;
        if(found==DuelEngine.Screen.ENTRY||found==DuelEngine.Screen.OPPONENT||found==DuelEngine.Screen.TEAM)
            boutEndedAt=-1;
        capturedAt=snapshot.capturedAt;
        if(scene!=found){sceneEpoch++;Log.i("CQ_DuelInput","popo duel scene "+scene+" -> "+found);}
        scene=found;
        restoreGeometryPendingStart(snapshot);

        if(found!=DuelEngine.Screen.RESULT&&found!=DuelEngine.Screen.RESULT_EMPTY&&found!=DuelEngine.Screen.QUIZ)restoreStartedCombat();
        if(!manualEntryPending)observeStartLoading(snapshot);
        // Accepted own START plus a fresh coherent game-screen transition authorizes the bout.
        // Transition captures can resemble TEAM, ENTRY (including a spent last
        // ticket), or the farm's TOWN. None proves that combat has ended. Keep
        // the existing input clock and ownership until an actionable result or
        // explicit quiz; safety revocations above still take precedence.
        if(policy.active()&&startedBout()&&found!=DuelEngine.Screen.RESULT&&
                found!=DuelEngine.Screen.RESULT_EMPTY&&found!=DuelEngine.Screen.QUIZ){
            ensureMonitor();touch.refreshCombat();
            blocked("화면 전환 후 A/B 반복 중 · 결과까지 유지");return true;
        }

        if(policy.active()&&currentPendingStart()!=null&&found!=DuelEngine.Screen.TEAM&&
                found!=DuelEngine.Screen.RESULT&&found!=DuelEngine.Screen.RESULT_EMPTY&&found!=DuelEngine.Screen.QUIZ){
            ensureMonitor();touch.refreshCombat();blocked("시작 입력 후 화면 전환 확인 중");return true;
        }

        // Explicit duel UI outranks a farm anchor visible through its modal.
        boolean town=host.screen==Observation.Screen.TOWN&&found==DuelEngine.Screen.UNKNOWN;
        if(!town){
            updateTownDeparture(null);clearTownReturn();
            townReturnLatestAt=Math.max(townReturnLatestAt,snapshot.capturedAt);
        }
        if(town){
            boolean wasActive=policy.active();
            if(!policy.onTown(enabled,waiting,host.has("timer"))){
                if(wasActive)releaseOwner();
                return false; // This exact frame reaches original Controller.next for its timer check.
            }
            ensureMonitor();
            Observation.Point start=host.p("townStart");
            TapTarget departure=null;
            if(start!=null&&host.width>0&&host.height>0){
                float x=bounds.left+start.x*bounds.width()/host.width;
                float y=bounds.top+start.y*bounds.height()/host.height;
                float dx=3*bounds.width()/host.width,dy=3*bounds.height()/host.height;
                departure=new TapTarget(x-dx,y-dy,x+dx,y+dy);
            }
            if(policy.phase()==DuelWaitPolicy.Phase.DUEL){
                // A town anchor through a portal transition is not a return.
                // Only independent stable town captures can resume uncharged
                // navigation after a manual Back; a paid bout stays protected.
                updateTownDeparture(null);
                if(!confirmedTownReturn(departure,snapshot.capturedAt)||!policy.resumeTownDeparture()){
                    touch.refreshCombat();blocked("결투장 이동 중 · 다음 화면 확인");return true;
                }
            }
            clearTownReturn();
            inputGate.endCombat();engine.endCombat();tickets.reset();
            updateTownDeparture(departure);
            if(townDepartureTarget!=null)queueAux(townDepartureTarget,"leave-town",true);
            blocked("포포 타이머 대기 · 결투장 이동");return true;
        }
        if(!policy.active()&&host.screen!=Observation.Screen.SHOP&&host.screen!=Observation.Screen.BUY&&
                (found==DuelEngine.Screen.MAIN||found==DuelEngine.Screen.MODE_SELECT||found==DuelEngine.Screen.ENTRY))
            policy.onDuelMenu(enabled,waiting);
        if(!policy.active())return false;
        ensureMonitor();
        TicketState verified=TicketState.UNKNOWN;Integer count=null;
        // Late ENTRY images cannot revive a revoked delayed admission or seed
        // its consensus. Keep UNKNOWN for this decision without erasing newer proof.
        if(advancing){
            if(found==DuelEngine.Screen.ENTRY){
                verified=tickets.observeState(snapshot.observation.ticketState);
                int n=tickets.observe(snapshot.observation.tickets);if(n>=0)count=n;
            }else tickets.reset();
            entryAvailability=verified;
        }
        if(found!=DuelEngine.Screen.UNKNOWN)policy.leftTown();
        settleAdmission(found,verified,count);
        if(found==DuelEngine.Screen.OPPONENT||found==DuelEngine.Screen.TEAM||found==DuelEngine.Screen.LOADING||found==DuelEngine.Screen.BATTLE)policy.admit();
        // The engine proposes ENTER before its delayed gesture is accepted.
        // Only policy's physical-admission evidence may turn zero into a paid-bout wait.
        if(found==DuelEngine.Screen.ENTRY&&verified==TicketState.ZERO)policy.emptyEntry();
        policy.observeEnabled(enabled);
        if(found==DuelEngine.Screen.RESULT||found==DuelEngine.Screen.RESULT_EMPTY){
            if(boutEndedAt<0){
                boutGeneration++;startedGeneration=-1;pendingStart=null;geometryPendingStart=null;
                inputGate.endCombat();engine.endCombat();touch.stop();
            }
            boutEndedAt=snapshot.capturedAt;
            clearAdmission();
            policy.result(found==DuelEngine.Screen.RESULT_EMPTY,enabled);
        }
        if(found==DuelEngine.Screen.QUIZ){pauseForQuiz();blocked("퀴즈 처리 중 · 결투 입력 일시 정지");return true;}

        if(policy.returning()){
            inputGate.endCombat();engine.endCombat();
            if(found==DuelEngine.Screen.RESULT||found==DuelEngine.Screen.RESULT_EMPTY)
                queueAux(MenuTargets.forAction(DuelEngine.Action.RETURN_VILLAGE),"return-result",false);
            else if(found==DuelEngine.Screen.ENTRY)queueAux(ENTRY_CLOSE,"close-entry",false);
            else if(found==DuelEngine.Screen.MODE_SELECT)queueAux(MODE_CLOSE,"close-mode",false);
            else if(found==DuelEngine.Screen.MAIN)queueAux(TOWN,"return-main",false);
            else touch.refreshCombat();
            blocked("결투 종료 · 마을에서 포포 타이머 확인");return true;
        }

        DuelEngine.Decision decision=engine.update(found,verified,count,true,SystemClock.elapsedRealtime());
        if(decision.action==DuelEngine.Action.NO_TICKETS){
            policy.returnToTown(true);inputGate.endCombat();
            queueAux(ENTRY_CLOSE,"close-empty-entry",false);
            blocked("결투장 티켓 0개 · 포포 대기로 복귀");return true;
        }
        TapTarget target=MenuTargets.forAction(decision.action);
        final Integer beforeAdmission=count;
        final long commands=commandEpoch,seen=sceneEpoch;
        final long bout=boutGeneration,combat=inputGate.combatEpoch(),mapping=geometryGeneration;
        final boolean needsOptIn=decision.action==DuelEngine.Action.ENTER||decision.action==DuelEngine.Action.OPEN_MODE||decision.action==DuelEngine.Action.OPEN_DUEL||decision.action==DuelEngine.Action.NEXT;
        TouchController.Guard current=()->validSession()&&!quizPaused&&policy.active()&&!policy.returning()&&commandEpoch==commands&&sceneEpoch==seen&&scene==found&&(!needsOptIn||DuelSettings.enabled(service))&&
            (decision.action!=DuelEngine.Action.ENTER||entryAvailability==TicketState.AVAILABLE);
        final Rect sourceOverlay=snapshot.overlayBounds();
        touch.refreshCombat(()->{
            if(target!=null&&current.allowed()&&safeTarget(target,false)){
                if(decision.action==DuelEngine.Action.START){
                    StartAttempt attempt=new StartAttempt(requested,bout,combat,mapping,SystemClock.uptimeMillis(),snapshot.signature,sourceOverlay);
                    touch.menu(target,()->acceptedStart(attempt),()->completedStart(attempt),current,
                        ()->startAttemptCurrent(attempt));
                }
                else touch.menu(target,decision.action==DuelEngine.Action.ENTER?()->acceptedEnter(beforeAdmission,requested,commands,seen):null,current);
            }
        });
        blocked(decision.status);return true;
    }
    /** An explicit duel dialog takes ownership without requiring the merchant timer. */
    private void adoptManualDuel(boolean restart){
        geometryPendingStart=null;
        if(restart)policy.reset();
        if(!policy.onManualDuel(DuelSettings.enabled(service)))return;
        commandEpoch++;sceneEpoch++;boutGeneration++;startedGeneration=-1;pendingStart=null;
        inputGate.endCombat();touch.stop();engine.reset();tickets.reset();clearAdmission();clearTownReturn();
        boutEndedAt=-1;townDepartureTarget=null;lastAux="";lastAuxAt=-100000;departedAdmission=false;
        clearManualEntry();
    }
    private void clearManualEntry(){manualEntryAt=-1;manualEntryState=TicketState.UNKNOWN;}
    /** A paid admission never resets itself merely because its ticket reaches zero. */
    private boolean observeManualEntry(DuelSnapshot snapshot,boolean advancing,boolean enabled){
        boolean entryContext=enabled&&policy.phase()==DuelWaitPolicy.Phase.DUEL&&departedAdmission&&
            (currentPendingStart()!=null||startedBout())&&snapshot.observation.screen==DuelEngine.Screen.ENTRY;
        // A duplicated ENTRY cannot bypass the manual-entry hold merely because
        // it is not eligible to contribute another independent observation.
        if(!advancing||snapshot.capturedAt<=manualEntryLatestAt)return entryContext;
        manualEntryLatestAt=snapshot.capturedAt;
        if(!entryContext){clearManualEntry();return false;}
        if(snapshot.observation.ticketState==TicketState.UNKNOWN){clearManualEntry();return true;}
        TicketState state=snapshot.observation.ticketState;
        if(manualEntryAt<0||manualEntryState!=state){manualEntryAt=snapshot.capturedAt;manualEntryState=state;return true;}
        if(snapshot.capturedAt-manualEntryAt<450)return true;
        adoptManualDuel(true);return false;
    }
    private boolean sameTarget(TapTarget a,TapTarget b){
        return a==b||a!=null&&b!=null&&a.left==b.left&&a.top==b.top&&a.right==b.right&&a.bottom==b.bottom;
    }
    // Reset confirmation without letting an older delayed capture seed it again.
    private void clearTownReturn(){townReturnCandidate=null;townReturnCapturedAt=-1;}
    private boolean confirmedTownReturn(TapTarget target,long captured){
        if(captured<=townReturnLatestAt)return false;
        townReturnLatestAt=captured;
        if(target==null||!safeTarget(target,true)){clearTownReturn();return false;}
        if(!sameTarget(townReturnCandidate,target)){
            townReturnCandidate=target;townReturnCapturedAt=captured;return false;
        }
        return captured-townReturnCapturedAt>=450;
    }
    /** Only a fresh unchanged town source may keep its existing delayed tap. */
    private void updateTownDeparture(TapTarget target){
        TapTarget previous=townDepartureTarget;
        if(sameTarget(previous,target))return;
        townDepartureTarget=target;
        if(lastAux.equals("leave-town")){lastAux="";lastAuxAt=-100000;}
    }
    private void blocked(String status){PopoService.access$9(service).onUnavailable();PopoService.access$10(service,status);PopoService.access$11(service,currentPendingStart()!=null&&!startedBout()?LOADING_POLL_MS:450);}
    private void queueAux(TapTarget target,String key,boolean absolute){
        long now=SystemClock.uptimeMillis();
        if(key.equals(lastAux)&&now-lastAuxAt<2200){touch.refreshCombat();return;}
        lastAux=key;lastAuxAt=now;
        final long commands=commandEpoch,seen=sceneEpoch;
        final DuelEngine.Screen expected=scene;
        TouchController.Guard current=()->validSession()&&!quizPaused&&policy.active()&&commandEpoch==commands&&sceneEpoch==seen&&scene==expected&&
            (key.equals("leave-town")?(policy.phase()==DuelWaitPolicy.Phase.LEAVING_TOWN&&DuelSettings.enabled(service)&&townDepartureTarget==target):policy.returning())&&safeTarget(target,absolute);
        touch.refreshCombat(()->{if(current.allowed()){if(absolute)touch.absolute(target,current);else touch.menu(target,null,current);}});
    }
    private boolean safeTarget(TapTarget target,boolean absolute){
        TapTarget display=absolute?target:target.scale(width/1170f,height/540f);
        Rect b=viewport,o=overlay;
        return display.left>=b.left&&display.top>=b.top&&display.right<=b.right&&display.bottom<=b.bottom&&
            (o.isEmpty()||display.right<=o.left||display.left>=o.right||display.bottom<=o.top||display.top>=o.bottom);
    }
    private boolean combatPointsSafe(){
        Coordinates.Point a=Coordinates.referencePoint(width,height,config.ax,config.ay),b=Coordinates.referencePoint(width,height,config.bx,config.by);
        return safePoint(a.x,a.y)&&safePoint(b.x,b.y);
    }
    private boolean safePoint(float x,float y){Rect b=viewport,o=overlay;return x>=b.left&&x<b.right&&y>=b.top&&y<b.bottom&&(o.isEmpty()||!o.contains((int)x,(int)y));}
    private boolean startedBout(){return startedGeneration==boutGeneration&&boutEndedAt<0;}
    private boolean startContextCurrent(int requested,long bout,long mapping){
        return requestCurrent(requested)&&session==requested&&boutGeneration==bout&&boutEndedAt<0&&
            geometryGeneration==mapping&&!quizPaused&&!geometryUnverified&&policy.active()&&!policy.returning()&&
            inputGate.mayObserveGame();
    }
    private boolean startCompletionCurrent(int requested,long bout,long mapping){
        return startContextCurrent(requested,bout,mapping)&&screenOn()&&combatPointsSafe();
    }
    private StartAttempt currentPendingStart(){
        StartAttempt attempt=pendingStart;
        return attempt!=null&&startAttemptIdentityCurrent(attempt)?attempt:null;
    }
    private boolean startAttemptIdentityCurrent(StartAttempt attempt){
        return pendingStart==attempt&&startContextCurrent(attempt.session,attempt.bout,attempt.mapping)&&
            inputGate.combatEpoch()==attempt.combat;
    }
    private boolean startAttemptCurrent(StartAttempt attempt){
        return startAttemptIdentityCurrent(attempt)&&startCompletionCurrent(attempt.session,attempt.bout,attempt.mapping);
    }
    private void pollLoading(StartAttempt attempt){
        main.post(()->{if(startAttemptIdentityCurrent(attempt)){
            PopoService.access$10(service,"시작 입력 후 화면 전환 확인 중");PopoService.access$11(service,LOADING_POLL_MS);
        }});
    }
    private void acceptedStart(StartAttempt attempt){
        // Queuing/refusing a retry must not erase the last physically delivered
        // START while its loading or its successful UP can still arrive.
        if(!startContextCurrent(attempt.session,attempt.bout,attempt.mapping)||inputGate.combatEpoch()!=attempt.combat)return;
        attempt.acceptedAt=SystemClock.uptimeMillis();pendingStart=attempt;pollLoading(attempt);
    }
    /** Delivery alone is not game progress; A/B waits for the source screen to change. */
    private void completedStart(StartAttempt attempt){
        if(!startAttemptCurrent(attempt)||attempt.acceptedAt<0)return;
        beginLoadedStart(attempt);pollLoading(attempt);
    }
    private void observeStartLoading(DuelSnapshot snapshot){
        StartAttempt attempt=currentPendingStart();
        if(attempt==null||snapshot.capturedAt<attempt.queuedAt||snapshot.capturedAt<=attempt.latestAt)return;
        attempt.latestAt=snapshot.capturedAt;
        DuelEngine.Screen found=snapshot.observation.screen;
        if(found==DuelEngine.Screen.RESULT||found==DuelEngine.Screen.RESULT_EMPTY||found==DuelEngine.Screen.QUIZ)return;
        if(snapshot.signature!=null&&snapshot.signature.changedFrom(attempt.source,attempt.sourceOverlay,snapshot.overlayBounds(),overlay,width,height)){
            attempt.loadingAt=snapshot.capturedAt;beginLoadedStart(attempt);
        }
    }
    private void beginLoadedStart(StartAttempt attempt){
        long now=SystemClock.uptimeMillis(),loading=attempt.loadingAt;
        if(!startAttemptCurrent(attempt)||attempt.acceptedAt<0||
                loading<=attempt.acceptedAt||loading>now||now-loading>=1800||!inputGate.armAfterStart(attempt.combat))return;
        startedGeneration=attempt.bout;pendingStart=null;
        // The input controller drains START before dispatching the first pair,
        // including its cancel/watchdog paths if Android loses completion.
        // Later scene changes cannot restart or pause the authorized clock.
        touch.refreshCombat();
    }
    private void restoreGeometryPendingStart(DuelSnapshot snapshot){
        StartAttempt before=geometryPendingStart;
        if(before==null||geometryUnverified)return;
        if(!validSession()||before.session!=session||before.bout!=boutGeneration||boutEndedAt>=0||quizPaused||!policy.active()||policy.returning()){
            geometryPendingStart=null;return;
        }
        if(!inputGate.mayObserveGame())return;
        geometryPendingStart=null;
        DuelEngine.Screen found=snapshot.observation.screen;
        if(found==DuelEngine.Screen.RESULT||found==DuelEngine.Screen.RESULT_EMPTY||found==DuelEngine.Screen.QUIZ)return;
        StartAttempt rebased=new StartAttempt(session,before.bout,inputGate.combatEpoch(),geometryGeneration,
            before.queuedAt,snapshot.signature,snapshot.overlayBounds());
        rebased.acceptedAt=before.acceptedAt;rebased.latestAt=snapshot.capturedAt;
        pendingStart=rebased;
        // A fresh positive combat scene can recover an already accepted paid START.
        // Otherwise this first remapped frame becomes the baseline: resize itself is not progress.
        if(found==DuelEngine.Screen.LOADING||found==DuelEngine.Screen.BATTLE){
            rebased.loadingAt=snapshot.capturedAt;beginLoadedStart(rebased);
        }
    }
    private void restoreStartedCombat(){
        if(startedBout()&&validSession()&&!quizPaused&&!geometryUnverified&&policy.active()&&!policy.returning()&&screenOn()&&combatPointsSafe())
            inputGate.armAfterStart();
    }
    private synchronized void acceptedEnter(Integer before,int requested,long commands,long seen){
        // Acceptance may return after a newer result cleared admission. Check
        // its source under the same monitor; an already accepted current ENTER
        // still needs charge protection if the user just switched the toggle OFF.
        if(!requestCurrent(requested)||session!=requested||commandEpoch!=commands||sceneEpoch!=seen||scene!=DuelEngine.Screen.ENTRY||!policy.active())return;
        entryCountBefore=before;entryAcceptedAt=SystemClock.uptimeMillis();policy.pendingAdmission();
    }
    private synchronized void settleAdmission(DuelEngine.Screen found,TicketState state,Integer count){
        if(entryAcceptedAt<0)return;
        boolean ready=found==DuelEngine.Screen.OPPONENT||found==DuelEngine.Screen.TEAM||found==DuelEngine.Screen.LOADING||found==DuelEngine.Screen.BATTLE;
        boolean charged=found==DuelEngine.Screen.ENTRY&&(state==TicketState.ZERO||entryCountBefore!=null&&count!=null&&count<entryCountBefore);
        boolean ignored=found==DuelEngine.Screen.ENTRY&&state==TicketState.AVAILABLE&&SystemClock.uptimeMillis()-entryAcceptedAt>=2200;
        if(ready||charged||ignored){entryAcceptedAt=-1;entryCountBefore=null;policy.settleAdmission(ready||charged);}
    }
    private synchronized void clearAdmission(){entryAcceptedAt=-1;entryCountBefore=null;entryAvailability=TicketState.UNKNOWN;}
    private void releaseOwner(){geometryPendingStart=null;clearManualEntry();commandEpoch++;boutGeneration++;startedGeneration=-1;pendingStart=null;inputGate.endCombat();touch.stop();engine.reset();tickets.reset();clearAdmission();clearTownReturn();boutEndedAt=-1;townDepartureTarget=null;lastAux="";lastAuxAt=-100000;main.removeCallbacks(securityTick);}

    public void pauseForQuiz(){clearManualEntry();pendingStart=null;geometryPendingStart=null;quizPaused=true;commandEpoch++;inputGate.endCombat();engine.endCombat();touch.stop();tickets.reset();entryAvailability=TicketState.UNKNOWN;clearTownReturn();}
    /** Capture failure revokes menus, not an already completed START input clock. */
    public void onUnavailable(){clearManualEntry();commandEpoch++;tickets.reset();entryAvailability=TicketState.UNKNOWN;clearTownReturn();if(policy.active()){refreshSecurity();touch.refreshCombat();}}
    public void reset(){
        session=PopoService.access$5(service).token();commandEpoch++;sceneEpoch++;capturedAt=-1;scene=DuelEngine.Screen.UNKNOWN;quizPaused=false;gameWasConfirmed=false;verifiedViewport=null;gameWindowId=-1;
        geometryUnverified=false;geometryGeneration++;geometryChangedAt=-1;probedGeometryGeneration=-1;
        width=0;height=0;viewport=new Rect();overlay=new Rect();
        boutGeneration++;startedGeneration=-1;boutEndedAt=-1;pendingStart=null;geometryPendingStart=null;
        latestFrameAt=-1;manualEntryLatestAt=-1;departedAdmission=false;clearManualEntry();
        policy.reset();engine.reset();tickets.reset();inputGate.stop();touch.stop();
        clearAdmission();
        if(PopoService.access$5(service).running())inputGate.begin();
        main.removeCallbacks(securityTick);clearTownReturn();townReturnLatestAt=-1;townDepartureTarget=null;lastAux="";lastAuxAt=-100000;
    }
    public void close(){closed=true;reset();DuelSnapshot.unregister(service);foregroundWorker.shutdownNow();inputThread.quitSafely();}
    public void onAccessibilityEvent(AccessibilityEvent event){
        if(policy.active()&&(event.getEventType()==AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED||event.getEventType()==AccessibilityEvent.TYPE_WINDOWS_CHANGED)){
            inputGate.observeForeground(CombatInputGate.Foreground.UNKNOWN);
            // BOUNDS is also emitted for loading/battle UI transitions with an
            // unchanged viewport. The asynchronous verified-window probe below
            // revokes the mapping only when its actual bounds differ; metadata
            // alone must not stop and then require scene recognition to rearm.
            CharSequence pkg=event.getPackageName(),cls=event.getClassName();
            if(pkg!=null&&cls!=null&&service.getPackageName().contentEquals(pkg)&&"com.cq.popo.MultiActivity".contentEquals(cls)){
                clearManualEntry();pendingStart=null;geometryPendingStart=null;inputGate.observeForeground(CombatInputGate.Foreground.OTHER);commandEpoch++;touch.stop();
            }
            refreshSecurity();
        }
    }
    /** Preserve original checks when idle; only verified duel ownership can tolerate unknown metadata. */
    public boolean acceptsHost(int requested,String candidate){
        if(PopoService.access$5(service).accepts(requested,candidate))return true;
        if(!policy.active()||!requestCurrent(requested)||!screenOn())return false;
        refreshSecurity();return inputGate.mayObserveGame();
    }
    private void ensureMonitor(){main.removeCallbacks(securityTick);main.postDelayed(securityTick,250);}
    private final Runnable securityTick=new Runnable(){public void run(){
        if(closed||!policy.active()||!validSession())return;
        refreshSecurity();touch.refreshCombat();main.postDelayed(this,250);
    }};
    private void refreshSecurity(){
        if(closed)return;
        if(!screenOn()){clearManualEntry();pendingStart=null;geometryPendingStart=null;inputGate.observeForeground(CombatInputGate.Foreground.OTHER);touch.stop();return;}
        requestForeground();
        if(!inputGate.mayObserveGame())touch.stop();
        Rect controls=service.canonicalOverlay();
        overlay=controls==null?new Rect():new Rect(controls);

    }
    private void requestForeground(){
        if(closed||!validSession())return;
        if(foregroundBusy){foregroundAgain=true;return;}
        foregroundBusy=true;foregroundAgain=false;
        final int requested=session;
        final long observation=inputGate.observationEpoch();
        final long mappingGeneration=geometryGeneration;
        final long probeStartedAt=SystemClock.uptimeMillis();
        final String target=PopoService.access$5(service).target();
        foregroundWorker.execute(()->{
            final CombatInputGate.Foreground found=probeForeground(target);
            final int foundWindow=probeWindowId;
            Rect readBounds=null;
            if(found==CombatInputGate.Foreground.GAME)try{readBounds=new Rect(service.quizCurrentBounds());}catch(RuntimeException ignored){}
            final Rect foundBounds=readBounds;
            main.post(()->{
                foregroundBusy=false;
                if(closed)return;
                boolean currentProbe=requestCurrent(requested)&&session==requested&&inputGate.observationEpoch()==observation;
                // Revoke an old mapping before making GAME commands eligible.
                if(currentProbe&&found==CombatInputGate.Foreground.GAME&&foundBounds!=null&&!foundBounds.isEmpty()&&
                        !viewport.isEmpty()&&!viewport.equals(foundBounds)){
                    invalidateGeometry(false);
                }
                boolean accepted=currentProbe&&inputGate.observeForeground(observation,found);
                if(accepted&&found==CombatInputGate.Foreground.GAME){
                    gameWasConfirmed=true;gameWindowId=foundWindow;
                    if(foundBounds!=null&&!foundBounds.isEmpty()){
                        verifiedViewport=foundBounds;
                        if(geometryUnverified&&mappingGeneration==geometryGeneration&&probeStartedAt>=geometryChangedAt)
                            probedGeometryGeneration=mappingGeneration;
                    }
                }
                if(accepted&&found==CombatInputGate.Foreground.OTHER){clearManualEntry();pendingStart=null;geometryPendingStart=null;commandEpoch++;touch.stop();}
                if(accepted&&policy.active()){restoreStartedCombat();touch.refreshCombat();}
                if(validSession()&&(foregroundAgain||!accepted)){foregroundAgain=false;requestForeground();}
            });
        });
    }
    /** Mapping revocation preserves paid admission and an already authorized bout. */
    public void onGeometryChanged(){invalidateGeometry(true);refreshSecurity();}
    private void invalidateGeometry(boolean newerEvent){
        clearManualEntry();
        StartAttempt accepted=pendingStart;
        if(accepted!=null&&accepted.acceptedAt>=0)geometryPendingStart=accepted;
        pendingStart=null;
        if(!geometryUnverified||newerEvent){
            geometryUnverified=true;geometryGeneration++;geometryChangedAt=SystemClock.uptimeMillis();probedGeometryGeneration=-1;
            inputGate.observeForeground(CombatInputGate.Foreground.UNKNOWN);
        }
        commandEpoch++;capturedAt=-1;inputGate.endCombat();engine.endCombat();touch.stop();clearTownReturn();
    }
    /** Runs on foregroundWorker; a different pane may be the focused application. */
    private CombatInputGate.Foreground probeForeground(String target){
        probeWindowId=-1;
        try{
            if(!service.windowVisible())return CombatInputGate.Foreground.OTHER;
            probeWindowId=service.windowId();
            return probeWindowId>=0?CombatInputGate.Foreground.GAME:CombatInputGate.Foreground.OTHER;
        }catch(RuntimeException ignored){return CombatInputGate.Foreground.UNKNOWN;}
    }
}

package com.cq.popo;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;
import android.content.ContextWrapper;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Path;
import android.graphics.Rect;
import android.os.Handler;
import android.os.SystemClock;
import android.view.accessibility.AccessibilityEvent;
import android.widget.LinearLayout;
import com.cq.duel.TouchController;
import com.cq.popo.core.Action;
import com.cq.popo.core.Controller;
import com.cq.popo.core.Observation;
import com.cq.popo.core.Recognizer;
import com.cq.popo.core.RgbImage;
import com.cq.popo.core.SessionGate;
import java.util.Map;
import java.util.Random;

/** One pane's compatibility facade. Only MultiService is an Android service. */
public final class PopoService extends ContextWrapper {
    final MultiService host;
    public final int slot;
    private final Handler main;
    private final Controller controller=new Controller();
    private final DelegateCountDrag delegateCount=new DelegateCountDrag();
    private final ShopScanGuard shopGuard=new ShopScanGuard();
    private final SessionGate gate=new SessionGate();
    private final QuizSnapshot.Recognition recognition=new QuizSnapshot.Recognition();
    private final PopoQuizBridge quizBridge;
    private final PopoDuelBridge duelBridge;
    private final PopoTownGesture townGesture;
    private final Random entropy=new Random();
    private volatile Recognizer recognizer;
    private volatile ShopViewportAdapter shopViewport;
    private volatile FarmBattleAdapter farmBattle;
    private volatile ChallengeStageAdapter challengeStages;
    private volatile TownMerchantAdapter townMerchant;
    private volatile int targetStage=3;
    private volatile PaneGeometry geometry;
    private volatile PaneOcclusion occlusion;
    private volatile long generation=1;
    private volatile boolean visible;
    private volatile String packageName="";
    private volatile int windowId=-1;
    private volatile long dueAt;
    private long farmReadyAfter;
    private long actionEpoch;
    private String status="게임 창 연결 대기",lastFrameTrace="",lastOwner="";
    private PendingFarm pendingFarm;

    PopoService(MultiService host,int slot){
        super(host);this.host=host;this.slot=slot;main=host.mainHandler();
        SharedPreferences saved=getSharedPreferences("state",0);
        controller.cycles=saved.getInt("cycles",0);controller.tickets=saved.getInt("tickets",0);controller.keys=saved.getInt("keys",0);
        targetStage=saved.getInt("target_stage",3);controller.setTargetStage(ChallengeStages.coreStage(targetStage));
        quizBridge=new PopoQuizBridge(this);duelBridge=new PopoDuelBridge(this);townGesture=new PopoTownGesture(this);
    }
    public SharedPreferences getSharedPreferences(String name,int mode){return super.getSharedPreferences(name+"-slot"+slot,mode);}
    void templates(Map<String,RgbImage> templates){templates(templates,new ShopViewportAdapter(templates));}
    void templates(Map<String,RgbImage> templates,ShopViewportAdapter prepared){shopViewport=prepared;farmBattle=new FarmBattleAdapter(templates);challengeStages=new ChallengeStageAdapter(templates);townMerchant=new TownMerchantAdapter(templates);recognizer=new Recognizer(templates);status("준비 완료 · 게임 화면에서 시작");}
    public QuizSnapshot.Recognition quizRecognition(){return recognition;}
    public long generation(){return generation;}
    public PaneGeometry geometry(){return geometry;}
    public boolean windowVisible(){return visible&&geometry!=null;}
    public int windowId(){return windowId;}
    String selectedPackage(){return packageName;}
    public boolean running(){return gate.running();}
    public String statusText(){return status;}
    public int cycles(){return controller.cycles;}
    public int tickets(){return controller.tickets;}
    public int keys(){return controller.keys;}
    long dueAt(){return dueAt;}
    boolean wantsCapture(long now){return running()&&windowVisible()&&now>=dueAt;}
    long farmOwnership(){return actionEpoch;}
    public Rect quizCurrentBounds(){return windowVisible()?new Rect(0,0,1170,540):new Rect();}
    public boolean physicalAllowed(){return running()&&windowVisible()&&host.slotAllowed(this);}
    public boolean isSafePath(Path canonical){
        PaneGeometry g=geometry;
        return g!=null&&g.containsCanonicalPath(canonical)&&host.pathAvoidsOverlay(g.canonicalToScreen(canonical))&&host.pathAvoidsOcclusion(this,g.canonicalToScreen(canonical));
    }
    public boolean submitGesture(GestureDescription gesture,AccessibilityService.GestureResultCallback callback,
            Handler callbackHandler,Runnable accepted,TouchController.Guard guard,boolean repeat){
        return host.broker().submit(this,gesture,callback,callbackHandler,accepted,guard,repeat);
    }
    /** Legacy callers still pass through the same shared broker and pane generation checks. */
    public boolean dispatchGesture(GestureDescription gesture,AccessibilityService.GestureResultCallback callback,Handler handler){
        return submitGesture(gesture,callback,handler,null,()->physicalAllowed(),false);
    }
    void bind(GameWindowPolicy.Candidate candidate){
        stopRun();packageName=candidate.packageName;windowId=candidate.id;
        geometry=new PaneGeometry(new Rect(candidate.left,candidate.top,candidate.right,candidate.bottom));visible=true;generation++;
        status("창 연결 완료 · 시작을 누르세요");
    }
    void updateOcclusion(PaneOcclusion next){
        PaneOcclusion before=occlusion;occlusion=next;
        if(before!=null&&(next==null||!before.sameMask(next))){
            cancelFarm(true);generation++;host.broker().cancel(this);quizBridge.reset();recognition.resetRecognition();townGesture.reset();duelBridge.onUnavailable();controller.onUnavailable();
        }
    }
    /** Identity is immutable until an explicit bind. Bounds may change under that identity. */
    void updateWindow(GameWindowPolicy.Candidate candidate,boolean unobscured){
        boolean nextVisible=candidate!=null&&unobscured;
        boolean recovered=!visible&&nextVisible;
        PaneGeometry next=candidate==null?geometry:new PaneGeometry(new Rect(candidate.left,candidate.top,candidate.right,candidate.bottom));
        boolean changed=(geometry==null&&next!=null)||(geometry!=null&&next!=null&&!geometry.windowBounds().equals(next.windowBounds()));
        if(visible!=nextVisible||changed){
            cancelFarm(true);generation++;host.broker().cancel(this);quizBridge.reset();recognition.resetRecognition();townGesture.reset();
            if(changed)duelBridge.onGeometryChanged();else if(!nextVisible)duelBridge.onUnavailable();
            controller.onUnavailable();
        }
        geometry=next;visible=nextVisible;
        if(running()&&!nextVisible)status("선택한 게임 창 대기 · 자동 입력 보류");
        else if(running()&&recovered)status("게임 화면 확인 중");
    }
    public void startRun(){
        if(running())return;
        if(recognizer==null){status("인식 자료 준비 중");return;}
        if(windowId<0||geometry==null){status("창 연결에서 표시 중인 크퀘 창을 선택하세요");return;}
        if(!host.broker().ready()&&!host.broker().reset()){status("이전 터치 해제 확인 중 · 잠시 뒤 시작하세요");return;}
        host.trace("run"+slot,"start window="+windowId+" pkg="+packageName+" visible="+windowVisible());
        generation++;actionEpoch++;host.broker().cancel(this);recognizer.resetTracking();targetStage=getSharedPreferences("state",0).getInt("target_stage",3);controller.setTargetStage(ChallengeStages.coreStage(targetStage));
        controller.start();delegateCount.reset();shopGuard.reset();gate.start(packageName);quizBridge.reset();recognition.resetRecognition();duelBridge.reset();townGesture.reset();farmReadyAfter=0;dueAt=SystemClock.uptimeMillis();
        status(windowVisible()?"게임 화면 확인 중":"선택한 게임 창 대기 · 자동 재시도");host.wakeCapture();
    }
    public void stopRun(){
        host.trace("run"+slot,"stop");gate.stop();generation++;actionEpoch++;cancelFarm(false);host.broker().cancel(this);
        controller.stop();delegateCount.reset();shopGuard.reset();quizBridge.reset();recognition.resetRecognition();duelBridge.reset();townGesture.reset();persist();status("정지");
    }
    public void stopAndHidePanel(){stopRun();}
    public void setTargetStage(int stage){targetStage=stage;controller.setTargetStage(ChallengeStages.coreStage(stage));getSharedPreferences("state",0).edit().putInt("target_stage",stage).apply();}
    public void resetCounters(){controller.resetCounters();persist();host.refreshPanel();}
    public boolean duelIsActive(){return duelBridge.active();}
    public void duelPauseForQuiz(){actionEpoch++;cancelFarm(false);townGesture.reset();duelBridge.pauseForQuiz();}
    public boolean duelAccepts(int token,String candidate){return duelBridge.acceptsHost(token,candidate);}
    public void onAccessibilityEvent(AccessibilityEvent event){duelBridge.onAccessibilityEvent(event);}
    void close(){stopRun();duelBridge.close();}
    FrameRequest frameRequest(){return new FrameRequest(this,gate.token(),generation,geometry,canonicalOverlay());}
    public Rect canonicalOverlay(){
        PaneGeometry g=geometry;Rect overlay=host.overlayBounds();
        if(g==null||overlay.isEmpty())return new Rect();
        Rect content=g.contentBounds();if(!overlay.intersect(content))return new Rect();
        return new Rect((int)Math.floor(g.canonicalX(overlay.left)),(int)Math.floor(g.canonicalY(overlay.top)),
                (int)Math.ceil(g.canonicalX(overlay.right)),(int)Math.ceil(g.canonicalY(overlay.bottom)));
    }
    static final class FrameRequest {
        final PopoService pane;final int token,stageChoice;final long generation;final PaneGeometry geometry;final Rect controls;
        final QuizCaptureSession.Token quizToken;final PaneOcclusion coverage;
        volatile long capturedAt;
        volatile float farmOffsetX;
        /** ShopScanGuard.Sample of the card area, only for SHOP frames. Typed as
         *  Object so this request stays independent of the farm core classes. */
        volatile Object shopSample;
        volatile String rawFarmScreen="not-inspected";
        volatile boolean analysisQueued;
        FrameRequest(PopoService pane,int token,long generation,PaneGeometry geometry,Rect controls){
            this.pane=pane;this.token=token;this.stageChoice=pane.targetStage;this.generation=generation;this.geometry=geometry;this.controls=controls;this.coverage=pane.occlusion;
            quizToken=pane.recognition.captureToken(token,new Rect(0,0,1170,540),controls);
        }
        boolean current(){return pane.running()&&pane.gate.token()==token&&pane.generation==generation&&pane.windowVisible()&&coverage!=null&&pane.host.frameMaskCurrent(pane,coverage);}
    }
    /** Serialized capture worker only; stateful business decisions remain on the main Handler. */
    Observation inspect(FrameRequest request,Bitmap canonical,Bitmap nativeContent,long capturedAt){
        if(!request.current())return null;
        request.capturedAt=capturedAt;
        Rect bounds=new Rect(0,0,1170,540);
        QuizSnapshot quiz=recognition.capture(canonical,bounds,request.controls,capturedAt,request.quizToken);
        Observation observation;
        if(quiz.observation.present)observation=new Observation(Observation.Screen.UNKNOWN);
        else {
            int width=Math.round(1170f*354.5f/540f);
            Bitmap farm=Bitmap.createScaledBitmap(canonical,width,355,true);
            try{
                int[] pixels=new int[width*355];farm.getPixels(pixels,0,width,0,0,width,355);
                RgbImage rgb=new RgbImage(width,355,pixels);
                Rect controls=request.controls;
                if(!controls.isEmpty())rgb.maskRect(Math.max(0,controls.left*width/1170),Math.max(0,controls.top*355/540),Math.min(width,(controls.right*width+1169)/1170),Math.min(355,(controls.bottom*355+539)/540));
                observation=recognizer.inspect(rgb);request.rawFarmScreen=observation.screen.name();
                ShopViewportAdapter adapter=shopViewport;
                if(adapter!=null){ShopViewportAdapter.Result result=adapter.inspect(rgb,observation);observation=result.observation;request.farmOffsetX=result.offsetX;}
                FarmBattleAdapter battle=farmBattle;if(battle!=null)observation=battle.refine(rgb,observation);
                ChallengeStageAdapter stages=challengeStages;if(stages!=null)observation=stages.refine(rgb,observation,request.stageChoice);
                TownMerchantAdapter merchant=townMerchant;if(merchant!=null)observation=merchant.refine(rgb,observation);
                if(observation.screen==Observation.Screen.SHOP)request.shopSample=ShopScanGuard.capture(rgb,request.farmOffsetX);
            }finally{if(farm!=canonical)farm.recycle();}
        }
        observation.quiz=quiz;
        observation.duel=DuelSnapshot.capture(this,canonical,nativeContent,request.token,capturedAt,request.controls,observation.screen==Observation.Screen.RECOVERY);
        return request.current()?observation:null;
    }
    void frameReady(FrameRequest request,Observation observation){
        if(!request.current()){host.trace("frame"+slot,"discarded current=false");return;}
        if(observation==null){unavailable("화면 판독 재확인 중",450);return;}
        if(request.capturedAt<=0||SystemClock.uptimeMillis()-request.capturedAt>=1800){deferCapture("화면 판독 지연 · 자동 재시도",450);return;}
        if(!physicalAllowed()){unavailable("창 상태 재확인 중 · 자동 재시도",450);return;}
        traceFrameState(observation,request);
        Rect bounds=new Rect(0,0,1170,540);
        if(quizBridge.onFrame(request.token,observation,bounds)){
            if(quizBridge.ownsInput()){traceOwner("quiz");actionEpoch++;cancelFarm(false);townGesture.reset();}
            else {traceOwner("frame-wait");deferCapture("최신 게임 화면 대기",300);}
            return;
        }
        if(duelBridge.onFrame(request.token,observation,bounds)){traceOwner("duel");actionEpoch++;cancelFarm(false);townGesture.reset();return;}
        if(DuelMenuProtection.protects(observation.duel,request.token,SystemClock.uptimeMillis())){
            traceOwner("duel-menu-protected");actionEpoch++;cancelFarm(false);townGesture.reset();controller.onUnavailable();
            status(DuelSettings.enabled(this)?"결투장 화면 확인 중 · 자동 재시도":"결투 OFF · 결투장 화면 유지");schedule(350);return;
        }
        traceOwner("farm");
        if(request.stageChoice!=targetStage&&(ChallengeStages.east(request.stageChoice)||ChallengeStages.east(targetStage))){schedule(100);return;}
        if(pendingFarm!=null){
            // A dispatched gesture can change the screen before its completion
            // callback. That animation is not proof that the input was cancelled.
            if(!pendingFarm.accepted&&!pendingFarm.fence.observe(observation.screen.name()))pendingFarm.finish(false,true);
            else schedule(350);
            return;
        }
        if(townGesture.onObservation(observation.screen)){schedule(350);return;}
        // A capture already being analyzed can return after gesture completion.
        // Its old SHOP must not clear the selected product while BUY is opening.
        if(request.capturedAt<farmReadyAfter){schedule((int)Math.max(100,farmReadyAfter-SystemClock.uptimeMillis()));return;}
        long guardNow=SystemClock.uptimeMillis();
        shopGuard.beforeCore(controller,observation,(ShopScanGuard.Sample)request.shopSample,"SHOP".equals(request.rawFarmScreen),request.farmOffsetX,guardNow);
        Action action=delegateCount.next(controller,SystemClock.elapsedRealtime(),observation);
        action=shopGuard.afterCore(observation,action,guardNow);
        String guardNote=shopGuard.note();if(!guardNote.isEmpty())host.trace("shop-scroll"+slot,"guard "+guardNote);
        ChallengeStageAdapter stages=challengeStages;if(stages!=null)action=stages.relabel(action,observation,targetStage);persist();
        getSharedPreferences("state",0).edit().putString("screen",observation.screen.name()).apply();
        if(observation.screen==Observation.Screen.SHOP||observation.screen==Observation.Screen.BUY)host.trace("shop-scroll"+slot,"decision screen="+observation.screen+" kind="+action.kind+" target="+action.target+" tickets="+controller.tickets+" keys="+controller.keys+" cycles="+controller.cycles+" frameAge="+(SystemClock.uptimeMillis()-request.capturedAt)+" offset="+request.farmOffsetX);
        host.trace("action"+slot,"screen="+observation.screen+" kind="+action.kind+" target="+action.target+" x="+action.x+" y="+action.y+" x2="+action.x2+" y2="+action.y2+" farmOffsetX="+request.farmOffsetX+" message="+action.message);status(action.message);
        if(action.kind==Action.Kind.NONE){schedule(action.delay);return;}
        if(townGesture.onAction(request.token,action,bounds,observation.width,observation.height))return;
        if(shopGuard.virtual(observation,action)){
            // Bounded merchant visit: no further list scrolling. The core reads the
            // next frame as an unchanged rail and closes through its own path.
            host.trace("shop-scroll"+slot,"guard virtual-swipe");schedule(350);return;
        }
        boolean canonical=shopGuard.canonicalTap(action);
        pendingFarm=new PendingFarm(request.token,action,canonical?1170f:observation.width,canonical?540f:observation.height,request.capturedAt,observation.screen.name(),canonical?0f:request.farmOffsetX,ChallengeStageAdapter.stageSelection(observation));
        main.postDelayed(pendingFarm,200+entropy.nextInt(601));schedule(350);
    }
    private void traceOwner(String owner){if(!owner.equals(lastOwner)){lastOwner=owner;host.trace("duel"+slot,"owner="+owner);}}
    private void traceFrameState(Observation observation,FrameRequest request){
        DuelSnapshot duel=observation.duel;
        String state="enabled="+DuelSettings.enabled(this)+" active="+duelIsActive()+" farm="+observation.screen+" rawFarm="+request.rawFarmScreen+" farmOffsetX="+request.farmOffsetX+" duel="+(duel==null?"not-captured":duel.observation.screen)+" quiz="+(observation.quiz!=null&&observation.quiz.observation.present);
        if(observation.screen==Observation.Screen.SHOP||observation.screen==Observation.Screen.BUY){StringBuilder products=new StringBuilder();for(Observation.Product product:observation.products)products.append(product.type).append('@').append(product.x).append(',').append(product.y).append(';');state+=" itemType="+observation.itemType+" products="+products;}
        if(observation.has("merchantTimer")){Observation.Point popo=observation.p("popo");state+=" merchantTimer=true timer="+observation.has("timer")+" popo="+(popo==null?"none":popo.x+","+popo.y);}
        if(!state.equals(lastFrameTrace)){lastFrameTrace=state;host.trace("duel"+slot,state+(duel==null?"":" confidence="+duel.observation.confidence+" tickets="+duel.observation.ticketState));}
    }
    private void deferCapture(String message,int delay){
        host.trace("unavailable"+slot,message+" deferredCapture=true visible="+windowVisible()+" generation="+generation);
        quizBridge.suspend();duelBridge.onUnavailable();controller.onUnavailable();status(message);schedule(delay);
    }
    void unavailable(String message,int delay){
        host.trace("unavailable"+slot,message+" visible="+windowVisible()+" generation="+generation);quizBridge.suspend();duelBridge.onUnavailable();controller.onUnavailable();status(message);schedule(delay);
    }
    void schedule(int delay){dueAt=SystemClock.uptimeMillis()+Math.max(100,delay);host.wakeCapture();}
    /** Quiz only: also wake the shared capture loop exactly at dueAt instead of the next 350ms tick. */
    void scheduleQuizCapture(int delay){schedule(delay);host.wakeCaptureAt(dueAt);}
    void status(String message){if(message!=null&&!message.isEmpty()){if(!message.equals(status))host.trace("action"+slot,"status="+message);status=message;}host.refreshPanel();}
    private void persist(){getSharedPreferences("state",0).edit().putInt("cycles",controller.cycles).putInt("tickets",controller.tickets).putInt("keys",controller.keys).apply();}
    private void cancelFarm(boolean rollback){PendingFarm old=pendingFarm;if(old!=null)old.finish(false,rollback);}
    private final class PendingFarm implements Runnable {
        final int token,stageChoice;final boolean stageSelection;final Action action;final float width,height,offsetX;
        final PaneActionFence fence;
        final Runnable watchdog=()->finish(false,true);
        boolean finished;volatile boolean accepted;
        PendingFarm(int token,Action action,float width,float height,long capturedAt,String screen,float offsetX){this(token,action,width,height,capturedAt,screen,offsetX,false);}
        PendingFarm(int token,Action action,float width,float height,long capturedAt,String screen,float offsetX,boolean stageRoute){this.token=token;this.stageChoice=targetStage;this.stageSelection=stageRoute||"CHALLENGE".equals(screen)||"STAGE".equals(screen);this.action=action;this.width=width;this.height=height;this.offsetX=offsetX;this.fence=new PaneActionFence(token,generation,actionEpoch,capturedAt,screen);}
        private float farmX(float x){return (x-offsetX)*1170/width;}
        private void rejected(String reason){host.trace("farm-result"+slot,"before-submit reason="+reason+" target="+action.target+" farmOffsetX="+offsetX);finish(false,true);}
        boolean fresh(){return fence.fresh(SystemClock.uptimeMillis());}
        boolean current(){return pendingFarm==this&&(!stageSelection||stageChoice==targetStage||!ChallengeStages.east(stageChoice)&&!ChallengeStages.east(targetStage))&&fence.owns(gate.token(),generation,actionEpoch,gate.running(),duelIsActive());}
        public void run(){
            if(finished)return;
            if(!current()){rejected("owner-or-generation");return;}
            if(!fence.sceneCurrent()){rejected("scene-changed");return;}
            if(!fresh()){rejected("source-frame-age");return;}
            if(!physicalAllowed()){rejected("physical-guard");return;}
            if(width<=0||height<=0){rejected("dimensions");return;}
            boolean countDrag=DelegateCountDrag.isControlDrag(action);
            float dx=countDrag?0:entropy.nextInt(5)-2,dy=countDrag?0:entropy.nextInt(5)-2;
            float x=farmX(action.x)+dx,y=action.y*540/height+dy;
            Path path=new Path();path.moveTo(x,y);
            if(action.kind==Action.Kind.SWIPE)path.lineTo(farmX(action.x2)+dx,action.y2*540/height+dy);
            if(!isSafePath(path)){rejected("covered-or-outside-content");return;}
            try{
                GestureDescription gesture=new GestureDescription.Builder().addStroke(new GestureDescription.StrokeDescription(path,0,Math.max(1,action.duration))).build();
                main.postDelayed(watchdog,Math.max(1500,action.duration+3000));
                if(!submitGesture(gesture,new AccessibilityService.GestureResultCallback(){
                    public void onCompleted(GestureDescription g){finish(true,true);}
                    public void onCancelled(GestureDescription g){finish(false,true);}
                },main,()->{
                    if(current())accepted=true;
                },()->current()&&(accepted||fence.sceneCurrent()&&fresh())&&physicalAllowed(),false))finish(false,true);
            }catch(RuntimeException failure){finish(false,true);}
        }
        void finish(boolean delivered,boolean rollback){
            if(finished)return;host.trace("farm-result"+slot,"delivered="+delivered+" rollback="+rollback+" current="+current());finished=true;main.removeCallbacks(this);main.removeCallbacks(watchdog);
            boolean current=current();if(pendingFarm==this)pendingFarm=null;
            delegateCount.onFinished(action,delivered&&current);
            if(current)shopGuard.onFinished(action,delivered);
            if(!current)return;
            if(!delivered&&rollback)controller.onActionCancelled(action);
            if(delivered&&rollback)farmReadyAfter=SystemClock.uptimeMillis()+Math.max(100,action.delay);
            if(rollback)schedule(delivered?action.delay:350);
        }
    }
    static LinearLayout access$2(PopoService service){return null;}
    static Handler access$4(PopoService service){return service.main;}
    static SessionGate access$5(PopoService service){return service.gate;}
    static void access$6(PopoService service,boolean processing){}
    static String access$7(PopoService service){return service.windowVisible()?service.packageName:"";}
    static void access$8(PopoService service,String message,int delay){service.unavailable(message,delay);}
    static Controller access$9(PopoService service){return service.controller;}
    static void access$10(PopoService service,String message){service.status(message);}
    static void access$11(PopoService service,int delay){service.schedule(delay);}
}

package com.cq.duel;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.AccessibilityServiceInfo;
import android.graphics.Bitmap;
import android.content.res.Configuration;
import android.util.DisplayMetrics;
import android.util.Log;
import android.graphics.Color;
import android.graphics.PixelFormat;
import android.graphics.drawable.GradientDrawable;
import android.hardware.HardwareBuffer;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Display;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityWindowInfo;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.cq.duel.core.*;
import com.cq.duel.hooks.*;
import java.io.IOException;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public final class DuelService extends AccessibilityService {
    public static volatile DuelService instance;
    public static volatile String status="접근성 서비스를 켜주세요";
    public static volatile TicketState lastTicketState=TicketState.UNKNOWN;
    public static volatile boolean running;
    private final Handler main=new Handler(Looper.getMainLooper());
    private final ExecutorService worker=Executors.newSingleThreadExecutor();
    private final ExecutorService foregroundWorker=Executors.newSingleThreadExecutor();
    private final DuelEngine engine=new DuelEngine();
    private final TicketConsensus tickets=new TicketConsensus();
    private final InputLease lease=new InputLease();
    private final CombatInputGate inputGate=new CombatInputGate();
    private final ModuleRegistry modules=new ModuleRegistry();
    private HandlerThread gestureThread;
    private Vision vision;
    private TouchController touch;
    private Config config;
    private final AsyncFrameGate frames=new AsyncFrameGate();
    private int width,height;
    private volatile long sceneEpoch,commandEpoch;
    private volatile DuelEngine.Screen lastScene=DuelEngine.Screen.UNKNOWN;
    private boolean foregroundBusy,foregroundAgain;
    private String eventPackage="";
    private int eventWindow=-1;
    private volatile ExternalModule activeModule;
    private WindowManager wm;
    private LinearLayout overlay;
    private TextView overlayText;
    private WindowManager.LayoutParams overlayParams;
    @Override protected void onServiceConnected(){
        instance=this;status="준비됨 · 앱에서 시작해주세요";
        gestureThread=new HandlerThread("cq-duel-gesture-clock");gestureThread.start();
        touch=new TouchController(this,new Handler(gestureThread.getLooper()),
            ()->frames.isOpen()&&instance==DuelService.this&&running&&inputGate.commandsAllowed()&&lease.fresh(SystemClock.uptimeMillis()),
            ()->frames.isOpen()&&instance==DuelService.this&&running&&inputGate.combatAllowed(),
            message->Log.d("CQ_DuelInput",message));
        try{vision=new Vision(path->getAssets().open(path));}catch(IOException e){status="화면 자료 읽기 실패: "+e.getMessage();}
    }
    public void start(Config value){
        if(!frames.isOpen()||instance!=DuelService.this)return;
        stop();config=value;
        if(!config.valid()){setStatus("게임과 좌표 설정을 확인해주세요");return;}
        if(vision==null){setStatus("화면 자료가 준비되지 않았습니다");return;}
        running=true;frames.invalidate();inputGate.begin();engine.reset();tickets.reset();lastTicketState=TicketState.UNKNOWN;
        sceneEpoch=0;commandEpoch++;lastScene=DuelEngine.Screen.UNKNOWN;
        eventPackage="";eventWindow=-1;showOverlay();setStatus("선택한 게임의 가로 화면 대기");requestForeground();main.post(captureLoop);
    }
    public void stop(){
        boolean owns=instance==DuelService.this;if(owns)running=false;frames.invalidate();inputGate.stop();main.removeCallbacks(captureLoop);
        if(touch!=null)touch.stop();invalidateCommands();width=0;height=0;engine.reset();removeOverlay();if(owns)setStatus("중지됨");
    }
    private void setStatus(String s){status=s;if(overlayText!=null)overlayText.setText(lastTicketState.label+"\n"+s);}

    /** Runs only on foregroundWorker, never on the UI or input scheduler. */
    private CombatInputGate.Foreground probeForeground(String target,String hintPackage,int hintWindow){
        try{
            List<AccessibilityWindowInfo> windows=getWindows();
            if(windows!=null)for(AccessibilityWindowInfo w:windows){
                if(w.getType()!=AccessibilityWindowInfo.TYPE_APPLICATION||(!w.isActive()&&!w.isFocused()))continue;
                AccessibilityNodeInfo root=w.getRoot();
                CharSequence value=root==null?null:root.getPackageName();
                String pkg=value==null?"":value.toString();
                if(pkg.isEmpty() && w.getId()==hintWindow)pkg=hintPackage;
                CombatInputGate.Foreground found=ForegroundPolicy.classify(target,pkg,ForegroundPolicy.Kind.APPLICATION,true);
                if(found!=CombatInputGate.Foreground.UNKNOWN)return found;
            }
            AccessibilityNodeInfo root=getRootInActiveWindow();
            if(root!=null){
                AccessibilityWindowInfo owner=null;
                if(windows!=null)for(AccessibilityWindowInfo w:windows)if(w.getId()==root.getWindowId()){owner=w;break;}
                if(owner==null)owner=root.getWindow();
                ForegroundPolicy.Kind kind=owner==null?ForegroundPolicy.Kind.UNKNOWN:
                    owner.getType()==AccessibilityWindowInfo.TYPE_APPLICATION?ForegroundPolicy.Kind.APPLICATION:ForegroundPolicy.Kind.NON_APPLICATION;
                CharSequence value=root.getPackageName();
                return ForegroundPolicy.classify(target,value==null?"":value.toString(),kind,owner!=null&&(owner.isActive()||owner.isFocused()));
            }
        }catch(RuntimeException ignored){}
        return CombatInputGate.Foreground.UNKNOWN;
    }
    private void requestForeground(){
        if(!frames.isOpen()||instance!=DuelService.this||!running||config==null)return;
        if(foregroundBusy){foregroundAgain=true;return;}
        foregroundBusy=true;foregroundAgain=false;
        final int token=frames.token();final long observation=inputGate.observationEpoch();
        final String target=config.gamePackage,hint=eventPackage;final int hintWindow=eventWindow;
        foregroundWorker.execute(()->{
            final CombatInputGate.Foreground found=probeForeground(target,hint,hintWindow);
            main.post(()->{
                foregroundBusy=false;
                if(!frames.isOpen()||instance!=DuelService.this)return;
                boolean accepted=running&&frames.current(token)&&inputGate.observeForeground(observation,found);
                if(accepted&&found==CombatInputGate.Foreground.OTHER)leaveGame();
                if(running&&(foregroundAgain||!accepted)){foregroundAgain=false;requestForeground();}
            });
        });
    }
    private void leaveGame(){
        Log.i("CQ_DuelInput","stop: verified foreign application");
        frames.invalidate();main.removeCallbacks(captureLoop);if(running)main.postDelayed(captureLoop,450);
        inputGate.endCombat();engine.endCombat();if(touch!=null)touch.stop();invalidateCommands();setStatus("선택한 게임 화면 대기");
    }
    private final Runnable captureLoop=new Runnable(){public void run(){
        if(!frames.isOpen()||instance!=DuelService.this||!running)return;
        requestForeground();
        if(!inputGate.mayObserveGame()){
            invalidateCommands();setStatus("선택한 게임 화면 대기");main.postDelayed(this,600);return;
        }
        final int token=frames.token();
        try{takeScreenshot(Display.DEFAULT_DISPLAY,worker,new TakeScreenshotCallback(){
            @Override public void onSuccess(ScreenshotResult result){
                Bitmap full=null,small=null;HardwareBuffer buffer=result.getHardwareBuffer();
                try{
                    if(!active(token))return;
                    final long capturedAt=result.getTimestamp();
                    if(capturedAt<=0||capturedAt>SystemClock.uptimeMillis()||SystemClock.uptimeMillis()-capturedAt>=1800){main.post(()->captureError(token,"새 화면 캡처 대기"));return;}
                    Bitmap wrapped=Bitmap.wrapHardwareBuffer(buffer,result.getColorSpace());
                    if(wrapped==null)throw new IOException("empty screenshot");
                    full=wrapped.copy(Bitmap.Config.ARGB_8888,false);wrapped.recycle();
                    int w=full.getWidth(),h=full.getHeight();
                    if(w<=h){main.post(()->{if(active(token)){geometryChanged(w,h);invalidateCommands();setStatus("게임 가로 화면 대기");schedule();}});return;}
                    small=Bitmap.createScaledBitmap(full,1170,540,true);
                    if(small==full)small=full.copy(Bitmap.Config.ARGB_8888,false);
                    int[] pixels=new int[1170*540];small.getPixels(pixels,0,1170,0,0,1170,540);
                    int bandHeight=Math.min(h,(int)Math.ceil(h*48.0/540));
                    int[] ticketBand=new int[w*bandHeight];full.getPixels(ticketBand,0,w,0,0,w,bandHeight);
                    final Vision.Result found=vision.analyze(new Pixels(1170,540,pixels),new Pixels(w,bandHeight,ticketBand),h);
                    final Bitmap frame=full;full=null;
                    main.post(()->{
                        try{if(active(token))handleFrame(found,frame,w,h,token,capturedAt);}
                        finally{frame.recycle();if(active(token))schedule();}
                    });
                }catch(Exception ex){main.post(()->captureError(token,"화면 재확인 중"));}
                finally{if(small!=null&&!small.isRecycled())small.recycle();if(full!=null&&!full.isRecycled())full.recycle();buffer.close();}
            }
            @Override public void onFailure(int code){main.post(()->captureError(token,"화면 확인 재시도 ("+code+")"));}
        });}catch(RuntimeException ex){captureError(token,"화면 확인 재시도");}
    }};
    private boolean active(int token){return frames.isOpen()&&instance==DuelService.this&&running&&frames.current(token);}
    private void schedule(){if(!frames.isOpen()||instance!=DuelService.this||!running)return;main.removeCallbacks(captureLoop);main.postDelayed(captureLoop,450);}
    private void captureError(int token,String message){
        if(!active(token))return;
        // A capture retry revokes menu/hook actions, not an already running battle clock.
        invalidateCommands();setStatus(inputGate.combatAllowed()?"로딩/전투 터치 유지 · "+message:message);schedule();
    }
    private void geometryChanged(int w,int h){
        if(inputGate.updateGeometry(w,h)){if(touch!=null)touch.stop();engine.endCombat();}
        width=w;height=h;
    }
    private void handleFrame(Vision.Result found,Bitmap frame,int w,int h,int token,long capturedAt){
        if(!lease.acceptFrame(capturedAt,SystemClock.uptimeMillis())){captureError(token,"오래된 화면 · 새 캡처 대기");return;}
        if(!inputGate.mayObserveGame()){invalidateCommands();return;}
        geometryChanged(w,h);touch.configure(config,w,h);
        if(lastScene!=found.screen){sceneEpoch++;Log.i("CQ_DuelInput","scene: "+lastScene+" -> "+found.screen+", armed="+inputGate.armed());}
        lastScene=found.screen;
        final long seenScene=sceneEpoch,seenCommands=commandEpoch;
        inputGate.observeScene(engine.returningToVillage()?DuelEngine.Screen.RESULT_EMPTY:found.screen,SystemClock.uptimeMillis());
        TicketState verified=TicketState.UNKNOWN;Integer chargeCount=null;
        if(found.screen==DuelEngine.Screen.ENTRY){
            verified=tickets.observeState(found.ticketState);
            int n=tickets.observe(found.tickets);if(n>=0)chargeCount=n;
            if(found.ticketState!=TicketState.UNKNOWN)lastTicketState=found.ticketState;
        }else {tickets.reset();if(found.screen==DuelEngine.Screen.RESULT_EMPTY)lastTicketState=TicketState.ZERO;}
        DuelEngine.Decision decision=engine.update(found.screen,verified,chargeCount,true,SystemClock.elapsedRealtime());
        // Reconfirming the same session is idempotent: no stop/rearm at first blocks.
        TouchController.Guard current=()->active(token)&&sceneEpoch==seenScene&&commandEpoch==seenCommands&&lastScene==found.screen;
        touch.refreshCombat(()->{if(current.allowed())sendDecision(decision.action,current);});
        setStatus(decision.status);
        ExternalModule module=decision.action==DuelEngine.Action.QUIZ?modules.quiz:decision.action==DuelEngine.Action.NO_TICKETS?modules.noTickets:null;
        if(module!=activeModule){leaveModule();activeModule=module;}
        if(module!=null){
            final long activation=lease.activate(module);
            if(!module.isConnected())return;
            final ExternalModule branch=module;
            FrameContext context=new FrameContext(frame,config.gamePackage,SystemClock.elapsedRealtime(),new FrameContext.Touch(){
                @Override public void tap(float x,float y){tap(TapTarget.point(x,y));}
                @Override public void tap(TapTarget target){main.post(()->{
                    TouchController.Guard currentBranch=()->active(token)&&activeModule==branch&&sceneEpoch==seenScene&&commandEpoch==seenCommands&&lease.permits(activation,capturedAt,SystemClock.uptimeMillis())&&inputGate.commandsAllowed();
                    if(currentBranch.allowed())touch.refreshCombat(()->{if(currentBranch.allowed())touch.absolute(target,currentBranch);});
                });}
            });
            try{if(module.onFrame(context)==ExternalModule.Result.COMPLETE){boolean keepReturn=module==modules.quiz&&engine.returningToVillage();leaveModule();if(!keepReturn)engine.reset();tickets.reset();}}
            catch(RuntimeException ex){setStatus("연결 소스 재시도 대기");}
            return;
        }
    }
    /** Runs after combat synchronization on the input thread. */
    private void sendDecision(DuelEngine.Action action,TouchController.Guard current){
        TapTarget target=MenuTargets.forAction(action);
        if(target==null)return;
        // START is an ordinary menu click. Only a recognized loading/battle
        // scene authorizes A/B; neither acceptance nor completion does so.
        touch.menu(target,null,current);
    }
    private void leaveModule(){lease.endModule();ExternalModule previous=activeModule;activeModule=null;if(previous!=null){try{previous.onExit();}catch(RuntimeException ignored){}}}
    private void invalidateCommands(){commandEpoch++;lease.invalidate();tickets.reset();leaveModule();}
    @Override public void onAccessibilityEvent(AccessibilityEvent event){
        if(!frames.isOpen()||instance!=DuelService.this||!running||config==null)return;
        CharSequence pkg=event.getPackageName(),cls=event.getClassName();
        String p=pkg==null?"":pkg.toString(),c=cls==null?"":cls.toString();
        if(event.getEventType()==AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED){
            eventPackage=p;eventWindow=event.getWindowId();
            if(p.equals(getPackageName())&&c.equals(MainActivity.class.getName())){inputGate.observeForeground(CombatInputGate.Foreground.OTHER);leaveGame();}
            else inputGate.observeForeground(CombatInputGate.Foreground.UNKNOWN);
            // Unknown/overlay window metadata is not evidence that the game has ended.
        }else if(event.getEventType()==AccessibilityEvent.TYPE_WINDOWS_CHANGED){inputGate.observeForeground(CombatInputGate.Foreground.UNKNOWN);}
        requestForeground();
    }
    @Override public void onInterrupt(){frames.invalidate();main.removeCallbacks(captureLoop);if(running)main.postDelayed(captureLoop,450);inputGate.endCombat();engine.endCombat();if(touch!=null)touch.stop();invalidateCommands();setStatus("접근성 입력 재확인 중");}
    @Override public void onDestroy(){frames.close();stop();worker.shutdownNow();foregroundWorker.shutdownNow();if(gestureThread!=null)gestureThread.quitSafely();if(instance==DuelService.this)instance=null;super.onDestroy();}
    private int dp(float n){return Math.round(n*getResources().getDisplayMetrics().density);}
    private void showOverlay(){
        wm=(WindowManager)getSystemService(WINDOW_SERVICE);overlay=new LinearLayout(this);overlay.setGravity(Gravity.CENTER_VERTICAL);overlay.setPadding(dp(9),dp(6),dp(5),dp(6));
        GradientDrawable bg=new GradientDrawable();bg.setColor(Color.argb(235,34,28,37));bg.setCornerRadius(dp(12));overlay.setBackground(bg);
        overlayText=new TextView(this);overlayText.setTextColor(Color.WHITE);overlayText.setTextSize(11);overlayText.setMaxWidth(dp(170));overlay.addView(overlayText);
        Button stop=new Button(this);stop.setText("중지");stop.setTextSize(12);stop.setMinWidth(0);stop.setMinimumWidth(0);overlay.addView(stop,new LinearLayout.LayoutParams(dp(56),dp(42)));stop.setOnClickListener(v->stop());stop.setOnTouchListener((v,event)->{if(event.getAction()==MotionEvent.ACTION_DOWN){stop();return true;}return true;});
        overlayParams=new WindowManager.LayoutParams(WindowManager.LayoutParams.WRAP_CONTENT,WindowManager.LayoutParams.WRAP_CONTENT,WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY,WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE|WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL,PixelFormat.TRANSLUCENT);
        overlayParams.gravity=Gravity.TOP|Gravity.LEFT;overlayParams.x=dp(4);overlayParams.y=dp(22);
        overlayText.setOnTouchListener(new View.OnTouchListener(){float sx,sy;int ox,oy;public boolean onTouch(View v,MotionEvent e){if(e.getAction()==MotionEvent.ACTION_DOWN){sx=e.getRawX();sy=e.getRawY();ox=overlayParams.x;oy=overlayParams.y;return true;}if(e.getAction()==MotionEvent.ACTION_MOVE){overlayParams.x=Math.max(0,ox+Math.round(e.getRawX()-sx));overlayParams.y=Math.max(0,oy+Math.round(e.getRawY()-sy));clampOverlay();return true;}return true;}});
        try{wm.addView(overlay,overlayParams);overlay.post(this::clampOverlay);}catch(RuntimeException ex){overlay=null;overlayText=null;running=false;status="플로팅 중지 버튼 표시 실패 · 접근성 설정 확인";}
    }
    private void clampOverlay(){
        if(overlay==null||wm==null)return;
        DisplayMetrics metrics=new DisplayMetrics();wm.getDefaultDisplay().getRealMetrics(metrics);
        Coordinates.Point point=Coordinates.clampOverlay(metrics.widthPixels,metrics.heightPixels,overlay.getWidth(),overlay.getHeight(),overlayParams.x,overlayParams.y);
        overlayParams.x=Math.round(point.x);overlayParams.y=Math.round(point.y);
        try{wm.updateViewLayout(overlay,overlayParams);}catch(RuntimeException ignored){}
    }
    @Override public void onConfigurationChanged(Configuration value){
        super.onConfigurationChanged(value);
        if(value.orientation==Configuration.ORIENTATION_PORTRAIT)geometryChanged(1,2);
        // Same-orientation decor/config changes are not a battle handoff.
        // A fresh screenshot reports any actual landscape pixel-size change.
        frames.invalidate();main.removeCallbacks(captureLoop);invalidateCommands();
        if(running){requestForeground();main.post(captureLoop);}
        main.post(this::clampOverlay);
    }
    private void removeOverlay(){if(overlay!=null&&wm!=null){try{wm.removeView(overlay);}catch(RuntimeException ignored){}}overlay=null;overlayText=null;}
}

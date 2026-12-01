package com.cq.popo;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.AccessibilityServiceInfo;
import android.accessibilityservice.GestureDescription;
import android.app.AlertDialog;
import android.app.KeyguardManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.Insets;
import android.graphics.Paint;
import android.graphics.RegionIterator;
import android.view.WindowInsets;
import android.view.WindowMetrics;
import android.view.DisplayCutout;
import android.graphics.PathMeasure;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Region;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.hardware.HardwareBuffer;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.os.SystemClock;
import android.util.Log;
import android.text.TextUtils;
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
import com.cq.popo.core.Observation;
import com.cq.popo.core.RgbImage;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.HashSet;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/** The sole Android capture and physical gesture owner for the two pane facades. */
public final class MultiService extends AccessibilityService {
    public static volatile MultiService instance;
    private static final GameDiagnosticsArchive gameDiagnosticArchive=new GameDiagnosticsArchive();
    public static MultiDiagnostics.Snapshot gameDiagnostics(){return gameDiagnosticArchive.latest();}
    static GameDiagnosticsArchive.Lease openGameDiagnostics(){return gameDiagnosticArchive.open();}
    static void archiveGameDiagnostics(int slot,long capturedAt,MultiDiagnostics.Snapshot snapshot){gameDiagnosticArchive.sample(slot,capturedAt,snapshot);}
    private final Handler main=new Handler(Looper.getMainLooper());
    private final ExecutorService worker=Executors.newSingleThreadExecutor();
    private final PaneFrameWorkers frameWorkers=new PaneFrameWorkers(()->main.post(this::captureIfDue));
    private final ExecutorService metadataWorker=Executors.newSingleThreadExecutor();
    private final WindowMetadataCache<WindowScan> windowCache=new WindowMetadataCache<>();
    private final WindowIdentityCache<WindowIdentity> windowIdentities=new WindowIdentityCache<>();
    // A blocked root occupies only its own discovery; no root jobs accumulate behind it.
    private final ExecutorService identityWorkers=new ThreadPoolExecutor(2,2,0L,TimeUnit.MILLISECONDS,new SynchronousQueue<Runnable>());
    private boolean metadataBusy,metadataAgain;
    private long metadataWorkId,lastMetadataRequest=-1000;
    private MultiGestureBroker gestureBroker;
    private PopoService[] panes;
    private final Set<String> approvedPackages=Collections.synchronizedSet(new HashSet<String>());
    private volatile boolean destroyed;
    private boolean captureBusy;
    private long lastCapture=-1000;
    private volatile long captureSequence,inputBlockedUntil;
    private Runnable captureTimeout;
    private AlertDialog bindingDialog;
    private volatile boolean bindingDialogOpen;
    private WindowManager wm;
    private LinearLayout panel,expandedContent;
    private TextView panelHandle;
    private Button collapseButton;
    private static final int PANEL_WIDTH_DP=220,EXPAND_BUTTON_WIDTH_DP=48,CLOSE_BUTTON_WIDTH_DP=24,HANDLE_WIDTH_DP=16;
    private boolean collapsed,wasAnyRunning;
    private WindowManager.LayoutParams panelParams;
    private volatile Rect overlaySnapshot=new Rect();
    private volatile int panelWindowId=-1;
    private volatile String lastWindowTrace="";
    private final String[] lastPaneTrace={"",""},lastGateTrace={"",""};
    private TextView[] labels;
    private Button[] runButtons,duelButtons,compactRunButtons;
    private final Runnable pulse=new Runnable(){public void run(){
        if(destroyed)return;
        refreshWindows();captureIfDue();refreshPanel();main.postDelayed(this,350);
    }};
    Handler mainHandler(){return main;}
    MultiGestureBroker broker(){return gestureBroker;}
    public PopoService pane(int slot){return panes==null||slot<1||slot>2?null:panes[slot-1];}
    protected void onServiceConnected(){
        super.onServiceConnected();
        windowCache.invalidate();windowIdentities.invalidate();metadataWorkId++;metadataBusy=false;metadataAgain=false;lastMetadataRequest=-1000;
        if(bindingDialog!=null){bindingDialog.dismiss();bindingDialog=null;bindingDialogOpen=false;}
        main.removeCallbacks(pulse);if(captureTimeout!=null)main.removeCallbacks(captureTimeout);captureTimeout=null;captureSequence++;captureBusy=false;
        if(panes!=null)for(PopoService old:panes)old.close();if(gestureBroker!=null)gestureBroker.stopAll();
        trace("service","connected v1.2.1");gameDiagnosticArchive.reset();lastWindowTrace="";
        instance=this;destroyed=false;wasAnyRunning=false;gestureBroker=new MultiGestureBroker(this,main);
        AccessibilityServiceInfo info=getServiceInfo();
        if(info!=null){info.flags|=AccessibilityServiceInfo.FLAG_RETRIEVE_INTERACTIVE_WINDOWS;setServiceInfo(info);}
        panes=new PopoService[]{new PopoService(this,1),new PopoService(this,2)};
        panelWindowId=-1;wm=(WindowManager)getSystemService(WINDOW_SERVICE);showPanel();setCollapsed(true);refreshWindows();
        final PopoService[] loadingPanes=panes;
        worker.execute(()->{
            try{Map<String,RgbImage> templates=loadTemplates();
                ShopViewportAdapter[] prepared={new ShopViewportAdapter(templates),new ShopViewportAdapter(templates)};
                for(ShopViewportAdapter adapter:prepared){if(destroyed||panes!=loadingPanes)return;adapter.warmup(768,355);}
                main.post(()->{
                    if(destroyed||panes!=loadingPanes)return;
                    for(int i=0;i<loadingPanes.length;i++)loadingPanes[i].templates(templates,prepared[i]);wakeCapture();
                });
            }catch(Exception failure){Log.e("CQ_Multi","templates unavailable",failure);main.post(()->{
                if(destroyed||panes!=loadingPanes)return;
                for(PopoService pane:loadingPanes)pane.status("인식 자료 오류 · 다시 연결하세요");
            });}
        });
        main.post(pulse);
    }
    public void onAccessibilityEvent(AccessibilityEvent event){
        if(panes==null)return;
        if(event.getEventType()==AccessibilityEvent.TYPE_WINDOWS_CHANGED||event.getEventType()==AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED){
            trace("event","type="+event.getEventType()+" window="+event.getWindowId()+" changes="+event.getWindowChanges());
            windowCache.invalidate();
            boolean changedClient=event.getEventType()==AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED||
                    (event.getWindowChanges()&(AccessibilityEvent.WINDOWS_CHANGE_ADDED|AccessibilityEvent.WINDOWS_CHANGE_REMOVED|AccessibilityEvent.WINDOWS_CHANGE_BOUNDS))!=0;
            if(changedClient){
                // A client can resize inside unchanged enclosing bounds. Revoke only
                // its root mapping; a focus/layer change does not revoke its peer.
                int id=event.getWindowId();
                WindowIdentity known=windowIdentities.known(id);CharSequence eventPackage=event.getPackageName();
                boolean samePackage=event.getEventType()==AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED&&known!=null&&eventPackage!=null&&known.pkg.contentEquals(eventPackage);
                if(id<0)windowIdentities.invalidate();
                else if(samePackage)windowIdentities.refreshWindow(id,SystemClock.uptimeMillis());
                else windowIdentities.invalidateWindow(id);
            }
            requestMetadataRefresh(true);for(PopoService pane:panes)pane.onAccessibilityEvent(event);wakeCapture();
        }
    }
    public void onInterrupt(){stopAll();}
    public void onDestroy(){
        trace("service","destroyed");destroyed=true;windowCache.invalidate();windowIdentities.invalidate();metadataWorkId++;metadataWorker.shutdownNow();identityWorkers.shutdownNow();if(bindingDialog!=null){bindingDialog.dismiss();bindingDialog=null;}main.removeCallbacksAndMessages(null);stopAll();
        if(panes!=null)for(PopoService pane:panes)pane.close();frameWorkers.close();worker.shutdownNow();
        if(panel!=null&&wm!=null)try{wm.removeView(panel);}catch(RuntimeException ignored){}
        panel=null;panelWindowId=-1;if(instance==this)instance=null;super.onDestroy();
    }
    public void stopAll(){
        windowCache.invalidate();
        if(panes!=null)for(PopoService pane:panes)pane.stopRun();
        if(gestureBroker!=null)gestureBroker.stopAll();refreshPanel();if(!destroyed)requestMetadataRefresh(true);
    }
    public boolean dispatchPhysicalGesture(GestureDescription gesture,GestureResultCallback callback,Handler handler){
        if(destroyed||!screenUnlocked())return false;
        boolean accepted=super.dispatchGesture(gesture,callback,handler);trace("gesture","dispatch accepted="+accepted+" strokes="+gesture.getStrokeCount());return accepted;
    }
    /** Releases only broker-tracked continued contacts at their existing endpoints. */
    public boolean dispatchPhysicalCleanupGesture(GestureDescription gesture,GestureResultCallback callback,Handler handler){
        boolean accepted=super.dispatchGesture(gesture,callback,handler);trace("gesture","cleanup accepted="+accepted);return accepted;
    }
    private boolean screenUnlocked(){
        PowerManager power=(PowerManager)getSystemService(POWER_SERVICE);
        KeyguardManager lock=(KeyguardManager)getSystemService(KEYGUARD_SERVICE);
        return power!=null&&lock!=null&&power.isInteractive()&&!lock.isKeyguardLocked();
    }
    /** The input clock reads a fresh immutable snapshot; roots never block its live metadata worker. */
    boolean slotAllowed(PopoService pane){
        if(destroyed)return gateDecision(pane,false,"service destroyed");
        if(!screenUnlocked())return gateDecision(pane,false,"screen locked or off");
        if(pane.geometry()==null)return gateDecision(pane,false,"geometry missing");
        if(bindingDialogOpen)return gateDecision(pane,false,"window selection dialog open");
        long now=SystemClock.uptimeMillis();
        if(now<inputBlockedUntil)return gateDecision(pane,false,"panel interaction hold");
        WindowScan scan=windowCache.fresh(SystemClock.uptimeMillis());if(scan==null)return gateDecision(pane,false,"window metadata missing, revoked or older than 1200ms");
        GameWindowPolicy.Candidate selected=scan.byId.get(pane.windowId());
        if(selected==null)return gateDecision(pane,false,"selected window missing");
        if(!selected.packageName.equals(pane.selectedPackage()))return gateDecision(pane,false,"selected package changed");
        Rect actual=new Rect(selected.left,selected.top,selected.right,selected.bottom);
        if(!actual.equals(pane.geometry().windowBounds()))return gateDecision(pane,false,"window geometry changed");
        return gateDecision(pane,scan.visible.contains(selected.id),scan.visible.contains(selected.id)?"visible portion allowed":"window content fully covered");
    }
    private boolean gateDecision(PopoService pane,boolean allowed,String reason){
        if(!reason.equals(lastGateTrace[pane.slot-1])){lastGateTrace[pane.slot-1]=reason;traceState("input"+pane.slot,reason+" window="+pane.windowId());}
        return allowed;
    }
    public Rect overlayBounds(){
        if(Looper.myLooper()!=Looper.getMainLooper())return new Rect(overlaySnapshot);
        LinearLayout current=panel;if(current==null||current.getVisibility()!=View.VISIBLE){overlaySnapshot=new Rect();panelWindowId=-1;return new Rect();}
        AccessibilityNodeInfo node=null;
        try{node=current.createAccessibilityNodeInfo();if(node!=null)panelWindowId=node.getWindowId();}
        catch(RuntimeException ignored){}finally{if(node!=null)node.recycle();}
        int[] xy=new int[2];current.getLocationOnScreen(xy);
        Rect bounds=new Rect(xy[0]-3,xy[1]-3,xy[0]+current.getWidth()+3,xy[1]+current.getHeight()+3);overlaySnapshot=bounds;return new Rect(bounds);
    }
    boolean pathAvoidsOverlay(Path screen){
        Rect overlay=overlayBounds();if(overlay.isEmpty())return true;
        RectF bounds=new RectF();screen.computeBounds(bounds,true);
        // Include taps, whose Path bounds have zero area.
        bounds.inset(-1,-1);if(!RectF.intersects(bounds,new RectF(overlay)))return true;
        PathMeasure measure=new PathMeasure(screen,false);float[] point=new float[2];
        do{
            float length=measure.getLength();
            if(length==0){if(overlay.contains((int)bounds.centerX(),(int)bounds.centerY()))return false;continue;}
            int count=Math.max(2,(int)Math.ceil(length/2));
            for(int i=0;i<=count;i++)if(measure.getPosTan(length*i/count,point,null)&&overlay.contains((int)point[0],(int)point[1]))return false;
        }while(measure.nextContour());
        return true;
    }
    private static final class WindowRecord {
        final int id,type,layer;final String pkg,title;final Rect bounds;final Region region;
        WindowRecord(int id,int type,int layer,String pkg,String title,Rect bounds,Region region){
            this.id=id;this.type=type;this.layer=layer;this.pkg=pkg;this.title=title;this.bounds=new Rect(bounds);
            Region copy=null;try{if(region!=null)copy=new Region(region);}catch(RuntimeException ignored){}this.region=copy;
        }
    }
    private static final class WindowIdentity {
        final String pkg;final Rect rootBounds;final boolean manual;
        WindowIdentity(String pkg,Rect rootBounds,boolean manual){this.pkg=pkg;this.rootBounds=rootBounds==null?null:new Rect(rootBounds);this.manual=manual;}
    }
    /** A bounded binding hold while roots verify; never a source of input eligibility. */
    private static final class WindowRefresh {
        final WindowIdentityCache.Key key;final WindowIdentity identity;final GameWindowPolicy.Candidate candidate;final long deadline;
        WindowRefresh(WindowIdentityCache.Key key,WindowIdentity identity,GameWindowPolicy.Candidate candidate,long deadline){this.key=key;this.identity=identity;this.candidate=candidate;this.deadline=deadline;}
    }
    private static final class WindowScan {
        final List<GameWindowPolicy.Candidate> games,manual;
        final Map<Integer,GameWindowPolicy.Candidate> byId;
        final Set<Integer> unobscured,visible;
        final Map<Integer,PaneOcclusion> occlusions;
        final Map<Integer,WindowRefresh> refreshing;
        WindowScan(List<GameWindowPolicy.Candidate> games,List<GameWindowPolicy.Candidate> manual,Set<Integer> unobscured){this(games,manual,unobscured,Collections.<Integer,PaneOcclusion>emptyMap());}
        WindowScan(List<GameWindowPolicy.Candidate> games,List<GameWindowPolicy.Candidate> manual,Set<Integer> unobscured,Map<Integer,PaneOcclusion> occlusions){this(games,manual,unobscured,occlusions,Collections.<Integer,WindowRefresh>emptyMap());}
        WindowScan(List<GameWindowPolicy.Candidate> games,List<GameWindowPolicy.Candidate> manual,Set<Integer> unobscured,Map<Integer,PaneOcclusion> occlusions,Map<Integer,WindowRefresh> refreshing){
            this.games=Collections.unmodifiableList(new ArrayList<>(games));this.manual=Collections.unmodifiableList(new ArrayList<>(manual));
            Map<Integer,GameWindowPolicy.Candidate> index=new HashMap<>();for(GameWindowPolicy.Candidate game:games)index.put(game.id,game);
            byId=Collections.unmodifiableMap(index);this.unobscured=Collections.unmodifiableSet(new HashSet<>(unobscured));
            this.occlusions=Collections.unmodifiableMap(new HashMap<>(occlusions));Set<Integer> readable=new HashSet<>();for(Map.Entry<Integer,PaneOcclusion> entry:occlusions.entrySet())if(entry.getValue().hasVisibleContent())readable.add(entry.getKey());visible=Collections.unmodifiableSet(readable);
            this.refreshing=Collections.unmodifiableMap(new HashMap<>(refreshing));
        }
    }
    /** Fast live-window snapshot: getRoot and PackageManager run only on discovery workers. */
    private WindowScan scanWindows(){
        List<WindowRecord> records=new ArrayList<>();List<GameWindowPolicy.Candidate> games=new ArrayList<>(),manual=new ArrayList<>();
        List<WindowIdentityCache.Key> live=new ArrayList<>();Map<Integer,AccessibilityWindowInfo> sources=new HashMap<>();
        Map<Integer,WindowRefresh> refreshing=new HashMap<>();
        DisplayGeometry display=readDisplayGeometry();
        if(display==null)return new WindowScan(games,manual,new HashSet<Integer>());
        Rect displayClient=display.client;List<Rect> displayCutouts=display.cutouts;
        long identityEpoch=windowIdentities.epoch();
        try{
            List<AccessibilityWindowInfo> windows=getWindows();
            if(windows!=null)for(AccessibilityWindowInfo window:windows){
                if(window==null)continue;
                Rect bounds=new Rect();window.getBoundsInScreen(bounds);if(bounds.isEmpty())continue;
                Region region=null;
                try{Region found=new Region();window.getRegionInScreen(found);if(!found.isEmpty())region=found;}catch(RuntimeException ignored){}
                int id=window.getId(),type=window.getType();
                String title="";
                if(type==AccessibilityWindowInfo.TYPE_SYSTEM)try{CharSequence label=window.getTitle();if(label!=null)title=label.toString();}catch(RuntimeException ignored){}
                records.add(new WindowRecord(id,type,window.getLayer(),"",title,bounds,region));
                live.add(new WindowIdentityCache.Key(id,type,bounds.left,bounds.top,bounds.right,bounds.bottom));sources.put(id,window);
            }
        }catch(RuntimeException failure){Log.w("CQ_Multi","window metadata unavailable",failure);records.clear();live.clear();sources.clear();}
        List<DisplayClientBounds.Bar> systemBars=new ArrayList<>();
        for(WindowRecord record:records)if(record.type==AccessibilityWindowInfo.TYPE_SYSTEM)systemBars.add(new DisplayClientBounds.Bar(record.type,record.title,record.bounds));
        if(!windowIdentities.reconcile(live,identityEpoch))return new WindowScan(games,manual,new HashSet<Integer>());
        for(int i=0;i<records.size();i++){
            WindowRecord record=records.get(i);Rect bounds=record.bounds;
            WindowIdentityCache.Key key=new WindowIdentityCache.Key(record.id,record.type,bounds.left,bounds.top,bounds.right,bounds.bottom);
            WindowIdentity identity=windowIdentities.get(key);
            if(identity==null){
                WindowIdentity held=windowIdentities.refreshing(key,SystemClock.uptimeMillis());
                if(record.type==AccessibilityWindowInfo.TYPE_APPLICATION&&held!=null&&held.manual){
                    Rect application=DisplayClientBounds.applicationBounds(bounds,held.rootBounds,displayClient,systemBars);
                    GameWindowPolicy.Candidate candidate=new GameWindowPolicy.Candidate(held.pkg,record.id,application.left,application.top,application.right,application.bottom,record.layer,approvedPackages.contains(held.pkg));
                    if(candidate.valid())refreshing.put(record.id,new WindowRefresh(key,held,candidate,windowIdentities.refreshDeadline(key)));
                }
                if(record.type==AccessibilityWindowInfo.TYPE_APPLICATION||record.type==AccessibilityWindowInfo.TYPE_ACCESSIBILITY_OVERLAY&&panelWindowId<0)
                    requestIdentityDiscovery(sources.get(record.id),key);
                // A fast root can complete inside this scan. Preserve its verified
                // result or the already-captured pending hold, never an empty pulse.
                identity=windowIdentities.get(key);
                if(identity==null)continue;
                refreshing.remove(record.id);
            }
            records.set(i,new WindowRecord(record.id,record.type,record.layer,identity.pkg,record.title,bounds,record.region));
            if(record.type==AccessibilityWindowInfo.TYPE_APPLICATION&&identity.manual){
                Rect application=DisplayClientBounds.applicationBounds(bounds,identity.rootBounds,displayClient,systemBars);
                if(application.width()<2||application.height()<1)continue;
                GameWindowPolicy.Candidate candidate=new GameWindowPolicy.Candidate(identity.pkg,record.id,application.left,application.top,application.right,application.bottom,record.layer,approvedPackages.contains(identity.pkg));
                manual.add(candidate);if(candidate.valid())games.add(candidate);
            }
        }
        games=GameWindowPolicy.candidates(games);Set<Integer> clear=new HashSet<>();
        for(GameWindowPolicy.Candidate game:games)if(unobscured(game,records,displayCutouts))clear.add(game.id);
        Map<Integer,PaneOcclusion> occlusions=new HashMap<>();for(GameWindowPolicy.Candidate game:games)occlusions.put(game.id,occlusion(game,records,displayCutouts));
        for(WindowRefresh held:refreshing.values())occlusions.put(held.candidate.id,occlusion(held.candidate,records,displayCutouts));
        traceWindows(records,games,clear,displayCutouts);
        return new WindowScan(games,manual,clear,occlusions,refreshing);
    }
    private void requestIdentityDiscovery(AccessibilityWindowInfo source,WindowIdentityCache.Key key){
        WindowIdentityCache.Job job=windowIdentities.begin(key,SystemClock.uptimeMillis());if(job==null)return;
        traceState("identity"+key.id,"requested window="+key.id+" type="+key.type+" outer="+key.left+","+key.top+","+key.right+","+key.bottom);
        AccessibilityWindowInfo copy=null;
        try{
            copy=AccessibilityWindowInfo.obtain(source);final AccessibilityWindowInfo window=copy;
            identityWorkers.execute(()->discoverIdentity(window,job));
        }catch(RuntimeException rejected){
            if(copy!=null)copy.recycle();windowIdentities.abandon(job);traceState("identity"+key.id,"rejected window="+key.id+" "+rejected);
            if(!(rejected instanceof RejectedExecutionException))Log.w("CQ_Multi","window discovery unavailable",rejected);
        }
    }
    private void discoverIdentity(AccessibilityWindowInfo window,WindowIdentityCache.Job job){
        long started=SystemClock.uptimeMillis();String reason="root null or package missing";WindowIdentity identity=null;AccessibilityNodeInfo root=null;
        traceState("identity"+job.key.id,"started window="+job.key.id+" at="+started);
        try{
            root=window.getRoot();
            if(root!=null&&root.getPackageName()!=null){
                String pkg=root.getPackageName().toString();Rect bounds=new Rect();root.getBoundsInScreen(bounds);
                if(!pkg.isEmpty())identity=new WindowIdentity(pkg,bounds,manualApplication(pkg));
            }
        }catch(RuntimeException failure){reason=failure.toString();Log.w("CQ_Multi","window identity unavailable",failure);}
        finally{if(root!=null)root.recycle();window.recycle();}
        boolean accepted=windowIdentities.complete(job,identity,SystemClock.uptimeMillis());
        traceState("root"+job.key.id,"completed window="+job.key.id+" ms="+(SystemClock.uptimeMillis()-started)+" accepted="+accepted+" result="+(identity==null?reason:identity.pkg+" root="+identity.rootBounds+" manual="+identity.manual));
        if(accepted||windowIdentities.refreshing(job.key,SystemClock.uptimeMillis())!=null)
            main.post(()->{if(!destroyed)requestMetadataRefresh(true);});
    }
    private void requestMetadataRefresh(boolean urgent){
        if(Looper.myLooper()!=Looper.getMainLooper()){main.post(()->requestMetadataRefresh(urgent));return;}
        if(destroyed||panes==null)return;
        if(metadataBusy){if(urgent)metadataAgain=true;return;}
        long now=SystemClock.uptimeMillis();if(!urgent&&now-lastMetadataRequest<300)return;
        metadataBusy=true;lastMetadataRequest=now;final long id=++metadataWorkId,epoch=windowCache.epoch(),capturedAt=now;
        metadataWorker.execute(()->{
            WindowScan found=scanWindows();
            main.post(()->{
                if(destroyed||id!=metadataWorkId)return;
                metadataBusy=false;
                boolean published=windowCache.publish(found,capturedAt,epoch);
                long age=SystemClock.uptimeMillis()-capturedAt;
                if(!published||age>1000)trace("metadata","published="+published+" age="+age+" requestEpoch="+epoch+" currentEpoch="+windowCache.epoch());
                if(published)applyWindows(found);
                boolean again=metadataAgain;metadataAgain=false;if(again)requestMetadataRefresh(true);
            });
        });
    }
    private static final class DisplayGeometry {
        final Rect client;final List<Rect> cutouts;
        DisplayGeometry(Rect client,List<Rect> cutouts){this.client=client;this.cutouts=cutouts;}
    }
    private DisplayGeometry readDisplayGeometry(){
        try{
            if(wm==null)return null;
            // Both layout and physical masks belong to this same OS observation.
            WindowMetrics metrics=wm.getMaximumWindowMetrics();
            Rect client=readDisplayClientBounds(metrics);if(client==null)return null;
            List<Rect> cutouts=readDisplayCutoutBounds(metrics);if(cutouts==null)return null;
            return new DisplayGeometry(client,cutouts);
        }catch(RuntimeException unavailable){trace("display-geometry","unavailable "+unavailable);return null;}
    }
    private Rect readDisplayClientBounds(WindowMetrics metrics){
        try{
            Rect full=new Rect(metrics.getBounds());
            // Camera safe insets describe a local physical obstruction, not the
            // game's client layout. An actually inset root is already respected.
            Insets insets=metrics.getWindowInsets().getInsets(WindowInsets.Type.statusBars()|WindowInsets.Type.navigationBars());
            Rect client=new Rect(full.left+insets.left,full.top+insets.top,full.right-insets.right,full.bottom-insets.bottom);
            MultiDiagnostics.INSTANCE.state(SystemClock.uptimeMillis(),"display-client","display="+full+" visibleInsets="+insets+" client="+client);
            return client;
        }catch(RuntimeException unavailable){trace("display-client","unavailable "+unavailable);return null;}
    }
    private List<Rect> readDisplayCutoutBounds(WindowMetrics metrics){
        List<Rect> bounds=new ArrayList<>();
        try{
            DisplayCutout cutout=metrics.getWindowInsets().getDisplayCutout();
            if(cutout!=null)for(Rect area:cutout.getBoundingRects())if(area!=null&&!area.isEmpty())bounds.add(new Rect(area));
            MultiDiagnostics.INSTANCE.state(SystemClock.uptimeMillis(),"display-cutouts","physicalBounds="+bounds);
        }catch(RuntimeException unavailable){trace("display-cutouts","unavailable "+unavailable);return null;}
        return Collections.unmodifiableList(bounds);
    }
    private PaneOcclusion occlusion(GameWindowPolicy.Candidate game,List<WindowRecord> windows,List<Rect> displayCutouts){
        Rect content=new PaneGeometry(new Rect(game.left,game.top,game.right,game.bottom)).contentBounds();List<Region> blocked=new ArrayList<>();
        for(Rect area:displayCutouts)blocked.add(new Region(area));
        for(WindowRecord other:windows){
            if(other.id==game.id||other.layer<=game.layer)continue;
            boolean own=other.type==AccessibilityWindowInfo.TYPE_ACCESSIBILITY_OVERLAY&&(panelWindowId>=0&&other.id==panelWindowId||getPackageName().equals(other.pkg)||panelWindowId<0&&isOurOverlay(other.bounds));
            if(own)continue;
            Region cover=null;try{if(other.region!=null&&!other.region.isEmpty())cover=new Region(other.region);}catch(RuntimeException ignored){}
            if(cover==null)cover=new Region(other.bounds);blocked.add(cover);
        }
        return new PaneOcclusion(content,blocked);
    }
    private PaneOcclusion liveOcclusion(PopoService pane){
        WindowScan scan=windowCache.fresh(SystemClock.uptimeMillis());if(scan==null||pane.geometry()==null)return null;
        GameWindowPolicy.Candidate selected=scan.byId.get(pane.windowId());
        if(selected==null||!selected.packageName.equals(pane.selectedPackage())||!new Rect(selected.left,selected.top,selected.right,selected.bottom).equals(pane.geometry().windowBounds()))return null;
        return scan.occlusions.get(selected.id);
    }
    boolean frameMaskCurrent(PopoService pane,PaneOcclusion captured){PaneOcclusion live=liveOcclusion(pane);return live!=null&&live.hasVisibleContent()&&live.sameMask(captured);}
    boolean pathAvoidsOcclusion(PopoService pane,Path path){PaneOcclusion live=liveOcclusion(pane);return live!=null&&live.hasVisibleContent()&&live.allows(path);}
    private Bitmap maskForeignPixels(PopoService.FrameRequest request,Bitmap source){
        if(request.coverage==null)throw new IllegalStateException("missing capture occlusion");
        Region mask=request.coverage.mask();if(mask.isEmpty())return source;
        Bitmap result=source.copy(Bitmap.Config.ARGB_8888,true);if(result==null)throw new IllegalStateException("empty masked capture");
        try{
            Rect crop=request.geometry.contentBounds();Canvas canvas=new Canvas(result);Paint paint=new Paint();paint.setColor(Color.BLACK);
            RegionIterator pieces=new RegionIterator(mask);Rect piece=new Rect();
            while(pieces.next(piece)){piece.offset(-crop.left,-crop.top);canvas.drawRect(piece,paint);}
            return result;
        }catch(RuntimeException failure){result.recycle();throw failure;}
    }
    private boolean manualApplication(String pkg){
        return VisibleApplicationPolicy.manualApplication(pkg,getPackageManager());
    }
    private boolean unobscured(GameWindowPolicy.Candidate game,List<WindowRecord> windows,List<Rect> displayCutouts){
        Rect content=new PaneGeometry(new Rect(game.left,game.top,game.right,game.bottom)).contentBounds();
        for(Rect area:displayCutouts)if(Rect.intersects(content,area))return false;
        List<GameWindowPolicy.Cover> covers=new ArrayList<>();
        for(WindowRecord other:windows){
            if(!WindowRegionPolicy.intersects(other.region,other.bounds,content))continue;
            boolean own=other.type==AccessibilityWindowInfo.TYPE_ACCESSIBILITY_OVERLAY&&
                    (panelWindowId>=0&&other.id==panelWindowId||getPackageName().equals(other.pkg)||panelWindowId<0&&isOurOverlay(other.bounds));
            covers.add(new GameWindowPolicy.Cover(other.id,other.layer,other.bounds.left,other.bounds.top,other.bounds.right,other.bounds.bottom,own));
        }
        return GameWindowPolicy.unobscured(game,content.left,content.top,content.right,content.bottom,covers);
    }

    private boolean isOurOverlay(Rect bounds){
        Rect own=overlayBounds();return !own.isEmpty()&&Math.abs(bounds.left-own.left)<=4&&Math.abs(bounds.top-own.top)<=4&&Math.abs(bounds.right-own.right)<=4&&Math.abs(bounds.bottom-own.bottom)<=4;
    }
    private void refreshWindows(){requestMetadataRefresh(false);}
    private void applyWindows(WindowScan scan){
        if(panes==null||gestureBroker==null)return;
        // Explicit approvals never expand automatic pairing, including after reconnect.
        List<GameWindowPolicy.Candidate> automatic=GameWindowPolicy.automaticCandidates(scan.games);
        if(panes[0].windowId()<0&&panes[1].windowId()<0&&automatic.size()==2){
            if(scan.visible.contains(automatic.get(0).id)&&scan.visible.contains(automatic.get(1).id)){
                panes[0].bind(automatic.get(0));panes[1].bind(automatic.get(1));
            }
        }
        for(PopoService pane:panes){
            GameWindowPolicy.Candidate selected=GameWindowPolicy.selected(scan.games,pane.selectedPackage(),pane.windowId());
            boolean verified=selected!=null;
            WindowRefresh held=scan.refreshing.get(pane.windowId());
            if(selected==null&&held!=null&&held.candidate.matches(pane.selectedPackage(),pane.windowId())&&SystemClock.uptimeMillis()<held.deadline){
                WindowIdentity pending=windowIdentities.refreshing(held.key,SystemClock.uptimeMillis()),current=windowIdentities.get(held.key);
                boolean identical=current!=null&&held.identity.pkg.equals(current.pkg)&&held.identity.manual==current.manual&&
                        (held.identity.rootBounds==null?current.rootBounds==null:held.identity.rootBounds.equals(current.rootBounds));
                // Keep the existing binding only. byId remains empty, so capture,
                // new input and continuation guards still await root verification.
                if(pending==held.identity||identical)selected=held.candidate;
            }
            boolean clear=selected!=null&&scan.visible.contains(selected.id);
            String state="selected="+pane.windowId()+" pkg="+pane.selectedPackage()+" candidate="+verified+" refreshing="+(!verified&&selected!=null)+" visible="+clear+" running="+pane.running()+" bounds="+(selected==null?"missing":selected.left+","+selected.top+","+selected.right+","+selected.bottom);
            if(!state.equals(lastPaneTrace[pane.slot-1])){lastPaneTrace[pane.slot-1]=state;traceState("slot"+pane.slot,state);}
            pane.updateOcclusion(selected==null?null:scan.occlusions.get(selected.id));pane.updateWindow(selected,clear);
        }
    }
    public List<GameWindowPolicy.Candidate> gameCandidates(){requestMetadataRefresh(false);WindowScan scan=windowCache.fresh(SystemClock.uptimeMillis());return scan==null?Collections.<GameWindowPolicy.Candidate>emptyList():scan.games;}
    public List<GameWindowPolicy.Candidate> bindingCandidates(){requestMetadataRefresh(false);WindowScan scan=windowCache.fresh(SystemClock.uptimeMillis());return scan==null?Collections.<GameWindowPolicy.Candidate>emptyList():scan.manual;}
    public void bind(int slot,int windowId){
        if(panes==null)return;
        trace("bind","slot="+slot+" requested="+windowId);
        for(GameWindowPolicy.Candidate candidate:bindingCandidates())if(candidate.id==windowId){
            PopoService other=pane(slot==1?2:1);
            if(other.windowId()==windowId){pane(slot).status("다른 슬롯에 연결된 창입니다");return;}
            approvedPackages.add(candidate.packageName);windowCache.invalidate();
            pane(slot).bind(new GameWindowPolicy.Candidate(candidate.packageName,candidate.id,candidate.left,candidate.top,candidate.right,candidate.bottom,candidate.layer,true));requestMetadataRefresh(true);refreshPanel();return;
        }
        pane(slot).status("게임 창이 사라졌습니다 · 다시 선택하세요");
    }
    void wakeCapture(){if(!destroyed)main.post(this::captureIfDue);}
    /** Wakes when the pane is due and the shared 350ms screenshot spacing has passed. */
    void wakeCaptureAt(long due){
        if(destroyed)return;
        long delay=Math.max(due,lastCapture+350)-SystemClock.uptimeMillis();
        main.postDelayed(this::captureIfDue,Math.max(0L,delay));
    }
    private void captureIfDue(){
        if(destroyed||panes==null||captureBusy||!screenUnlocked())return;
        long now=SystemClock.uptimeMillis();if(now-lastCapture<350)return;
        List<PopoService.FrameRequest> requests=new ArrayList<>();
        for(PopoService pane:panes)if(!frameWorkers.busy(pane.slot)&&pane.wantsCapture(now))requests.add(pane.frameRequest());
        if(requests.isEmpty())return;
        captureBusy=true;lastCapture=now;final long sequence=++captureSequence;
        captureTimeout=()->finishCaptureFailure(sequence,requests,"화면 캡처 응답 대기 · 자동 재시도");
        main.postDelayed(captureTimeout,6000);
        try{takeScreenshot(Display.DEFAULT_DISPLAY,worker,new TakeScreenshotCallback(){
            public void onSuccess(ScreenshotResult screenshot){processScreenshot(sequence,requests,screenshot);}
            public void onFailure(int code){trace("capture","failure code="+code);main.post(()->finishCaptureFailure(sequence,requests,"화면 캡처 대기 ("+code+")"));}
        });}catch(RuntimeException failure){finishCaptureFailure(sequence,requests,"화면 캡처 재시도 중");}
    }
    private void processScreenshot(long sequence,List<PopoService.FrameRequest> requests,ScreenshotResult screenshot){
        Bitmap hardware=null,full=null;HardwareBuffer buffer=screenshot.getHardwareBuffer();
        try{
            if(sequence!=captureSequence||destroyed)return;
            long age=SystemClock.uptimeMillis()-screenshot.getTimestamp();
            if(age<0||age>=1800)throw new IllegalStateException("stale screenshot");
            hardware=Bitmap.wrapHardwareBuffer(buffer,screenshot.getColorSpace());
            if(hardware==null)throw new IllegalStateException("empty screenshot");
            full=hardware.copy(Bitmap.Config.ARGB_8888,false);
            long timestamp=screenshot.getTimestamp();trace("capture","screenshot="+full.getWidth()+"x"+full.getHeight()+" capturedAt="+timestamp+" age="+age+" requests="+requests.size());
            for(PopoService.FrameRequest request:requests){
                if(!request.current()||destroyed)continue;
                Bitmap nativeContent=null;
                try{
                    Rect content=request.geometry.contentBounds();
                    if(content.left<0||content.top<0||content.right>full.getWidth()||content.bottom>full.getHeight())throw new IllegalStateException("window outside screenshot");
                    nativeContent=Bitmap.createBitmap(full,content.left,content.top,content.width(),content.height());
                    // A full-window crop can return the same Bitmap object. Each
                    // pane worker must own a frame that outlives this callback.
                    if(nativeContent==full)nativeContent=full.copy(Bitmap.Config.ARGB_8888,false);
                    if(nativeContent==null)throw new IllegalStateException("empty pane frame");
                    Bitmap masked=maskForeignPixels(request,nativeContent);if(masked!=nativeContent){nativeContent.recycle();nativeContent=masked;}
                    final Bitmap owned=nativeContent;nativeContent=null;request.analysisQueued=true;
                    frameWorkers.submit(request.pane.slot,new PaneFrameWorkers.Task(){
                        public void run(){analyzeFrame(request,owned,timestamp);}
                        public void discard(){
                            owned.recycle();
                            main.post(()->{if(!destroyed&&request.current())request.pane.unavailable("화면 판독 대기 · 자동 재시도",350);});
                        }
                    });
                }catch(RuntimeException error){trace("capture","slot="+request.pane.slot+" crop failed "+error);Log.w("CQ_Multi","pane capture unavailable",error);main.post(()->{if(sequence==captureSequence&&request.current())request.pane.unavailable("게임 화면 캡처 재확인 중",450);});}
                finally{
                    if(nativeContent!=null&&nativeContent!=full)nativeContent.recycle();
                }
            }
            main.post(()->finishCapture(sequence));
        }catch(RuntimeException error){trace("capture","conversion failed "+error);Log.w("CQ_Multi","capture conversion unavailable",error);main.post(()->finishCaptureFailure(sequence,requests,"화면 캡처 재시도 중"));}
        finally{if(full!=null)full.recycle();if(hardware!=null)hardware.recycle();buffer.close();}
    }
    /** Each pane has one serial analysis owner; the peer never consumes this frame's age. */
    private void analyzeFrame(PopoService.FrameRequest request,Bitmap nativeContent,long timestamp){
        Bitmap scaled=null,canonical=null;
        try{
            if(destroyed||!request.current())return;
            scaled=Bitmap.createScaledBitmap(nativeContent,960,540,true);
            canonical=Bitmap.createBitmap(1170,540,Bitmap.Config.ARGB_8888);canonical.eraseColor(Color.BLACK);
            new Canvas(canonical).drawBitmap(scaled,105,0,null);
            Observation observation=request.pane.inspect(request,canonical,nativeContent,timestamp);
            // Other panes may have requested a newer screenshot in the meantime.
            // This request's own run and geometry generation decide eligibility.
            main.post(()->{if(!destroyed&&request.current())request.pane.frameReady(request,observation);});
            diagnosticFrame(request,canonical,observation,timestamp);
        }catch(RuntimeException error){
            trace("recognition","slot="+request.pane.slot+" failed "+error);Log.w("CQ_Multi","pane recognition unavailable",error);
            main.post(()->{if(!destroyed&&request.current())request.pane.unavailable("화면 판독 재확인 중",450);});
        }finally{
            if(canonical!=null)canonical.recycle();
            if(scaled!=null&&scaled!=nativeContent)scaled.recycle();
            nativeContent.recycle();
        }
    }
    private void finishCapture(long sequence){
        if(sequence!=captureSequence)return;captureBusy=false;if(captureTimeout!=null)main.removeCallbacks(captureTimeout);captureTimeout=null;
    }
    private void finishCaptureFailure(long sequence,List<PopoService.FrameRequest> requests,String message){
        if(sequence!=captureSequence)return;finishCapture(sequence);captureSequence++;
        for(PopoService.FrameRequest request:requests)if(!request.analysisQueued&&request.current())request.pane.unavailable(message,450);
    }
    private Map<String,RgbImage> loadTemplates()throws Exception{
        Map<String,RgbImage> templates=new HashMap<>();
        try(BufferedReader catalog=new BufferedReader(new InputStreamReader(getAssets().open("templates/catalog.txt"),"UTF-8"))){
            String name;while((name=catalog.readLine())!=null){
                name=name.trim();if(name.isEmpty())continue;
                try(InputStream source=getAssets().open("templates/"+name+".png")){
                    Bitmap bitmap=BitmapFactory.decodeStream(source);if(bitmap==null)throw new IllegalStateException(name);
                    try{int width=bitmap.getWidth(),height=bitmap.getHeight();int[] pixels=new int[width*height];bitmap.getPixels(pixels,0,width,0,0,width,height);templates.put(name,new RgbImage(width,height,pixels));}
                    finally{bitmap.recycle();}
                }
            }
        }
        for(String name:new String[]{"east_region_card","east_stage_title","east_stage1_name","east_stage2_name","east_stage3_name"}){
            try(InputStream source=getAssets().open("challenge-stages/"+name+".png")){
                Bitmap bitmap=BitmapFactory.decodeStream(source);if(bitmap==null)throw new IllegalStateException(name);
                try{int width=bitmap.getWidth(),height=bitmap.getHeight();int[] pixels=new int[width*height];bitmap.getPixels(pixels,0,width,0,0,width,height);templates.put(name,new RgbImage(width,height,pixels));}
                finally{bitmap.recycle();}
            }
        }
        return Collections.unmodifiableMap(templates);
    }
    private Button button(String title,Runnable action){
        Button button=new Button(this);button.setText(title);button.setTextSize(10);button.setTextColor(Color.WHITE);
        button.setAllCaps(false);button.setSingleLine(true);button.setGravity(Gravity.CENTER);
        // Remove platform background insets when using compact button dimensions.
        StateListDrawable background=new StateListDrawable();
        background.addState(new int[]{android.R.attr.state_pressed},buttonShape(0xff52627a));
        background.addState(new int[]{},buttonShape(0xff353e51));button.setBackground(background);
        button.setMinHeight(dp(28));button.setMinimumHeight(dp(28));button.setMinWidth(dp(24));button.setMinimumWidth(dp(24));
        button.setPadding(dp(5),dp(3),dp(5),dp(3));button.setOnClickListener(view->action.run());
        button.setOnTouchListener((view,event)->{if(event.getAction()==MotionEvent.ACTION_DOWN){action.run();return true;}return true;});return button;
    }
    private GradientDrawable buttonShape(int color){
        GradientDrawable shape=new GradientDrawable();shape.setColor(color);shape.setCornerRadius(dp(4));return shape;
    }
    private void addPanelButton(LinearLayout row,Button button,int width){
        if(width>0){button.setMinWidth(dp(width));button.setMinimumWidth(dp(width));}
        LinearLayout.LayoutParams params=new LinearLayout.LayoutParams(width==0?0:dp(width),WindowManager.LayoutParams.WRAP_CONTENT,width==0?1:0);
        params.leftMargin=dp(2);row.addView(button,params);
    }
    private void togglePane(int slot){
        if(destroyed)return;
        PopoService pane=pane(slot);if(pane==null)return;
        if(pane.running())pane.stopRun();else pane.startRun();
        refreshPanel();
    }
    public void openPanel(){
        if(destroyed||wm==null)return;showPanel();setCollapsed(true);
    }
    /** Closing the controls cancels both routes and removes the overlay window. */
    public void closePanel(){
        stopAll();
        if(bindingDialog!=null){bindingDialog.dismiss();bindingDialog=null;}bindingDialogOpen=false;
        inputBlockedUntil=SystemClock.uptimeMillis()+350;
        if(panel!=null&&wm!=null)try{wm.removeView(panel);}catch(IllegalArgumentException ignored){}
        panel=null;expandedContent=null;panelHandle=null;collapseButton=null;panelParams=null;
        labels=null;runButtons=null;duelButtons=null;compactRunButtons=null;overlaySnapshot=new Rect();panelWindowId=-1;
    }
    private void showPanel(){
        if(panel!=null||wm==null)return;
        collapsed=true;
        panel=new LinearLayout(this);panel.setOrientation(LinearLayout.VERTICAL);panel.setPadding(dp(4),dp(3),dp(4),dp(3));panel.setBackgroundColor(0xf01d2030);
        LinearLayout header=new LinearLayout(this);header.setGravity(Gravity.CENTER_VERTICAL);
        panelHandle=new TextView(this);TextView handle=panelHandle;handle.setText("☷");handle.setTextColor(Color.WHITE);handle.setTextSize(10);handle.setPadding(dp(2),dp(4),dp(2),dp(4));handle.setSingleLine(true);handle.setEllipsize(TextUtils.TruncateAt.END);handle.setContentDescription("크퀘 멀티 패널 이동 손잡이");header.addView(handle,new LinearLayout.LayoutParams(dp(HANDLE_WIDTH_DP),-2));
        compactRunButtons=new Button[2];
        for(int i=0;i<2;i++){
            final int slot=i+1;compactRunButtons[i]=button(slot+" ■",()->togglePane(slot));addPanelButton(header,compactRunButtons[i],0);
        }
        collapseButton=button("＋",()->setCollapsed(!collapsed));collapseButton.setContentDescription("패널 펼치기 또는 접기");addPanelButton(header,collapseButton,EXPAND_BUTTON_WIDTH_DP);
        Button close=button("×",this::closePanel);close.setContentDescription("두 게임 정지 후 패널 닫기");addPanelButton(header,close,CLOSE_BUTTON_WIDTH_DP);panel.addView(header);
        expandedContent=new LinearLayout(this);expandedContent.setOrientation(LinearLayout.VERTICAL);expandedContent.setVisibility(View.GONE);panel.addView(expandedContent);
        labels=new TextView[2];runButtons=new Button[2];duelButtons=new Button[2];
        for(int i=0;i<2;i++){
            final int slot=i+1;labels[i]=new TextView(this);labels[i].setTextColor(Color.WHITE);labels[i].setTextSize(10);labels[i].setMaxLines(2);labels[i].setEllipsize(TextUtils.TruncateAt.END);labels[i].setPadding(0,dp(4),0,dp(2));expandedContent.addView(labels[i]);
            LinearLayout row=new LinearLayout(this);runButtons[i]=button("시작",()->togglePane(slot));
            duelButtons[i]=button("결투 OFF",()->{PopoService pane=pane(slot);boolean enabled=DuelSettings.enabled(pane);pane.getSharedPreferences("state",0).edit().putBoolean("duel_during_timer",!enabled).apply();refreshPanel();});
            addPanelButton(row,runButtons[i],0);addPanelButton(row,duelButtons[i],0);addPanelButton(row,button("창 연결",()->showBinding(slot)),0);expandedContent.addView(row);
        }
        panelParams=new WindowManager.LayoutParams(dp(PANEL_WIDTH_DP),WindowManager.LayoutParams.WRAP_CONTENT,WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY,
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE|WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,PixelFormat.TRANSLUCENT);
        panelParams.gravity=Gravity.TOP|Gravity.LEFT;
        android.content.SharedPreferences position=getSharedPreferences("multi-panel",0);
        panelParams.x=position.getInt("x",10);panelParams.y=position.getInt("y",55);
        handle.setOnTouchListener(new View.OnTouchListener(){int startX,startY;float downX,downY;
            public boolean onTouch(View view,MotionEvent event){
                if(event.getAction()==MotionEvent.ACTION_DOWN){inputBlockedUntil=SystemClock.uptimeMillis()+1500;startX=panelParams.x;startY=panelParams.y;downX=event.getRawX();downY=event.getRawY();return true;}
                if(event.getAction()==MotionEvent.ACTION_MOVE){inputBlockedUntil=SystemClock.uptimeMillis()+1500;panelParams.x=Math.max(0,startX+Math.round(event.getRawX()-downX));panelParams.y=Math.max(0,startY+Math.round(event.getRawY()-downY));clampPanel();wm.updateViewLayout(panel,panelParams);overlayBounds();return true;}
                if(event.getAction()==MotionEvent.ACTION_UP||event.getAction()==MotionEvent.ACTION_CANCEL){inputBlockedUntil=SystemClock.uptimeMillis()+300;clampPanel();getSharedPreferences("multi-panel",0).edit().putInt("x",panelParams.x).putInt("y",panelParams.y).apply();}return true;
            }});
        wm.addView(panel,panelParams);refreshPanel();
    }
    private void setCollapsed(boolean value){
        collapsed=value;if(expandedContent==null||panelParams==null)return;
        expandedContent.setVisibility(value?View.GONE:View.VISIBLE);panelParams.width=dp(PANEL_WIDTH_DP);
        panelHandle.setLayoutParams(new LinearLayout.LayoutParams(value?dp(HANDLE_WIDTH_DP):0,WindowManager.LayoutParams.WRAP_CONTENT,value?0:1));
        for(Button button:compactRunButtons)button.setVisibility(value?View.VISIBLE:View.GONE);
        collapseButton.setText(value?"＋":"−");
        clampPanel();
        if(wm!=null&&panel!=null&&panel.isAttachedToWindow())wm.updateViewLayout(panel,panelParams);
        if(panel!=null)panel.post(this::clampPanel);refreshPanel();
    }
    private void clampPanel(){
        if(panel==null||panelParams==null||wm==null)return;
        Point size=new Point();wm.getDefaultDisplay().getRealSize(size);if(size.x<=0||size.y<=0)return;
        int width=Math.min(dp(PANEL_WIDTH_DP),size.x),height=panel.getHeight();
        int x=GameWindowPolicy.clampPanelAxis(panelParams.x,size.x,width),y=GameWindowPolicy.clampPanelAxis(panelParams.y,size.y,height);
        if(width!=panelParams.width||x!=panelParams.x||y!=panelParams.y){
            panelParams.width=width;panelParams.x=x;panelParams.y=y;
            if(panel.isAttachedToWindow())wm.updateViewLayout(panel,panelParams);
        }
    }
    public void showBinding(int slot){
        List<GameWindowPolicy.Candidate> games=bindingCandidates();
        if(games.isEmpty()){pane(slot).status("표시 중인 크퀘 창이 없습니다");return;}
        String[] names=new String[games.size()];for(int i=0;i<names.length;i++){GameWindowPolicy.Candidate game=games.get(i);names[i]=GameWindowPolicy.position(game,games)+" · 창 "+game.id+" · "+game.packageName;}
        if(bindingDialog!=null)bindingDialog.dismiss();
        AlertDialog dialog=new AlertDialog.Builder(this).setTitle("슬롯 "+slot+" 게임 창 확인 후 선택").setItems(names,(which,index)->bind(slot,games.get(index).id)).setNegativeButton("닫기",null).create();
        bindingDialog=dialog;bindingDialogOpen=true;inputBlockedUntil=Long.MAX_VALUE;
        dialog.setOnDismissListener(ignored->{if(bindingDialog==dialog){bindingDialog=null;bindingDialogOpen=false;inputBlockedUntil=SystemClock.uptimeMillis()+350;}});
        if(dialog.getWindow()!=null)dialog.getWindow().setType(WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY);dialog.show();
    }
    void refreshPanel(){
        if(Looper.myLooper()!=Looper.getMainLooper()){main.post(this::refreshPanel);return;}
        if(labels==null||panes==null)return;
        boolean anyRunning=panes[0].running()||panes[1].running();
        boolean autoCollapse=anyRunning&&!wasAnyRunning;wasAnyRunning=anyRunning;
        if(autoCollapse&&!collapsed){setCollapsed(true);return;}
        panelHandle.setText(collapsed?"☷":"☷ 크퀘 멀티 · 이동");
        clampPanel();overlayBounds();List<GameWindowPolicy.Candidate> games=gameCandidates();
        for(int i=0;i<2;i++){
            PopoService pane=panes[i];GameWindowPolicy.Candidate game=GameWindowPolicy.selected(games,pane.selectedPackage(),pane.windowId());
            compactRunButtons[i].setText((i+1)+(pane.running()?" ▶":" ■"));
            compactRunButtons[i].setContentDescription((i+1)+"번 창 "+(pane.running()?"실행 중 · 누르면 정지":"정지 상태 · 누르면 재개"));
            labels[i].setText((i+1)+" "+GameWindowPolicy.position(game,games)+" · "+(pane.running()?"실행":"정지")+" · "+pane.cycles()+"회 / 티켓 "+pane.tickets()+" / 열쇠 "+pane.keys()+"\n"+pane.statusText());
            runButtons[i].setText(pane.running()?"정지":"시작");duelButtons[i].setText(DuelSettings.enabled(pane)?"결투 ON":"결투 OFF");
        }
    }
    static void trace(String category,String message){MultiDiagnostics.INSTANCE.record(SystemClock.uptimeMillis(),category,message);}
    static void traceState(String key,String message){long now=SystemClock.uptimeMillis();MultiDiagnostics.INSTANCE.state(now,key,message);MultiDiagnostics.INSTANCE.record(now,key,message);}
    private void traceWindows(List<WindowRecord> records,List<GameWindowPolicy.Candidate> games,Set<Integer> clear,List<Rect> displayCutouts){
        StringBuilder summary=new StringBuilder();
        for(WindowRecord w:records)summary.append(w.id).append('/').append(w.type).append('/').append(w.layer).append('/').append(w.pkg).append('/').append(w.title).append('/').append(w.bounds).append('/').append(w.region).append(';');
        summary.append("panel=").append(panelWindowId).append('/').append(overlaySnapshot).append(" clear=").append(clear).append(" cutouts=").append(displayCutouts);
        for(GameWindowPolicy.Candidate c:games)summary.append(" game=").append(c.id).append('/').append(c.packageName).append('/').append(c.left).append(',').append(c.top).append(',').append(c.right).append(',').append(c.bottom);
        String state=summary.toString();if(state.equals(lastWindowTrace))return;lastWindowTrace=state;
        traceState("windows","snapshot panel="+panelWindowId+" overlay="+overlaySnapshot+" clear="+clear+" windows="+state);
        for(WindowRecord w:records)traceState("window"+w.id,"id="+w.id+" type="+w.type+" layer="+w.layer+" pkg="+w.pkg+" title="+w.title+" outer="+w.bounds+" region="+w.region);
        for(GameWindowPolicy.Candidate c:games){
            Rect content=new PaneGeometry(new Rect(c.left,c.top,c.right,c.bottom)).contentBounds();
            traceState("candidate"+c.id,"id="+c.id+" pkg="+c.packageName+" application="+c.left+","+c.top+","+c.right+","+c.bottom+" content="+content+" clear="+clear.contains(c.id)+" visible="+occlusion(c,records,displayCutouts).hasVisibleContent()+" mask="+occlusion(c,records,displayCutouts).mask());
            StringBuilder blockers=new StringBuilder();
            if(!clear.contains(c.id))for(WindowRecord w:records){
                boolean own=w.type==AccessibilityWindowInfo.TYPE_ACCESSIBILITY_OVERLAY&&(panelWindowId>=0&&w.id==panelWindowId||getPackageName().equals(w.pkg)||panelWindowId<0&&isOurOverlay(w.bounds));
                if(w.id!=c.id&&w.layer>c.layer&&!own&&WindowRegionPolicy.intersects(w.region,w.bounds,content))blockers.append("id=").append(w.id).append(" type=").append(w.type).append(" layer=").append(w.layer).append(" pkg=").append(w.pkg).append(" outer=").append(w.bounds).append(" region=").append(w.region).append(';');
            }
            traceState("eligibility"+c.id,"game="+c.id+" clear="+clear.contains(c.id)+" blockers="+blockers);
        }
    }
    private void diagnosticFrame(PopoService.FrameRequest request,Bitmap canonical,Observation observation,long capturedAt){
        try{
            long now=SystemClock.uptimeMillis();
            if(!MultiDiagnostics.INSTANCE.frameDue(request.pane.slot,now))return;
            int width=canonical.getWidth(),height=canonical.getHeight();int[] pixels=new int[width*height];canonical.getPixels(pixels,0,width,0,0,width,height);
            String detail="window="+request.pane.windowId()+" pkg="+request.pane.selectedPackage()+" generation="+request.generation+" token="+request.token+" current="+request.current()+" application="+request.geometry.windowBounds()+" content="+request.geometry.contentBounds()+" controls="+request.controls+" capturedAt="+capturedAt+" age="+(now-capturedAt)+" screen="+(observation==null?"null":observation.screen);
            detail+=" itemType="+(observation==null?"null":observation.itemType)+" products="+(observation==null?0:observation.products.size())+" rawFarm="+request.rawFarmScreen+" farmOffsetX="+request.farmOffsetX+" duelEnabled="+DuelSettings.enabled(request.pane)+" duelActive="+request.pane.duelIsActive();
            if(observation!=null&&observation.duel!=null)detail+=" duelScreen="+observation.duel.observation.screen+" duelConfidence="+observation.duel.observation.confidence+" duelTickets="+observation.duel.observation.ticketState;
            Object quiz=observation==null?null:observation.quiz;
            if(quiz instanceof QuizSnapshot)detail+=" quizPresent="+((QuizSnapshot)quiz).observation.present+" quizCurrent="+((QuizSnapshot)quiz).current(request.token);
            MultiDiagnostics.INSTANCE.frame(request.pane.slot,width,height,pixels,detail);trace("frame"+request.pane.slot,detail);
            if(request.current())archiveGameDiagnostics(request.pane.slot,capturedAt,MultiDiagnostics.INSTANCE.snapshot(MultiActivity.diagnosticHeader()+"Frozen after the latest sampled game analysis.\n"));
        }catch(RuntimeException failure){trace("diagnostics","frame snapshot unavailable "+failure);}
    }
    private int dp(int value){return Math.round(value*getResources().getDisplayMetrics().density);}
}

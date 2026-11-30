package com.cq.popo;

import java.util.*;
import android.graphics.Rect;
import android.graphics.Region;
import java.util.concurrent.RejectedExecutionException;

/** Production bodies are inserted by the runner; only Android/root observations are doubled. */
public final class WindowCaptureHostTest {
    private static int checks;
    private static void check(boolean ok,String message){checks++;if(!ok)throw new AssertionError(message);}
    private static final class AccessibilityWindowInfo {
        static final int TYPE_APPLICATION=1,TYPE_SYSTEM=3,TYPE_ACCESSIBILITY_OVERLAY=4;
        final int id,type,layer;final String pkg;final Rect bounds,rootBounds;
        int rootReads;
        Runnable afterRootRead;
        String title="";boolean titleUnavailable;
        List<Rect> regionParts;
        AccessibilityWindowInfo(int id,int type,int layer,String pkg,Rect bounds,Rect rootBounds){
            this.id=id;this.type=type;this.layer=layer;this.pkg=pkg;this.bounds=new Rect(bounds);this.rootBounds=new Rect(rootBounds);
        }
        void getBoundsInScreen(Rect out){out.set(bounds);}
        void getRegionInScreen(Region out){if(regionParts==null)out.op(bounds,Region.Op.UNION);else for(Rect part:regionParts)out.op(part,Region.Op.UNION);}
        static AccessibilityWindowInfo obtain(AccessibilityWindowInfo source){return source;}
        void recycle(){}
        AccessibilityNodeInfo getRoot(){rootReads++;AccessibilityNodeInfo read=pkg==null?null:new AccessibilityNodeInfo(pkg,rootBounds);if(afterRootRead!=null)afterRootRead.run();return read;}
        int getId(){return id;}int getType(){return type;}int getLayer(){return layer;}
        CharSequence getTitle(){if(titleUnavailable)throw new IllegalStateException("title unavailable");return title;}
    }
    private static final class AccessibilityNodeInfo {
        final String pkg;final Rect bounds;
        AccessibilityNodeInfo(String pkg,Rect bounds){this.pkg=pkg;this.bounds=new Rect(bounds);}
        CharSequence getPackageName(){return pkg;}
        void getBoundsInScreen(Rect out){out.set(bounds);}
        void recycle(){}
    }
    private static final class Log {
        static void w(String tag,String message,Throwable failure){throw new AssertionError(message,failure);}
    }
    private static final class SystemClock {static long now=10000;static long uptimeMillis(){return now;}}
    private static final class AccessibilityEvent {
        static final int TYPE_WINDOWS_CHANGED=4194304,TYPE_WINDOW_STATE_CHANGED=32;
        static final int WINDOWS_CHANGE_ADDED=1,WINDOWS_CHANGE_REMOVED=2,WINDOWS_CHANGE_BOUNDS=8,WINDOWS_CHANGE_LAYER=16,WINDOWS_CHANGE_ACTIVE=32,WINDOWS_CHANGE_FOCUSED=64;
        final int type,id,changes;
        String pkg;
        AccessibilityEvent(int type,int id,int changes){this.type=type;this.id=id;this.changes=changes;}
        int getEventType(){return type;}int getWindowId(){return id;}int getWindowChanges(){return changes;}
        CharSequence getPackageName(){return pkg;}
    }
    private static final class Handler {
        final List<Runnable> pending=new ArrayList<>();void post(Runnable refresh){pending.add(refresh);}
        void drain(){while(!pending.isEmpty())pending.remove(0).run();}
    }
    private static final class ControlledExecutor {
        boolean inline;
        final List<Runnable> pending=new ArrayList<>();
        void execute(Runnable work){if(inline){work.run();return;}if(pending.size()>=2)throw new RejectedExecutionException();pending.add(work);}
        void runOne(int index){pending.remove(index).run();}
        void drain(){while(!pending.isEmpty())runOne(0);}
    }
    private static final class Gate {
        boolean active;boolean running(){return active;}void start(String pkg){active=true;}
    }
    private static final class Dummy {
        int starts,resets,cancels,recognitionResets,unavailable,geometryChanges;
        boolean ready(){return true;}boolean reset(){resets++;return true;}
        void cancel(PopoService pane){cancels++;}void resetTracking(){}void resetRecognition(){recognitionResets++;}
        void onUnavailable(){unavailable++;}void onGeometryChanged(){geometryChanges++;}
        void setTargetStage(int stage){}void start(){starts++;}
    }
    private static final class Prefs {int getInt(String name,int fallback){return fallback;}}
    private static final class PopoService {
        final WindowCaptureHostTest host;
        final int slot=1;
        PaneGeometry geometry;PaneOcclusion occlusion;boolean visible;long generation,actionEpoch,dueAt,farmReadyAfter;String packageName="",status="";int windowId=-1;
        int farmCancellations,targetStage=3;
        Dummy recognizer=new Dummy(),controller=new Dummy(),delegateCount=new Dummy(),shopGuard=new Dummy(),quizBridge=new Dummy(),recognition=new Dummy(),duelBridge=new Dummy(),townGesture=new Dummy();
        Gate gate=new Gate();
        PopoService(WindowCaptureHostTest host){this.host=host;}
        void cancelFarm(boolean revoke){if(!revoke)throw new AssertionError("window changes must revoke pending farm input");farmCancellations++;}
        void stopRun(){gate.active=false;}void status(String value){status=value;}
        void onAccessibilityEvent(AccessibilityEvent event){}
        Prefs getSharedPreferences(String name,int mode){return new Prefs();}
        // PRODUCTION_PANE_METHODS
    }

    private final List<AccessibilityWindowInfo> windows=new ArrayList<>();
    private final Set<String> approvedPackages=new HashSet<>();
    private final WindowIdentityCache<WindowIdentity> windowIdentities=new WindowIdentityCache<>();
    private final WindowMetadataCache<WindowScan> windowCache=new WindowMetadataCache<>();
    private final PopoService[] panes={new PopoService(this),new PopoService(this)};
    private final ControlledExecutor identityWorkers=new ControlledExecutor();
    private final Handler main=new Handler();
    private boolean destroyed;
    private void requestMetadataRefresh(boolean urgent){}
    private Rect cachedOverlay=new Rect(17,94,294,152);
    private volatile int panelWindowId=90;
    private final Dummy broker=new Dummy();
    private final Dummy gestureBroker=broker;
    private final String[] lastPaneTrace=new String[2],lastGateTrace=new String[2];
    private boolean bindingDialogOpen;
    private long inputBlockedUntil;
    private boolean screenUnlocked(){return true;}
    private int wakes;
    private Dummy broker(){return broker;}
    private void wakeCapture(){wakes++;}
    private boolean slotAllowed(PopoService pane){return true;}
    private List<AccessibilityWindowInfo> getWindows(){return windows;}
    private String getPackageName(){return "com.cq.popo.multi";}
    private boolean manualApplication(String pkg){return GameWindowPolicy.manualPackage(pkg);}
    private Rect overlayBounds(){return new Rect(cachedOverlay);}
    private static void trace(String kind,String detail){}
    private void traceWindows(List<WindowRecord> records,List<GameWindowPolicy.Candidate> games,Set<Integer> clear,List<Rect> cutouts){}
    static void traceState(String key,String message){}
    private Rect displayClient;
    private final List<Rect> displayCutouts=new ArrayList<>();private boolean cutoutUnavailable;
    private static final class Insets {
        final int left,top,right,bottom;
        Insets(int left,int top,int right,int bottom){this.left=left;this.top=top;this.right=right;this.bottom=bottom;}
    }
    private static final class DisplayCutout {
        final List<Rect> bounds;DisplayCutout(List<Rect> bounds){this.bounds=bounds;}
        List<Rect> getBoundingRects(){return bounds;}
    }
    private static final class WindowInsets {
        static final class Type {static int statusBars(){return 1;}static int navigationBars(){return 2;}}
        final Insets bars;final DisplayCutout cutout;boolean barFailure;
        WindowInsets(Insets bars,List<Rect> cutouts){this.bars=bars;this.cutout=new DisplayCutout(cutouts);}
        Insets getInsets(int types){if(barFailure)throw new IllegalStateException("bar insets unavailable");return bars;}
        DisplayCutout getDisplayCutout(){return cutout;}
    }
    private static final class WindowMetrics {
        final Rect bounds;final WindowInsets insets;
        WindowMetrics(Rect bounds,Insets bars,List<Rect> cutouts){this.bounds=bounds;this.insets=new WindowInsets(bars,cutouts);}
        Rect getBounds(){return bounds;}WindowInsets getWindowInsets(){return insets;}
    }
    private final class WindowManager {
        int reads;WindowMetrics first,second;
        WindowMetrics getMaximumWindowMetrics(){
            reads++;if(first!=null)return reads==1?first:second;
            if(cutoutUnavailable)throw new IllegalStateException("display unavailable");
            return new WindowMetrics(displayClient==null?new Rect(-1000000,-1000000,1000000,1000000):displayClient,new Insets(0,0,0,0),displayCutouts);
        }
    }
    private final WindowManager wm=new WindowManager();
    private static final class MultiDiagnostics {
        static final MultiDiagnostics INSTANCE=new MultiDiagnostics();void state(long now,String key,String value){}
    }
    // PRODUCTION_HOST_METHODS
    private WindowScan settledScan(){
        WindowScan scan=null;
        for(int i=0;i<4;i++){scan=scanWindows();identityWorkers.drain();}
        return scan;
    }

    private static WindowCaptureHostTest world(String ownOverlayRoot){
        WindowCaptureHostTest host=new WindowCaptureHostTest();String cq=GameWindowPolicy.CQ_PACKAGE;
        host.windows.add(new AccessibilityWindowInfo(7,1,1,cq,new Rect(0,73,709,754),new Rect(0,73,709,754)));
        // The lower application's root excludes its bottom system/navigation inset.
        host.windows.add(new AccessibilityWindowInfo(11,1,1,cq,new Rect(0,768,709,1536),new Rect(0,768,709,1448)));
        host.windows.add(new AccessibilityWindowInfo(90,4,8,ownOverlayRoot,new Rect(17,94,424,435),new Rect(17,94,424,435)));
        return host;
    }
    private static void ownOverlayIdentity(){
        WindowCaptureHostTest host=world(null);WindowScan scan=host.settledScan();
        check(scan.games.size()==2,"same-package game windows retain distinct identities");
        check(scan.unobscured.contains(7),"known own overlay ID must admit upper pane with null root and stale panel bounds");
        check(scan.unobscured.contains(11),"own overlay does not suspend lower pane");
        check("위쪽".equals(GameWindowPolicy.position(scan.byId.get(7),scan.games)),"upper label uses selected exact window identity");
        host.windows.add(new AccessibilityWindowInfo(91,4,9,null,new Rect(0,200,709,300),new Rect()));
        scan=host.settledScan();
        check(!scan.unobscured.contains(7),"distinct-ID rootless foreign overlay must still block upper pane");
        check(scan.unobscured.contains(11),"foreign upper cover does not suspend lower pane");
        WindowCaptureHostTest missingIdentity=world(null);missingIdentity.panelWindowId=-1;
        check(!missingIdentity.settledScan().unobscured.contains(7),"unknown panel identity with no package/bounds match fails closed");
        WindowCaptureHostTest wrongType=world(null);wrongType.windows.set(2,new AccessibilityWindowInfo(90,1,8,null,new Rect(17,94,424,435),new Rect()));
        check(!wrongType.settledScan().unobscured.contains(7),"same numeric ID never exempts a non-accessibility-overlay cover");
        WindowCaptureHostTest rootFallback=world("com.cq.popo.multi");rootFallback.panelWindowId=-1;
        check(rootFallback.settledScan().unobscured.contains(7),"readable own package remains a valid overlay fallback");
        WindowCaptureHostTest boundsFallback=world(null);boundsFallback.panelWindowId=-1;boundsFallback.cachedOverlay=new Rect(14,91,427,438);
        check(boundsFallback.settledScan().unobscured.contains(7),"matching own bounds remain a valid overlay fallback");
        WindowCaptureHostTest sameBoundsForeign=world(null);sameBoundsForeign.cachedOverlay=new Rect(14,91,427,438);
        sameBoundsForeign.windows.add(new AccessibilityWindowInfo(91,4,9,null,new Rect(17,94,424,435),new Rect()));
        check(!sameBoundsForeign.settledScan().unobscured.contains(7),"known own overlay ID must not exempt a distinct foreign overlay merely sharing its bounds");
    }
    private static void applicationRootBounds(){
        WindowCaptureHostTest host=world("com.cq.popo.multi");WindowScan scan=host.settledScan();
        GameWindowPolicy.Candidate lower=scan.byId.get(11);
        check(lower!=null&&lower.top==768&&lower.bottom==1448,"candidate must use application root bounds excluding navigation area");
        PopoService bound=new PopoService(host);bound.bind(lower);
        Rect window=bound.geometry.windowBounds(),content=bound.geometry.contentBounds();
        check(window.equals(new Rect(0,768,709,1448)),"production bind retains root-based candidate geometry");
        check(content.equals(new Rect(0,909,709,1307)),"root-based lower pane crops exactly y909..1307");
        check(bound.windowId==11&&bound.packageName.equals(GameWindowPolicy.CQ_PACKAGE),"root geometry does not alter selected identity");
        // Covers must retain their outer bounds even when their root is smaller.
        host.windows.add(new AccessibilityWindowInfo(92,1,9,"foreign.app",new Rect(0,900,709,1400),new Rect(0,1350,709,1400)));
        check(!host.settledScan().unobscured.contains(11),"foreign cover uses outer window bounds rather than a root that misses lower content");
        WindowCaptureHostTest noRootBounds=world("com.cq.popo.multi");
        noRootBounds.windows.set(1,new AccessibilityWindowInfo(11,1,1,GameWindowPolicy.CQ_PACKAGE,new Rect(0,768,709,1536),new Rect()));
        GameWindowPolicy.Candidate fallback=noRootBounds.settledScan().byId.get(11);
        check(fallback!=null&&fallback.top==768&&fallback.bottom==1536,"unavailable root geometry falls back to known outer bounds");
        WindowCaptureHostTest thinRoot=world("com.cq.popo.multi");
        thinRoot.windows.set(1,new AccessibilityWindowInfo(11,1,1,GameWindowPolicy.CQ_PACKAGE,new Rect(0,768,709,1536),new Rect(708,768,709,1448)));
        check(thinRoot.settledScan()!=null,"transient one-pixel root intersection must not terminate metadata refresh");
        Rect outer=new Rect(0,768,709,1536),root=new Rect(-10,700,720,1448);
        Rect clipped=PaneGeometry.applicationBounds(outer,root);
        check(clipped.equals(new Rect(0,768,709,1448)),"root bounds cannot expand the Android window");
        check(outer.equals(new Rect(0,768,709,1536))&&root.equals(new Rect(-10,700,720,1448)),"bounds resolver does not mutate observations");
        check(PaneGeometry.applicationBounds(outer,new Rect(800,0,900,100)).equals(outer),"disjoint root geometry cannot replace the selected window");
        check(PaneGeometry.applicationBounds(outer,null).equals(outer),"missing root geometry retains the known window");
    }
    private static void startIntentWaitsForBoundWindow(){
        WindowCaptureHostTest host=world("com.cq.popo.multi");
        PopoService pane=new PopoService(host);pane.bind(host.settledScan().byId.get(7));pane.visible=false;
        pane.startRun();
        check(pane.running()&&pane.controller.starts==1,"bound hidden pane must retain explicit Start intent while waiting for visibility");
        check(!pane.status.equals("창 연결에서 표시 중인 크퀘 창을 선택하세요"),"bound hidden pane must not emit an unbound selection prompt");
        check(!pane.wantsCapture(10000)&&!pane.physicalAllowed(),"hidden bound run cannot capture or authorize physical input");
        pane.visible=true;
        check(pane.wantsCapture(10000)&&pane.physicalAllowed(),"visibility recovery resumes the existing explicit run without a second Start");
        PopoService unbound=new PopoService(host);int wakes=host.wakes;unbound.startRun();
        check(!unbound.running()&&unbound.controller.starts==0,"truly unbound pane must remain stopped after Start");
        check(!unbound.wantsCapture(10000)&&!unbound.physicalAllowed()&&host.wakes==wakes,"unbound pane cannot wake capture or authorize input");
    }
    private static void fastSnapshotNeverReadsRoots(){
        WindowCaptureHostTest host=world(null);host.scanWindows();
        for(AccessibilityWindowInfo window:host.windows)check(window.rootReads==0,"fast live-window snapshot must not synchronously read any root");
        check(host.identityWorkers.pending.size()==2,"first discovery reserves independent bounded jobs for both games");
        host.identityWorkers.runOne(1);
        WindowScan partial=host.scanWindows();
        check(partial.byId.containsKey(11)&&!partial.byId.containsKey(7),"one unread root cannot starve another window's completed discovery");
        check(host.windows.get(0).rootReads==0,"known peer is usable while first root has not returned");
        int lowerReads=host.windows.get(1).rootReads;
        for(int i=0;i<100;i++)check(host.scanWindows().byId.containsKey(11),"fast repeated scans preserve continuously live peer identity");
        check(host.windows.get(1).rootReads==lowerReads,"known window does not repeat root/package discovery");
    }
    private static void manualCloneDiscovery(){
        WindowCaptureHostTest host=world(null);String clone="example.cq.clone";
        host.windows.set(1,new AccessibilityWindowInfo(11,1,1,clone,new Rect(0,768,709,1536),new Rect(0,768,709,1448)));
        WindowScan scan=host.settledScan();
        check(scan.manual.size()==2&&scan.byId.size()==1,"first discovery preserves clone in manual choices without automatic approval");
        check(scan.manual.get(1).packageName.equals(clone)&&!scan.manual.get(1).userApproved,"clone identity is exact and unapproved");
        host.approvedPackages.add(clone);scan=host.settledScan();
        check(scan.byId.containsKey(11)&&scan.byId.get(11).userApproved,"explicit approval reuses live clone identity");
        check(GameWindowPolicy.automaticCandidates(scan.games).size()==1,"approved clone never expands automatic pairing");
    }
    private static void peerRegionsAndLayerFlip(){
        WindowCaptureHostTest host=new WindowCaptureHostTest();String clone="example.cq.clone";host.approvedPackages.add(clone);
        Rect full=new Rect(0,0,709,1536),top=new Rect(0,73,709,754),lower=new Rect(0,768,709,1448);
        AccessibilityWindowInfo a=new AccessibilityWindowInfo(7,1,1,GameWindowPolicy.CQ_PACKAGE,full,top);
        AccessibilityWindowInfo b=new AccessibilityWindowInfo(11,1,2,clone,full,lower);
        a.regionParts=Arrays.asList(top,new Rect(0,0,709,1),new Rect(0,1535,709,1536));
        b.regionParts=Arrays.asList(lower,new Rect(0,0,709,1),new Rect(0,1535,709,1536));
        host.windows.add(a);host.windows.add(b);WindowScan scan=host.settledScan();
        check(scan.games.size()==2&&scan.unobscured.size()==2,"fullscreen enclosing bounds with disjoint actual regions admit both bound-capable games");
        AccessibilityWindowInfo high=new AccessibilityWindowInfo(7,1,3,GameWindowPolicy.CQ_PACKAGE,full,top);high.regionParts=a.regionParts;
        host.windows.set(0,high);scan=host.scanWindows();
        check(scan.unobscured.size()==2,"focus layer flip does not create peer cover from enclosing bounds");
        high.regionParts=Arrays.asList(full);scan=host.scanWindows();
        check(scan.unobscured.contains(7)&&!scan.unobscured.contains(11),"genuine higher peer region overlap blocks lower game");
        high.regionParts=Collections.emptyList();scan=host.scanWindows();
        check(!scan.unobscured.contains(11),"missing peer region conservatively falls back to enclosing bounds");
        high.regionParts=a.regionParts;
        host.windows.add(new AccessibilityWindowInfo(91,4,9,null,new Rect(0,200,709,300),new Rect()));
        scan=host.scanWindows();
        check(!scan.unobscured.contains(7)&&scan.unobscured.contains(11),"unknown foreign overlay real overlap still blocks affected pane");
    }
    private static void eventRevokesOnlyChangedClient(){
        WindowCaptureHostTest host=world(null);WindowScan known=host.settledScan();
        host.windowCache.publish(known,10000,host.windowCache.epoch());
        // The application/client resized within the same outer window rectangle.
        AccessibilityWindowInfo old=host.windows.get(0);
        host.windows.set(0,new AccessibilityWindowInfo(7,1,1,old.pkg,old.bounds,new Rect(0,73,709,650)));
        host.onAccessibilityEvent(new AccessibilityEvent(AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED,7,0));
        check(host.windowCache.fresh(10000)==null,"state-change event immediately revokes input metadata carrying old client geometry");
        WindowScan changing=host.scanWindows();
        check(!changing.byId.containsKey(7)&&changing.byId.containsKey(11),"changed client waits for new root while uninterrupted peer identity remains usable");
        host.identityWorkers.drain();WindowScan resized=host.scanWindows();
        check(resized.byId.get(7).bottom==650,"fresh discovery replaces stale client bounds despite unchanged outer bounds");
        check(new PaneGeometry(new Rect(0,73,709,650)).contentBounds().top==162,"resized crop follows current client geometry");
        host.windowCache.publish(resized,10000,host.windowCache.epoch());
        long previousLiveEpoch=host.windowCache.epoch();
        host.onAccessibilityEvent(new AccessibilityEvent(AccessibilityEvent.TYPE_WINDOWS_CHANGED,7,AccessibilityEvent.WINDOWS_CHANGE_LAYER|AccessibilityEvent.WINDOWS_CHANGE_ACTIVE|AccessibilityEvent.WINDOWS_CHANGE_FOCUSED));
        check(host.windowCache.fresh(10000)==null,"layer focus or active change immediately revokes previous live input authorization");
        check(!host.windowCache.publish(resized,10000,previousLiveEpoch),"old in-flight live snapshot cannot restore authorization after layer event");
        check(host.scanWindows().byId.size()==2,"focus active and layer changes retain discovered root identities");
        check(host.identityWorkers.pending.isEmpty(),"focus-only event launches no root work");
        host.onAccessibilityEvent(new AccessibilityEvent(AccessibilityEvent.TYPE_WINDOWS_CHANGED,11,AccessibilityEvent.WINDOWS_CHANGE_BOUNDS));
        check(host.windowCache.fresh(10000)==null,"bounds event revokes old physical mapping immediately");
        WindowScan lowerChange=host.scanWindows();
        check(lowerChange.byId.containsKey(7)&&!lowerChange.byId.containsKey(11),"bounds event revokes only affected window identity");
        host.identityWorkers.drain();host.settledScan();
        host.onAccessibilityEvent(new AccessibilityEvent(AccessibilityEvent.TYPE_WINDOWS_CHANGED,7,AccessibilityEvent.WINDOWS_CHANGE_ADDED));
        check(!host.scanWindows().byId.containsKey(7),"added same numeric ID cannot inherit previous window identity");
        host.identityWorkers.drain();host.settledScan();
        host.onAccessibilityEvent(new AccessibilityEvent(AccessibilityEvent.TYPE_WINDOWS_CHANGED,11,AccessibilityEvent.WINDOWS_CHANGE_REMOVED));
        check(!host.scanWindows().byId.containsKey(11),"removed event revokes identity even before next window-list disappearance");
        host.identityWorkers.drain();host.settledScan();
        host.onAccessibilityEvent(new AccessibilityEvent(AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED,-1,0));
        check(host.scanWindows().games.isEmpty(),"unidentified geometry event conservatively revokes all cached clients");
    }
    private static void runningWindowRecoveryClearsUnavailableStatus(){
        WindowCaptureHostTest host=world(null);
        GameWindowPolicy.Candidate top=host.settledScan().byId.get(7);
        PopoService pane=new PopoService(host);pane.bind(top);pane.startRun();
        long initialGeneration=pane.generation;
        int initialBrokerCancels=host.broker.cancels;
        int initialQuizResets=pane.quizBridge.resets;
        int initialRecognitionResets=pane.recognition.recognitionResets;
        int initialTownResets=pane.townGesture.resets;

        pane.updateWindow(top,false);
        String unavailable=pane.status;
        check(pane.running()&&!pane.windowVisible()&&!pane.wantsCapture(10000)&&!pane.physicalAllowed(),"a hidden selected window retains Start intent but cannot capture or submit input");
        check(pane.generation==initialGeneration+1&&pane.farmCancellations==1&&host.broker.cancels==initialBrokerCancels+1,"hiding revokes the pane generation and pending input");
        check(pane.quizBridge.resets==initialQuizResets+1&&pane.recognition.recognitionResets==initialRecognitionResets+1&&pane.townGesture.resets==initialTownResets+1,"hiding clears recognition and continued pane actions");
        check(pane.controller.unavailable==1&&pane.duelBridge.unavailable==1&&pane.duelBridge.geometryChanges==0,"hiding suspends controllers without reporting a geometry change");

        pane.updateWindow(top,true);
        check(pane.running()&&pane.windowVisible()&&pane.wantsCapture(10000)&&pane.physicalAllowed(),"recovering the same selected window resumes the existing run");
        check(pane.generation==initialGeneration+2&&pane.farmCancellations==2&&host.broker.cancels==initialBrokerCancels+2,"recovery still fences all actions from before the visibility transition");
        check(pane.quizBridge.resets==initialQuizResets+2&&pane.recognition.recognitionResets==initialRecognitionResets+2&&pane.townGesture.resets==initialTownResets+2,"recovery preserves recognition and gesture resets");
        check(pane.controller.unavailable==2&&pane.duelBridge.unavailable==1&&pane.duelBridge.geometryChanges==0,"recovery preserves controller reset without another hidden or resized duel transition");
        check(!pane.status.isEmpty()&&!pane.status.equals(unavailable),"a recovered running window must clear the old unavailable status before its next frame");

        pane.status("recognition result");
        pane.updateWindow(top,true);
        check(pane.status.equals("recognition result")&&pane.generation==initialGeneration+2,"unchanged visible metadata must preserve the current recognition status and action generation");
        pane.updateWindow(top,false);pane.stopRun();pane.status("stopped");pane.updateWindow(top,true);
        check(!pane.running()&&pane.status.equals("stopped"),"a stopped pane does not display a running recovery status or restart on visibility recovery");
    }
    private static void actualLoggedInsetsAndPartialCover(){
        WindowCaptureHostTest host=new WindowCaptureHostTest();host.displayClient=new Rect(0,112,1080,2205);String cq=GameWindowPolicy.CQ_PACKAGE;
        host.windows.add(new AccessibilityWindowInfo(25258,1,0,cq,new Rect(0,0,1080,1147),new Rect(0,0,1080,1147)));
        host.windows.add(new AccessibilityWindowInfo(25257,1,1,cq,new Rect(0,1170,1080,2340),new Rect(0,1170,1080,2340)));
        host.windows.add(new AccessibilityWindowInfo(8827,3,5,null,new Rect(1033,516,1080,933),new Rect()));
        WindowScan scan=host.settledScan();
        GameWindowPolicy.Candidate top=scan.byId.get(25258),bottom=scan.byId.get(25257);
        check(new PaneGeometry(new Rect(top.left,top.top,top.right,top.bottom)).contentBounds().equals(new Rect(0,326,1080,933)),"logged upper task is clipped to actual display client before centering");
        check(new PaneGeometry(new Rect(bottom.left,bottom.top,bottom.right,bottom.bottom)).contentBounds().equals(new Rect(0,1384,1080,1991)),"logged lower crop moves67px upward using navigation inset");
        check(!scan.unobscured.contains(25258)&&scan.visible.contains(25258)&&scan.visible.contains(25257),"real47px strip preserves visible game portions without claiming the upper pane fully clear");
        android.graphics.Path free=new android.graphics.Path();free.moveTo(500,800);
        android.graphics.Path blocked=new android.graphics.Path();blocked.moveTo(1050,800);
        check(scan.occlusions.get(25258).allows(free),"upper gesture outside the foreign strip remains eligible");
        check(!scan.occlusions.get(25258).allows(blocked),"gesture on the exact system window remains blocked");
        host.windows.add(new AccessibilityWindowInfo(99,3,9,null,new Rect(0,326,1080,933),new Rect()));
        check(!host.settledScan().visible.contains(25258),"full opaque cover still suspends capture and input");
        host.windows.remove(host.windows.size()-1);host.windows.get(2).regionParts=new java.util.ArrayList<Rect>();
        scan=host.settledScan();check(!scan.occlusions.get(25258).allows(blocked),"empty OS region still uses conservative outer bounds");
    }
    private static void landscapeObservedBars(){
        WindowCaptureHostTest host=new WindowCaptureHostTest();host.displayClient=new Rect(0,0,1536,709);String cq=GameWindowPolicy.CQ_PACKAGE;
        host.windows.add(new AccessibilityWindowInfo(7,1,1,cq,new Rect(0,0,754,709),new Rect(0,0,754,709)));
        host.windows.add(new AccessibilityWindowInfo(11,1,1,cq,new Rect(768,0,1536,709),new Rect(768,0,1536,709)));
        AccessibilityWindowInfo leftStatus=new AccessibilityWindowInfo(20,3,9,null,new Rect(0,0,754,55),new Rect());leftStatus.title="StatusBar";
        AccessibilityWindowInfo rightStatus=new AccessibilityWindowInfo(21,3,9,null,new Rect(768,0,1448,55),new Rect());rightStatus.title="StatusBar";
        AccessibilityWindowInfo nav=new AccessibilityWindowInfo(22,3,9,null,new Rect(1448,0,1536,709),new Rect());nav.title="NavigationBar0";
        host.windows.add(leftStatus);host.windows.add(rightStatus);host.windows.add(nav);
        WindowScan scan=host.settledScan();GameWindowPolicy.Candidate left=scan.byId.get(7),right=scan.byId.get(11);
        check(new Rect(left.left,left.top,left.right,left.bottom).equals(new Rect(0,55,754,709)),"real host must supplement zero overlay insets with left visible status metadata");
        check(new Rect(right.left,right.top,right.right,right.bottom).equals(new Rect(768,55,1448,709)),"real host must use independent right status and navigation edges");
        check(scan.unobscured.contains(7)&&scan.unobscured.contains(11),"bars outside corrected content must not suspend either pane");
        check(leftStatus.rootReads==0&&rightStatus.rootReads==0&&nav.rootReads==0,"system-bar identity must never query root/package Binder work");
        PopoService pane=host.panes[0];pane.bind(left);long before=pane.generation;
        host.windows.remove(leftStatus);scan=host.settledScan();pane.updateWindow(scan.byId.get(7),true);
        check(pane.geometry.windowBounds().equals(new Rect(0,0,754,709))&&pane.generation>before,"hiding a bar must restore client bounds and revoke old touch geometry");
        rightStatus.titleUnavailable=true;host.displayClient=null;scan=host.settledScan();right=scan.byId.get(11);
        check(right!=null&&right.top==0&&right.right==1448,"unreadable status title keeps window discovery and independent navigation correction");
        check(scan.visible.contains(7)&&scan.visible.contains(11),"unreadable titles must not remove live game candidates");
    }
    private static void recordedLandscapeCutoutSafety(){
        WindowCaptureHostTest host=new WindowCaptureHostTest();host.displayClient=new Rect(0,84,2205,1080);String cq=GameWindowPolicy.CQ_PACKAGE;
        host.windows.add(new AccessibilityWindowInfo(27438,1,0,cq,new Rect(0,0,1147,1080),new Rect(0,0,1147,1080)));
        host.windows.add(new AccessibilityWindowInfo(27439,1,1,cq,new Rect(1170,0,2340,1080),new Rect(1170,0,2340,1080)));
        // Literal reported bar/partial-cover observations. Their titles are not
        // required when the visible bar metrics already resolve the viewport.
        AccessibilityWindowInfo nav=new AccessibilityWindowInfo(211,3,6,null,new Rect(2205,0,2340,1080),new Rect());nav.title="내비게이션 바";host.windows.add(nav);
        host.windows.add(new AccessibilityWindowInfo(217,3,4,null,new Rect(0,0,2205,84),new Rect()));
        host.windows.add(new AccessibilityWindowInfo(8827,3,5,null,new Rect(0,84,47,285),new Rect()));
        host.windows.add(new AccessibilityWindowInfo(27441,5,3,null,new Rect(1116,402,1200,678),new Rect()));
        // The report did not record physical cutout boundingRects. This explicit
        // Android observation tests a local camera hole, not a guessed device hole.
        Rect camera=new Rect(0,480,104,600);host.displayCutouts.add(camera);
        WindowScan scan=host.settledScan();GameWindowPolicy.Candidate left=scan.byId.get(27438),right=scan.byId.get(27439);
        check(new Rect(left.left,left.top,left.right,left.bottom).equals(new Rect(0,84,1147,1080)),"recorded left game must preserve full root width");
        check(new PaneGeometry(new Rect(left.left,left.top,left.right,left.bottom)).contentBounds().equals(new Rect(0,259,1147,904)),"recorded left corrected crop is full width");
        check(new PaneGeometry(new Rect(right.left,right.top,right.right,right.bottom)).contentBounds().equals(new Rect(1170,291,2205,873)),"recorded right recognized crop remains unchanged");
        android.graphics.Path cameraTap=new android.graphics.Path();cameraTap.moveTo(50,520);
        android.graphics.Path clearSafeStrip=new android.graphics.Path();clearSafeStrip.moveTo(50,700);
        android.graphics.Path partialSide=new android.graphics.Path();partialSide.moveTo(20,270);
        android.graphics.Path divider=new android.graphics.Path();divider.moveTo(1130,520);
        PaneOcclusion frozen=scan.occlusions.get(27438);
        check(!frozen.allows(cameraTap),"a physical camera hole remains a blocked local screen region");
        check(frozen.allows(clearSafeStrip),"the rest of a camera safe-inset strip remains usable game content");
        check(!frozen.allows(partialSide)&&!frozen.allows(divider),"recorded narrow system edge and split divider remain exact occlusions");
        check(scan.visible.contains(27438)&&scan.visible.contains(27439),"physical/local covers preserve both readable panes");
        camera.set(0,700,104,800);WindowScan next=host.settledScan();
        check(!frozen.allows(cameraTap)&&frozen.allows(clearSafeStrip),"published camera masks do not mutate when later metadata changes");
        check(next.occlusions.get(27438).allows(cameraTap)&&!next.occlusions.get(27438).allows(clearSafeStrip),"next window scan owns its independent camera mask");
        host.cutoutUnavailable=true;WindowScan unavailable=host.settledScan();
        check(unavailable.games.isEmpty()&&unavailable.visible.isEmpty(),"failed physical display metadata must suspend fresh capture/input authorization");
    }
    private static void atomicDisplayObservation(){
        WindowCaptureHostTest host=new WindowCaptureHostTest();String cq=GameWindowPolicy.CQ_PACKAGE;
        host.windows.add(new AccessibilityWindowInfo(27438,1,0,cq,new Rect(0,0,1147,1080),new Rect(0,0,1147,1080)));
        host.windows.add(new AccessibilityWindowInfo(27439,1,1,cq,new Rect(1170,0,2340,1080),new Rect(1170,0,2340,1080)));
        host.settledScan();
        Rect camera=new Rect(0,480,104,600);
        host.wm.first=new WindowMetrics(new Rect(0,0,2340,1080),new Insets(0,84,135,0),Collections.singletonList(camera));
        host.wm.second=new WindowMetrics(new Rect(0,0,1080,2340),new Insets(0,112,0,135),Collections.singletonList(new Rect(400,700,500,800)));
        host.wm.reads=0;WindowScan scan=host.scanWindows();
        check(host.wm.reads==1,"one scan must read one WindowMetrics observation for viewport and physical cutouts");
        GameWindowPolicy.Candidate left=scan.byId.get(27438),right=scan.byId.get(27439);
        check(new PaneGeometry(new Rect(left.left,left.top,left.right,left.bottom)).contentBounds().equals(new Rect(0,259,1147,904)),"single landscape snapshot preserves corrected left crop");
        check(new PaneGeometry(new Rect(right.left,right.top,right.right,right.bottom)).contentBounds().equals(new Rect(1170,291,2205,873)),"single landscape snapshot preserves working right crop");
        android.graphics.Path cameraTap=new android.graphics.Path();cameraTap.moveTo(50,520);
        android.graphics.Path otherRotation=new android.graphics.Path();otherRotation.moveTo(450,750);
        PaneOcclusion frozen=scan.occlusions.get(27438);
        check(!frozen.allows(cameraTap)&&frozen.allows(otherRotation),"the mask must use the same landscape observation rather than next-rotation cutouts");
        camera.set(0,700,104,800);
        check(!frozen.allows(cameraTap),"source metrics mutation cannot change the published observation");
        host.wm.first.insets.barFailure=true;host.wm.reads=0;WindowScan failed=host.scanWindows();
        check(host.wm.reads==1&&failed.games.isEmpty()&&failed.visible.isEmpty(),"failed first bar query must suspend the scan without reading a successful second display state");
    }
    private static void failedBarObservation(){
        WindowCaptureHostTest host=new WindowCaptureHostTest();String cq=GameWindowPolicy.CQ_PACKAGE;
        host.windows.add(new AccessibilityWindowInfo(27438,1,0,cq,new Rect(0,0,1147,1080),new Rect(0,0,1147,1080)));host.settledScan();
        host.wm.first=new WindowMetrics(new Rect(0,0,2340,1080),new Insets(0,84,135,0),Collections.<Rect>emptyList());
        host.wm.first.insets.barFailure=true;
        host.wm.second=new WindowMetrics(new Rect(0,0,2340,1080),new Insets(0,84,135,0),Collections.<Rect>emptyList());
        host.wm.reads=0;WindowScan scan=host.scanWindows();
        check(scan.games.isEmpty()&&scan.visible.isEmpty(),"unavailable bar insets must not fall through to an unclipped task/root using a second successful cutout query");
    }
    private static AccessibilityEvent samePackageState(int id){
        AccessibilityEvent event=new AccessibilityEvent(AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED,id,0);
        event.pkg=GameWindowPolicy.CQ_PACKAGE;return event;
    }
    private static WindowCaptureHostTest runningWorld(){
        SystemClock.now=10000;WindowCaptureHostTest host=world(null);WindowScan known=host.settledScan();
        host.windowCache.publish(known,SystemClock.now,host.windowCache.epoch());host.applyWindows(known);host.panes[0].startRun();return host;
    }
    private static WindowScan publishScan(WindowCaptureHostTest host){
        WindowScan scan=host.scanWindows();host.windowCache.publish(scan,SystemClock.now,host.windowCache.epoch());host.applyWindows(scan);return scan;
    }
    private static void sameWindowRefreshPreservesGestureGeneration(){
        WindowCaptureHostTest host=runningWorld();PopoService pane=host.panes[0];long generation=pane.generation;int cancels=host.broker.cancels;
        host.onAccessibilityEvent(samePackageState(7));WindowScan pending=publishScan(host);
        check(!pending.byId.containsKey(7)&&!host.liveSlotAllowed(pane),"pending root verification must not authorize a new or queued physical action");
        check(pane.windowVisible()&&pane.generation==generation&&host.broker.cancels==cancels,"same-key same-package refresh must not cancel an accepted gesture while the root is pending");
        SystemClock.now++;host.identityWorkers.drain();
        // A pending snapshot already queued for publication remains non-authorizing,
        // but completion of the identical root must not turn it into a disappearance.
        host.applyWindows(pending);
        check(pane.windowVisible()&&pane.generation==generation&&!host.liveSlotAllowed(pane),"identical completed root preserves continuity until a verified live scan is published");
        WindowScan verified=publishScan(host);
        check(verified.byId.containsKey(7)&&host.liveSlotAllowed(pane)&&pane.generation==generation&&host.broker.cancels==cancels,"one-millisecond identical root refresh restores guards without cancelling the accepted stroke");
    }
    private static void pendingRefreshExpiresWithoutRenewal(){
        WindowCaptureHostTest host=runningWorld();PopoService pane=host.panes[0];host.onAccessibilityEvent(samePackageState(7));publishScan(host);
        SystemClock.now+=600;host.onAccessibilityEvent(samePackageState(7));publishScan(host);
        SystemClock.now=11201;publishScan(host);
        check(!pane.windowVisible()&&!host.liveSlotAllowed(pane),"repeated same-package events and fresh scans cannot extend the 1200ms pending-root continuity deadline");
    }
    private static void rootCompletingDuringScanCannotPulseMissing(){
        WindowCaptureHostTest host=runningWorld();PopoService pane=host.panes[0];long generation=pane.generation;int cancels=host.broker.cancels;
        host.onAccessibilityEvent(samePackageState(7));host.identityWorkers.inline=true;publishScan(host);
        check(pane.windowVisible()&&pane.generation==generation&&host.broker.cancels==cancels,"root completion between discovery submission and snapshot publication cannot create a missing-window pulse");
    }
    private static void newerStateEventRequiresNewRootRead(){
        WindowCaptureHostTest host=runningWorld();host.main.drain();PopoService pane=host.panes[0];AccessibilityWindowInfo rootA=host.windows.get(0);
        AccessibilityWindowInfo rootB=new AccessibilityWindowInfo(7,1,1,rootA.pkg,rootA.bounds,new Rect(0,73,709,650));
        host.onAccessibilityEvent(samePackageState(7));publishScan(host);
        long deadline=host.windowIdentities.refreshDeadline(new WindowIdentityCache.Key(7,1,0,73,709,754));
        rootA.afterRootRead=()->{SystemClock.now=10001;host.windows.set(0,rootB);host.onAccessibilityEvent(samePackageState(7));SystemClock.now=10002;};
        int posted=host.main.pending.size();host.identityWorkers.runOne(0);
        check(host.windowIdentities.get(new WindowIdentityCache.Key(7,1,0,73,709,754))==null,"root A completing after a later internal-root resize must remain ineligible");
        check(host.main.pending.size()>posted,"rejected obsolete root completion schedules prompt live rediscovery while the bounded refresh is pending");
        check(host.windowIdentities.refreshDeadline(new WindowIdentityCache.Key(7,1,0,73,709,754))==deadline,"newer same-package state events do not renew the pending binding deadline");
        WindowScan pending=publishScan(host);
        check(!pending.byId.containsKey(7)&&!host.liveSlotAllowed(pane)&&host.identityWorkers.pending.size()==1,"only one newest root lookup is reserved after the obsolete lookup exits");
        host.identityWorkers.drain();WindowScan verified=publishScan(host);
        check(rootA.rootReads==2&&rootB.rootReads==1&&verified.byId.get(7).bottom==650&&pane.geometry.windowBounds().bottom==650,"fresh root B replaces stale root A despite unchanged outer bounds");
    }
    private static void pendingRefreshRejectsContraryEvidence(){
        WindowCaptureHostTest foreign=runningWorld();AccessibilityEvent event=samePackageState(7);event.pkg="foreign.app";
        foreign.onAccessibilityEvent(event);publishScan(foreign);
        check(!foreign.panes[0].windowVisible(),"a foreign event package must immediately revoke continuity");
        WindowCaptureHostTest blank=runningWorld();blank.onAccessibilityEvent(new AccessibilityEvent(32,7,0));publishScan(blank);
        check(!blank.panes[0].windowVisible(),"a blank event package cannot lease a known identity");
        WindowCaptureHostTest failed=runningWorld();AccessibilityWindowInfo old=failed.windows.get(0);
        failed.windows.set(0,new AccessibilityWindowInfo(7,1,1,null,old.bounds,old.rootBounds));failed.onAccessibilityEvent(samePackageState(7));WindowScan pending=failed.scanWindows();
        failed.identityWorkers.drain();failed.applyWindows(pending);
        check(!failed.panes[0].windowVisible(),"failed root revokes even a pending snapshot queued before the failure");
        WindowCaptureHostTest changed=runningWorld();old=changed.windows.get(0);long before=changed.panes[0].generation;
        changed.windows.set(0,new AccessibilityWindowInfo(7,1,1,old.pkg,old.bounds,new Rect(0,73,709,650)));changed.onAccessibilityEvent(samePackageState(7));publishScan(changed);
        changed.identityWorkers.drain();publishScan(changed);
        check(changed.panes[0].geometry.windowBounds().bottom==650&&changed.panes[0].generation>before,"a changed root inside unchanged outer bounds revokes old gesture geometry");
        WindowCaptureHostTest missing=runningWorld();missing.onAccessibilityEvent(samePackageState(7));publishScan(missing);missing.windows.remove(0);publishScan(missing);
        check(!missing.panes[0].windowVisible(),"actual disappearance during refresh cannot retain the pane");
        WindowCaptureHostTest moved=runningWorld();moved.onAccessibilityEvent(samePackageState(7));publishScan(moved);old=moved.windows.get(0);
        moved.windows.set(0,new AccessibilityWindowInfo(7,1,1,old.pkg,new Rect(0,73,708,754),old.rootBounds));publishScan(moved);
        check(!moved.panes[0].windowVisible(),"an outer-key change during refresh immediately revokes continuity");
        WindowCaptureHostTest covered=runningWorld();covered.onAccessibilityEvent(samePackageState(7));publishScan(covered);
        covered.windows.add(new AccessibilityWindowInfo(91,4,9,null,new Rect(0,73,709,754),new Rect()));publishScan(covered);
        check(!covered.panes[0].windowVisible(),"fresh full foreign cover still revokes a refresh-pending pane");
    }
    public static void main(String[] args){
        if(args.length==0||args[0].equals("identity-refresh")){newerStateEventRequiresNewRootRead();sameWindowRefreshPreservesGestureGeneration();rootCompletingDuringScanCannotPulseMissing();pendingRefreshExpiresWithoutRenewal();pendingRefreshRejectsContraryEvidence();}
        if(args.length==0||args[0].equals("bar-failure"))failedBarObservation();
        if(args.length==0||args[0].equals("atomic-display"))atomicDisplayObservation();
        if(args.length==0||args[0].equals("camera-cutout"))recordedLandscapeCutoutSafety();
        if(args.length==0||args[0].equals("landscape-bars"))landscapeObservedBars();
        if(args.length==0||args[0].equals("actual-log"))actualLoggedInsetsAndPartialCover();
        if(args.length==0||args[0].equals("fast-snapshot"))fastSnapshotNeverReadsRoots();
        if(args.length==0||args[0].equals("manual-clone"))manualCloneDiscovery();
        if(args.length==0||args[0].equals("peer-regions"))peerRegionsAndLayerFlip();
        if(args.length==0||args[0].equals("event-revocation"))eventRevokesOnlyChangedClient();
        if(args.length==0||args[0].equals("own-overlay"))ownOverlayIdentity();
        if(args.length==0||args[0].equals("root-bounds"))applicationRootBounds();
        if(args.length==0||args[0].equals("start-intent"))startIntentWaitsForBoundWindow();
        if(args.length==0||args[0].equals("window-recovery"))runningWindowRecoveryClearsUnavailableStatus();
        System.out.println("WindowCaptureHostTest: "+checks+" checks passed");
    }
}

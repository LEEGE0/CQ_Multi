package com.cq.popo;

import android.graphics.*;
import java.util.*;

/** The runner inserts real host/pane bodies; only Android observations and reset sinks are doubled. */
public final class MultiMaskHostTest {
    private static int checks;
    private static void check(boolean ok,String why){checks++;if(!ok)throw new AssertionError(why);}
    private static void throwsRuntime(Runnable work,String why){boolean threw=false;try{work.run();}catch(RuntimeException expected){threw=true;}check(threw,why);}
    private static final class SystemClock {static long now=10000;static long uptimeMillis(){return now;}}
    private static final class Insets {
        final int left,top,right,bottom;
        Insets(int l,int t,int r,int b){left=l;top=t;right=r;bottom=b;}
    }
    private static final class WindowInsets {
        static final class Type {static int statusBars(){return 1;}static int navigationBars(){return 2;}static int displayCutout(){return 4;}}
        Insets visible,cutoutSafe=new Insets(0,0,0,0);DisplayCutout cutout;int requested;boolean fail,cutoutFailure;
        WindowInsets(Insets visible){this.visible=visible;}
        Insets getInsets(int types){
            if(fail)throw new IllegalStateException("insets unavailable");requested=types;
            if((types&Type.displayCutout())==0)return visible;
            return new Insets(Math.max(visible.left,cutoutSafe.left),Math.max(visible.top,cutoutSafe.top),Math.max(visible.right,cutoutSafe.right),Math.max(visible.bottom,cutoutSafe.bottom));
        }
        DisplayCutout getDisplayCutout(){if(cutoutFailure)throw new IllegalStateException("cutout unavailable");return cutout;}
    }
    private static final class DisplayCutout {
        final List<Rect> bounds;
        DisplayCutout(List<Rect> bounds){this.bounds=bounds;}
        List<Rect> getBoundingRects(){return bounds;}
    }
    private static final class WindowMetrics {
        final Rect bounds;final WindowInsets insets;
        WindowMetrics(Rect r,Insets i){bounds=r;insets=new WindowInsets(i);}
        Rect getBounds(){return bounds;}WindowInsets getWindowInsets(){return insets;}
    }
    private static final class WindowManager {
        WindowMetrics maximum;boolean fail;int maximumReads;
        WindowManager(WindowMetrics m){maximum=m;}
        WindowMetrics getMaximumWindowMetrics(){maximumReads++;if(fail)throw new IllegalStateException("metrics unavailable");return maximum;}
    }
    private static final class MultiDiagnostics {
        static final MultiDiagnostics INSTANCE=new MultiDiagnostics();
        void state(long time,String key,String value){}
    }
    private static final class Gate {boolean active=true;int current=10;boolean running(){return active;}int token(){return current;}}
    private static final class QuizCaptureSession {static final class Token {}}
    private static final class Probe {
        int resets,recognitionResets,unavailable;
        void reset(){resets++;}void resetRecognition(){recognitionResets++;}void onUnavailable(){unavailable++;}
        QuizCaptureSession.Token captureToken(int token,Rect bounds,Rect controls){return new QuizCaptureSession.Token();}
    }
    private static final class Broker {int cancellations;void cancel(PopoService pane){cancellations++;}}
    private static final class PopoService {
        final MultiMaskHostTest host;
        final Gate gate=new Gate();
        final Probe quizBridge=new Probe(),recognition=new Probe(),townGesture=new Probe(),duelBridge=new Probe(),controller=new Probe();
        PaneGeometry geometry;PaneOcclusion occlusion;long generation=1;boolean visible=true;
        int windowId=7,farmCancellations,targetStage=3;String packageName=GameWindowPolicy.CQ_PACKAGE;
        PopoService(MultiMaskHostTest host,PaneGeometry geometry){this.host=host;this.geometry=geometry;}
        void cancelFarm(boolean rollback){check(rollback,"mask change must roll pending action back");farmCancellations++;}
        // PRODUCTION_PANE_METHODS
    }

    private final WindowMetadataCache<WindowScan> windowCache=new WindowMetadataCache<>();
    private final Broker broker=new Broker();
    private WindowManager wm;
    private long publishedAt;
    private int traceFailures;
    private Broker broker(){return broker;}
    private void trace(String key,String detail){traceFailures++;}
    private boolean pathAvoidsOverlay(Path path){return true;}
    // PRODUCTION_HOST_METHODS
    private static Rect client(MultiMaskHostTest host){DisplayGeometry observed=host.readDisplayGeometry();return observed==null?null:observed.client;}
    private static List<Rect> cutouts(MultiMaskHostTest host){DisplayGeometry observed=host.readDisplayGeometry();return observed==null?null:observed.cutouts;}

    private static Region rectangle(int l,int t,int r,int b){return new Region(new Rect(l,t,r,b));}
    private static PaneOcclusion coverage(PaneGeometry geometry,Region... regions){return new PaneOcclusion(geometry.contentBounds(),Arrays.asList(regions));}
    private static Path tap(float x,float y){Path p=new Path();p.moveTo(x,y);return p;}
    private static Path line(float x,float y,float x2,float y2){Path p=tap(x,y);p.lineTo(x2,y2);return p;}
    private PopoService pane(){return new PopoService(this,new PaneGeometry(new Rect(100,200,420,500)));}
    private void publish(PopoService pane,PaneOcclusion mask){publish(pane.windowId,pane.packageName,pane.geometry.windowBounds(),mask);}
    private void publish(int id,String pkg,Rect bounds,PaneOcclusion mask){
        GameWindowPolicy.Candidate candidate=new GameWindowPolicy.Candidate(pkg,id,bounds.left,bounds.top,bounds.right,bounds.bottom,1);
        List<GameWindowPolicy.Candidate> games=Collections.singletonList(candidate);
        Map<Integer,PaneOcclusion> masks=new HashMap<>();if(mask!=null)masks.put(id,mask);
        publishedAt=SystemClock.now;
        check(windowCache.publish(new WindowScan(games,games,Collections.<Integer>emptySet(),masks),publishedAt,windowCache.epoch()),"publish test snapshot");
    }
    private static PopoService.FrameRequest request(PopoService pane){return new PopoService.FrameRequest(pane,pane.gate.token(),pane.generation,pane.geometry,new Rect());}

    private static void displayClient(){
        MultiMaskHostTest host=new MultiMaskHostTest();
        check(client(host)==null,"missing window manager retains null fallback");
        Rect original=new Rect(0,0,1080,2340);
        host.wm=new WindowManager(new WindowMetrics(original,new Insets(0,112,0,135)));
        Rect client=client(host);
        check(client.equals(new Rect(0,112,1080,2205)),"actual Samsung visible bars resolve global display client");
        check(host.wm.maximumReads==1,"use maximum display metrics for the global screenshot");
        check(host.wm.maximum.insets.requested==3,"viewport must request visible status/navigation bars without a physical cutout safe-area strip");
        check(original.equals(new Rect(0,0,1080,2340)),"metrics bounds remain unmodified");
        Rect lower=PaneGeometry.applicationBounds(new Rect(0,1170,1080,2340),new Rect(0,1170,1080,2340),client);
        check(lower.equals(new Rect(0,1170,1080,2205)),"actual task/root are clipped before fitting");
        check(new PaneGeometry(lower).contentBounds().equals(new Rect(0,1384,1080,1991)),"actual lower native crop is y1384..1991");
        host.wm.maximum=new WindowMetrics(new Rect(20,30,2020,1030),new Insets(80,0,50,0));
        check(client(host).equals(new Rect(100,30,1970,1030)),"rotated side insets preserve nonzero origin");
        host.wm.maximum.insets.visible=new Insets(0,0,0,0);
        check(client(host).equals(new Rect(20,30,2020,1030)),"hidden bars contribute no inset");
        host.wm.maximum.insets.fail=true;
        check(client(host)==null,"unavailable insets preserve null fallback");
        check(host.traceFailures==1,"metadata failure is diagnosed");
        host.wm.fail=true;check(client(host)==null,"unavailable metrics preserve null fallback");
    }

    private static void recordedLandscapeCameraCutout(){
        MultiMaskHostTest host=new MultiMaskHostTest();
        host.wm=new WindowManager(new WindowMetrics(new Rect(0,0,2340,1080),new Insets(0,84,135,0)));
        host.wm.maximum.insets.cutoutSafe=new Insets(104,0,0,0);
        Rect client=client(host);
        check(client.equals(new Rect(0,84,2205,1080)),"recorded camera safeInsetLeft104 cannot become a full-height game viewport inset");
        Rect leftTask=new Rect(0,0,1147,1080),rightTask=new Rect(1170,0,2340,1080);
        Rect left=PaneGeometry.applicationBounds(leftTask,new Rect(leftTask),client),right=PaneGeometry.applicationBounds(rightTask,new Rect(rightTask),client);
        check(left.equals(new Rect(0,84,1147,1080)),"recorded left root extends under the camera safe-area strip");
        check(new PaneGeometry(left).contentBounds().equals(new Rect(0,259,1147,904)),"corrected left game restores full scale and vertical content extent");
        check(new PaneGeometry(right).contentBounds().equals(new Rect(1170,291,2205,873)),"working recorded right crop must remain unchanged");
        check(PaneGeometry.applicationBounds(leftTask,new Rect(104,84,1147,1080),client).equals(new Rect(104,84,1147,1080)),"a genuinely inset application root remains authoritative");
    }
    private static void physicalCutoutSnapshots(){
        MultiMaskHostTest host=new MultiMaskHostTest();
        check(cutouts(host)==null,"missing physical display metadata cannot authorize a cutout-free scan");
        host.wm=new WindowManager(new WindowMetrics(new Rect(0,0,2340,1080),new Insets(0,84,135,0)));
        check(cutouts(host).isEmpty(),"a display without a cutout has an explicit empty snapshot");
        Rect camera=new Rect(0,480,104,600);
        host.wm.maximum.insets.cutout=new DisplayCutout(Arrays.asList(null,new Rect(),camera));
        List<Rect> snapshot=cutouts(host);
        check(snapshot.size()==1&&snapshot.get(0).equals(new Rect(0,480,104,600)),"physical mask uses exact nonempty camera bounds, not safe-inset envelope");
        camera.set(0,700,104,800);
        check(snapshot.get(0).equals(new Rect(0,480,104,600)),"captured cutout bounds cannot alias WindowInsets observations");
        throwsRuntime(()->snapshot.add(new Rect()),"physical observation list cannot be modified after capture");
        host.wm.maximum.insets.cutoutFailure=true;
        check(cutouts(host)==null,"failed physical-cutout query cannot silently authorize a clear mask");
        check(host.traceFailures==1,"physical-cutout metadata failure is diagnosed");
    }

    private static void exactNativePixels(){
        MultiMaskHostTest host=new MultiMaskHostTest();PopoService pane=host.pane();Rect crop=pane.geometry.contentBounds();
        Region ring=rectangle(crop.left+10,crop.top+20,crop.left+80,crop.top+90);
        ring.op(new Rect(crop.left+25,crop.top+35,crop.left+65,crop.top+75),Region.Op.DIFFERENCE);
        Region disjoint=rectangle(crop.right-3,crop.top-40,crop.right+40,crop.top+6);
        Region originalRing=new Region(ring),originalDisjoint=new Region(disjoint);
        pane.occlusion=coverage(pane.geometry,ring,disjoint);
        // Mutating an input or an exported mask must not mutate the capture's mask.
        ring.op(crop,Region.Op.UNION);Region exported=pane.occlusion.mask();exported.op(crop,Region.Op.UNION);
        Bitmap source=new Bitmap(crop.width(),crop.height());
        Bitmap result=host.maskForeignPixels(request(pane),source);
        check(result!=source&&source.copies==1,"nonempty mask returns a separately owned native bitmap");
        check(result.mutable&&!source.mutable,"immutable native source is copied to a drawable bitmap");
        check(!result.recycled&&!source.recycled,"mask success leaves both owners live");
        boolean exact=true,sourceIntact=true;
        for(int y=0;y<crop.height();y++)for(int x=0;x<crop.width();x++){
            int sx=x+crop.left,sy=y+crop.top;
            boolean blocked=originalRing.contains(sx,sy)||originalDisjoint.contains(sx,sy);
            int expected=blocked?Color.BLACK:source.getPixel(x,y);
            exact&=result.getPixel(x,y)==expected;
            sourceIntact&=source.getPixel(x,y)==(0xff000000|((y*crop.width()+x)*37+0x124578)&0xffffff);
        }
        check(exact,"native offset, disjoint pieces, clipping and every hole pixel are exact");
        check(sourceIntact,"recognition mask never mutates the screenshot/crop source");
        check(result.getPixel(30,40)==source.getPixel(30,40),"interior region hole keeps original pixels");
        check(result.getPixel(crop.width()-1,0)==Color.BLACK,"screen-space right cover reaches native right edge");
        source.recycle();check(!result.recycled,"masked frame outlives the original crop");result.recycle();

        pane.occlusion=coverage(pane.geometry);source=new Bitmap(crop.width(),crop.height());
        check(host.maskForeignPixels(request(pane),source)==source,"clear mask returns existing owned bitmap");
        check(source.copies==0&&!source.recycled,"clear mask allocates and recycles nothing");source.recycle();

        // Reproduce the actual upper right-edge system cover in native pixels.
        pane.geometry=new PaneGeometry(new Rect(0,112,1080,1147));crop=pane.geometry.contentBounds();
        pane.occlusion=coverage(pane.geometry,rectangle(1033,516,1080,933));
        check(crop.equals(new Rect(0,326,1080,933)),"upper display-clipped native content matches the logged geometry");
        source=new Bitmap(crop.width(),crop.height());result=host.maskForeignPixels(request(pane),source);
        check(result.getPixel(1032,190)==source.getPixel(1032,190),"actual cover leaves x1032 untouched");
        check(result.getPixel(1033,189)==source.getPixel(1033,189),"actual cover leaves y515 untouched");
        check(result.getPixel(1033,190)==Color.BLACK&&result.getPixel(1079,606)==Color.BLACK,"actual 47px cover is black from y516 to crop edge");
        source.recycle();result.recycle();
    }

    private static void maskOwnershipFailures(){
        MultiMaskHostTest host=new MultiMaskHostTest();PopoService pane=host.pane();Rect crop=pane.geometry.contentBounds();
        pane.occlusion=coverage(pane.geometry,rectangle(crop.left+2,crop.top+2,crop.left+6,crop.top+6));
        for(int mode=0;mode<4;mode++){
            Bitmap source=new Bitmap(crop.width(),crop.height());int count=Bitmap.allocations.size();
            if(mode==0)Canvas.failNextDraw=true;if(mode==1)RegionIterator.failNext=true;if(mode==2)Bitmap.nullNextCopy=true;if(mode==3)Bitmap.failNextCopy=true;
            throwsRuntime(()->host.maskForeignPixels(request(pane),source),"failed copy/draw/iteration must reject frame "+mode);
            check(!source.recycled&&source.recycles==0,"failure leaves source disposal with its caller "+mode);
            if(mode<2){check(Bitmap.allocations.size()==count+1,"drawing failure allocated one result");Bitmap failed=Bitmap.allocations.get(count);check(failed.recycled&&failed.recycles==1,"drawing failure recycles new result exactly once");}
            else check(Bitmap.allocations.size()==count,"failed copy creates no unreachable frame");
            source.recycle();
        }
        pane.occlusion=null;Bitmap source=new Bitmap(crop.width(),crop.height());
        throwsRuntime(()->host.maskForeignPixels(request(pane),source),"missing capture mask fails closed");
        check(!source.recycled&&source.copies==0,"missing mask does not acquire a new bitmap");source.recycle();
    }

    private static void freshIdentityAndMask(){
        MultiMaskHostTest host=new MultiMaskHostTest();PopoService pane=host.pane();Rect crop=pane.geometry.contentBounds();
        PaneOcclusion clear=coverage(pane.geometry),blocked=coverage(pane.geometry,rectangle(crop.left+10,crop.top+10,crop.left+20,crop.top+20));
        pane.occlusion=clear;PopoService.FrameRequest request=request(pane);
        check(!request.current()&&!host.pathAvoidsOcclusion(pane,tap(crop.left+50,crop.top+50)),"missing metadata blocks frames and paths");
        host.publish(pane,clear);check(request.current(),"fresh matching pane and mask admits capture");
        check(host.frameMaskCurrent(pane,coverage(pane.geometry)),"equivalent independently copied mask is current");
        host.publish(pane,blocked);check(!request.current(),"changed foreign pixels reject an old captured frame");
        check(!host.frameMaskCurrent(pane,null),"null captured mask rejected");
        host.publish(pane,clear);check(request.current(),"exact live mask equality works before generation revocation");
        SystemClock.now+=1200;check(request.current(),"metadata freshness includes 1200ms boundary");
        SystemClock.now++;check(!request.current()&&!host.pathAvoidsOcclusion(pane,tap(crop.left+50,crop.top+50)),"metadata older than 1200ms blocks frame and path");
        SystemClock.now=host.publishedAt-1;check(!request.current(),"future-dated metadata cannot authorize");
        SystemClock.now=10000;host.publish(pane,clear);host.windowCache.invalidate();check(!request.current(),"window event invalidation revokes matching mask immediately");
        host.publish(pane.windowId+1,pane.packageName,pane.geometry.windowBounds(),clear);check(!request.current(),"changed window ID cannot reuse capture");
        host.publish(pane.windowId,"different.package",pane.geometry.windowBounds(),clear);check(!request.current(),"changed package cannot reuse capture");
        Rect shifted=pane.geometry.windowBounds();shifted.offset(0,1);host.publish(pane.windowId,pane.packageName,shifted,clear);check(!request.current(),"changed window geometry cannot reuse capture");
        host.publish(pane,null);check(!request.current(),"missing selected mask cannot authorize");
        PaneOcclusion full=coverage(pane.geometry,new Region(crop));host.publish(pane,full);check(!host.frameMaskCurrent(pane,full),"fully covered pane cannot authorize a current frame");
        host.publish(pane,clear);pane.gate.current++;check(!request.current(),"changed run token invalidates request");pane.gate.current--;
        pane.visible=false;check(!request.current(),"hidden pane invalidates request");pane.visible=true;
        pane.gate.active=false;check(!request.current(),"stopped pane invalidates request");pane.gate.active=true;
    }

    private static void livePathSafety(){
        MultiMaskHostTest host=new MultiMaskHostTest();PopoService pane=host.pane();Rect crop=pane.geometry.contentBounds();
        Region ring=rectangle(crop.left+20,crop.top+20,crop.left+90,crop.top+90);
        ring.op(new Rect(crop.left+35,crop.top+35,crop.left+75,crop.top+75),Region.Op.DIFFERENCE);
        PaneOcclusion mask=coverage(pane.geometry,ring);pane.occlusion=mask;host.publish(pane,mask);
        check(host.pathAvoidsOcclusion(pane,tap(crop.left+50,crop.top+50)),"exact hole admits a separated safe tap");
        check(!host.pathAvoidsOcclusion(pane,tap(crop.left+22,crop.top+22)),"blocked pixel tap rejected");
        check(!host.pathAvoidsOcclusion(pane,line(crop.left+5,crop.top+50,crop.left+110,crop.top+50)),"line crossing narrow foreign pixels rejected between endpoints");
        check(!host.pathAvoidsOcclusion(pane,tap(crop.left+19.5f,crop.top+25)),"one-pixel gesture envelope protects cover boundary");
        check(!host.pathAvoidsOcclusion(pane,new Path()),"empty screen path rejected");
        check(!host.pathAvoidsOcclusion(pane,tap(Float.NaN,Float.NaN)),"nonfinite path rejected despite Skia bounds reset");
        check(!host.pathAvoidsOcclusion(pane,tap(crop.right,crop.top+5)),"path outside native content rejected");
        Path canonical=tap(pane.geometry.canonicalX(crop.left+50),pane.geometry.canonicalY(crop.top+50));
        check(pane.isSafePath(canonical),"pane safety converts canonical coordinates before live mask test");
        PaneOcclusion moved=coverage(pane.geometry,rectangle(crop.left+45,crop.top+45,crop.left+55,crop.top+55));host.publish(pane,moved);
        check(!pane.isSafePath(canonical),"every pane safety call reads the current published mask");
        host.windowCache.invalidate();check(!pane.isSafePath(canonical),"canonical action fails after metadata event revocation");
    }

    private static void abaCancellation(){
        MultiMaskHostTest host=new MultiMaskHostTest();PopoService pane=host.pane();Rect crop=pane.geometry.contentBounds();
        PaneOcclusion a=coverage(pane.geometry),b=coverage(pane.geometry,rectangle(crop.left+10,crop.top+10,crop.left+30,crop.top+30));
        long original=pane.generation;pane.updateOcclusion(a);host.publish(pane,a);
        check(pane.generation==original&&host.broker.cancellations==0,"initial mask acquisition has no old evidence to revoke");
        PopoService.FrameRequest old=request(pane);check(old.current(),"old A request starts current");
        pane.updateOcclusion(coverage(pane.geometry));
        check(pane.generation==original&&host.broker.cancellations==0,"equal exact masks do not repeatedly cancel work");
        pane.updateOcclusion(b);host.publish(pane,b);
        check(!old.current(),"A to B rejects old captured mask");
        pane.updateOcclusion(a);host.publish(pane,a);
        check(pane.generation==original+2&&!old.current(),"A to B to A cannot revalidate old A evidence");
        check(host.broker.cancellations==2&&pane.farmCancellations==2,"every mask change cancels broker and pending farm work");
        check(pane.quizBridge.resets==2&&pane.recognition.recognitionResets==2&&pane.townGesture.resets==2,"all recognition and town decisions reset per change");
        check(pane.duelBridge.unavailable==2&&pane.controller.unavailable==2,"duel and farm controllers lose old evidence per change");
        check(request(pane).current(),"fresh A request works after cancellation");
        pane.updateOcclusion(null);check(pane.generation==original+3&&host.broker.cancellations==3,"loss of occlusion geometry revokes prior actions");
        pane.updateOcclusion(null);check(pane.generation==original+3,"repeated missing mask does not churn generation");
        pane.updateOcclusion(a);check(pane.generation==original+3,"recovering missing mask needs no second revocation");
    }

    public static void main(String[] args){
        recordedLandscapeCameraCutout();physicalCutoutSnapshots();displayClient();exactNativePixels();maskOwnershipFailures();freshIdentityAndMask();livePathSafety();abaCancellation();
        for(Bitmap bitmap:Bitmap.allocations)check(bitmap.recycled&&bitmap.recycles==1,"test-owned bitmap released exactly once");
        System.out.println("MultiMaskHostTest: "+checks+" checks passed (production bodies; Android boundaries doubled)");
    }
}

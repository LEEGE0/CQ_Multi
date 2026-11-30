package com.cq.popo;

import com.cq.popo.core.Action;
import com.cq.popo.core.Controller;
import com.cq.popo.core.Observation;
import com.cq.popo.core.RgbImage;

/**
 * Per-pane merchant scan supervision around the unchanged original Controller.
 *
 * The original core decides "list did not move" only when its narrow rail band
 * is almost pixel-identical across a swipe. Animated card effects (glow, rays,
 * sparkles) break that test, so at either end of the list the core never sees
 * a stable rail: the initial left reset or the final right scan repeats
 * forever and the pane stays inside the merchant. This guard:
 *
 *  1. Compares a wider card sample by horizontal translation, which tolerates
 *     in-place animation. When the cards did not translate, it hands the core
 *     the previous rail pixels so the core's own end-of-list logic proceeds.
 *  2. Replaces the core's short (0.145h) retry swipe with a full-length swipe
 *     on a second lane, so one missed drag is not mistaken for the list end.
 *  3. Bounds every merchant visit (reset swipes, scan swipes, cancelled
 *     swipes, total time). Past a bound, rail swipes become virtual and the
 *     core is told the rail is stable, so it closes through its normal path
 *     and enters its usual timer wait.
 *  4. Closes the merchant with its X when the pane stays on unrecognized
 *     frames inside a merchant visit for too long.
 *
 * Only main-Handler code calls this class, except {@link #capture}, which is
 * pure and runs on the capture worker.
 */
final class ShopScanGuard {
    static final int MAX_RESET_SWIPES=6,MAX_SCAN_SWIPES=20,MAX_CANCELLED_SWIPES=4,MAX_UNKNOWN_CLOSES=3;
    static final long MAX_VISIT_MS=150_000,UNKNOWN_CLOSE_MS=20_000;
    /** Canonical 1170x540 X of the merchant when no SHOP frame supplied one. */
    static final float FALLBACK_CLOSE_X=1017,FALLBACK_CLOSE_Y=72;
    static final String FORCED="상점 탐색 시간·횟수 한도 · 상인창 닫기 진행";
    static final String UNKNOWN_CLOSE="상점 화면 인식 지연 · 상인창 닫기";

    /** Downsampled grayscale card area; row bands are compared by column means. */
    static final class Sample {
        static final int COLS=128,ROWS=32,BANDS=4,MAX_SHIFT=48;
        final float[][] bands;
        final int width,height;
        Sample(float[][] bands,int width,int height){this.bands=bands;this.width=width;this.height=height;}
        boolean compatible(Sample other){return other!=null&&other.width==width&&other.height==height;}
        /** Mean column difference when this frame is displaced by shift columns. */
        double error(Sample next,int shift){
            double total=0;int count=0;
            for(int b=0;b<BANDS;b++)for(int x=0;x<COLS;x++){
                int from=x+shift;if(from<0||from>=COLS)continue;
                total+=Math.abs(bands[b][from]-next.bands[b][x]);count++;
            }
            return count==0?255:total/count;
        }
        /** True when the cards stayed in place, allowing in-place animation. */
        boolean stationary(Sample next){
            if(!compatible(next))return false;
            double zero=error(next,0);
            if(zero<=2.0)return true;
            double best=Double.MAX_VALUE;
            for(int s=2;s<=MAX_SHIFT;s++)best=Math.min(best,Math.min(error(next,s),error(next,-s)));
            // A real swipe matches better at some displacement. A frame that only
            // flickers in place still matches best at zero, by a clear margin.
            // Ambiguous frames count as movement (the original behaviour); the
            // visit bounds below still end the scan.
            return best>=zero*1.25;
        }
    }

    /** Pure: samples the card area of a SHOP frame in its unshifted farm image. */
    static Sample capture(RgbImage image,float offsetX){
        if(image==null||image.width<=0||image.height<=0)return null;
        float[][] bands=new float[Sample.BANDS][Sample.COLS];
        int perBand=Sample.ROWS/Sample.BANDS;
        for(int x=0;x<Sample.COLS;x++){
            // Same horizontal span as the original rail (0.54w..0.98w in the
            // shifted merchant canvas); vertical span covers the whole card.
            int px=Math.round(image.width*(.54f+.44f*x/(Sample.COLS-1))-offsetX);
            px=Math.max(0,Math.min(image.width-1,px));
            for(int y=0;y<Sample.ROWS;y++){
                int py=Math.round(image.height*(.215f+.405f*y/(Sample.ROWS-1)));
                py=Math.max(0,Math.min(image.height-1,py));
                int rgb=image.pixels[py*image.width+px];
                bands[y/perBand][x]+=(((rgb>>16)&255)*77+((rgb>>8)&255)*150+(rgb&255)*29)>>8;
            }
            for(int b=0;b<Sample.BANDS;b++)bands[b][x]/=perBand;
        }
        return new Sample(bands,image.width,image.height);
    }

    private boolean visit,forced,forcedReset;
    private long visitStart,lastShopAt;
    private int resetSwipes,scanSwipes,cancelledSwipes,unknownCloses;
    private boolean scanning;
    private Sample anchor,current;
    private int[] anchorPixels;
    private long anchorSignature;
    private float closeX=-1,closeY=-1;
    private Action lastSwipe;
    private String lastNote="";
    /** Set when the merchant was closed with its X behind the core's back.
     *  Survives the visit: if the core reopens the merchant, the next visit
     *  starts bounded so the core itself closes it and enters its timer wait. */
    private boolean closedBehindCore;

    /** Run start/stop. */
    void reset(){closedBehindCore=false;endVisit();}
    private void endVisit(){
        visit=false;forced=false;forcedReset=false;current=null;visitStart=0;lastShopAt=0;resetSwipes=scanSwipes=cancelledSwipes=unknownCloses=0;scanning=false;
        anchor=null;anchorPixels=null;anchorSignature=0;closeX=closeY=-1;lastSwipe=null;
    }
    boolean forced(){return forced;}
    boolean visiting(){return visit;}
    /** Diagnostic text for the most recent decision, or empty. */
    String note(){String n=lastNote;lastNote="";return n;}

    private static boolean merchantScreen(Observation.Screen screen){
        return screen==Observation.Screen.SHOP||screen==Observation.Screen.BUY||screen==Observation.Screen.UNKNOWN||screen==Observation.Screen.RECOVERY;
    }

    /** Called with every observation the original Controller is about to read. */
    void beforeCore(Controller controller,Observation observation,Sample sample,boolean rawShop,float offsetX,long now){
        Observation.Screen screen=observation.screen;
        if(controller.waitingForTimer())closedBehindCore=false;
        if(!merchantScreen(screen)){if(visit)endVisit();return;}
        boolean shop=screen==Observation.Screen.SHOP;
        if(!visit&&(shop||rawShop)){
            endVisit();visit=true;visitStart=now;lastShopAt=now;
            if(closedBehindCore)force("reopened-after-close");
        }
        if(!visit)return;
        // Only recognized merchant progress (catalog or purchase dialog) renews
        // the unknown-frame timer; a raw-only SHOP is exactly the unreadable case.
        if(shop||screen==Observation.Screen.BUY)lastShopAt=now;
        current=shop?sample:null;
        if(controller.waitingForTimer()){forced=false;forcedReset=false;}
        if(!forced&&now-visitStart>=MAX_VISIT_MS)force("visit-time");
        if(!shop)return;
        Observation.Point close=observation.p("close");
        if(close!=null){closeX=(close.x-offsetX)*1170f/Math.max(1f,observation.width);closeY=close.y*540f/Math.max(1f,observation.height);}
        if(forced){
            // The core only compares rails after a swipe; feeding the same rail
            // lets it count two stable samples and close normally.
            if(anchorPixels!=null||observation.railPixels!=null){
                if(anchorPixels==null){anchorPixels=observation.railPixels;anchorSignature=observation.railSignature;}
                observation.railPixels=anchorPixels;observation.railSignature=anchorSignature;
            }else if(anchorSignature!=0||observation.railSignature!=0){
                if(anchorSignature==0)anchorSignature=observation.railSignature;
                observation.railSignature=anchorSignature;
            }
            return;
        }
        if(sample==null){anchor=null;anchorPixels=observation.railPixels;anchorSignature=observation.railSignature;return;}
        if(anchor!=null&&anchorPixels!=null&&anchor.stationary(sample)){
            observation.railPixels=anchorPixels;observation.railSignature=anchorSignature;
            lastNote="rail=stationary";
            return;
        }
        if(anchor!=null)lastNote="rail=moved";
        anchor=sample;anchorPixels=observation.railPixels;anchorSignature=observation.railSignature;
    }

    private void force(String reason){
        forced=true;forcedReset=false;lastNote="forced="+reason+" resetSwipes="+resetSwipes+" scanSwipes="+scanSwipes+" cancelled="+cancelledSwipes;
    }

    /**
     * Called with the original Controller's decision for that observation.
     * May return a replacement action. A rail swipe returned while forced is
     * virtual: the caller must not dispatch it (see {@link #virtual}).
     */
    Action afterCore(Observation observation,Action action,long now){
        if(!visit||action==null)return action;
        Observation.Screen screen=observation.screen;
        if(screen==Observation.Screen.SHOP&&action.kind==Action.Kind.SWIPE){
            boolean forward=action.x2<action.x;
            if(forward)scanning=true;
            if(forward)scanSwipes++;else if(!scanning)resetSwipes++;
            if(!forced&&!scanning&&resetSwipes>MAX_RESET_SWIPES){
                // Reset only needs the left end; accept the current position.
                forced=true;forcedReset=true;lastNote="forced=reset-swipes resetSwipes="+resetSwipes;
            }
            if(forced&&forcedReset&&forward){
                // The core finished its reset; judge the forward scan normally.
                forced=false;forcedReset=false;anchor=current;
            }
            if(!forced&&scanSwipes>MAX_SCAN_SWIPES)force("scan-swipes");
            if(!forced&&Math.abs(action.x2-action.x)<observation.height*.25f){
                // Core retry after one unchanged rail: use a full-length swipe on
                // another lane so a single missed drag is retried properly.
                float cx=(action.x+action.x2)/2,half=observation.height*.395f/2,y=observation.height*.33f;
                action=Action.swipe(forward?cx+half:cx-half,y,forward?cx-half:cx+half,y,action.message);
                lastNote=(lastNote.isEmpty()?"":lastNote+" ")+"retry=full-lane";
            }
            lastSwipe=action;
            return action;
        }
        if(screen==Observation.Screen.SHOP&&forced&&forcedReset&&action.kind==Action.Kind.TAP){
            // The core left its reset to buy a visible product; judge the
            // forward scan normally afterwards.
            forced=false;forcedReset=false;anchor=current;
        }
        if(screen==Observation.Screen.UNKNOWN&&action.kind==Action.Kind.NONE&&now-lastShopAt>=UNKNOWN_CLOSE_MS&&unknownCloses<MAX_UNKNOWN_CLOSES){
            unknownCloses++;lastShopAt=now;forced=true;forcedReset=false;closedBehindCore=true;
            float x=closeX>0?closeX:FALLBACK_CLOSE_X,y=closeY>0?closeY:FALLBACK_CLOSE_Y;
            lastNote="unknown-close attempt="+unknownCloses+" x="+x+" y="+y;
            // Canonical coordinates: the caller converts with width 1170/height 540 and offset 0.
            return Action.tap("close",new Observation.Point(x,y),UNKNOWN_CLOSE);
        }
        return action;
    }

    /** True when the swipe must not be dispatched and is treated as delivered. */
    boolean virtual(Observation observation,Action action){
        return visit&&forced&&observation.screen==Observation.Screen.SHOP&&action!=null&&action.kind==Action.Kind.SWIPE;
    }
    /** True when the tap uses canonical coordinates rather than farm coordinates. */
    boolean canonicalTap(Action action){
        return action!=null&&action.kind==Action.Kind.TAP&&UNKNOWN_CLOSE.equals(action.message);
    }

    void onFinished(Action action,boolean delivered){
        if(!visit||action==null||action!=lastSwipe)return;
        if(delivered){cancelledSwipes=0;return;}
        cancelledSwipes++;
        if(!forced&&cancelledSwipes>=MAX_CANCELLED_SWIPES)force("cancelled-swipes");
    }
}

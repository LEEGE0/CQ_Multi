package com.cq.popo;

import android.graphics.Bitmap;
import android.graphics.Rect;
import com.cq.duel.core.Vision;
import java.lang.ref.WeakReference;
import java.util.WeakHashMap;

/** Native-frame evidence detached from the recycled screenshot; request session is immutable. */
public final class DuelSnapshot {
    private static final WeakHashMap<PopoService,WeakReference<PopoDuelBridge>> OWNERS=new WeakHashMap<PopoService,WeakReference<PopoDuelBridge>>();
    public final int session,width,height;
    public final long capturedAt;
    public final Vision.Result observation;
    public final FrameSignature signature;
    private final Rect capturedOverlay;
    DuelSnapshot(int session,int width,int height,long capturedAt,Vision.Result observation){
        this(session,width,height,capturedAt,observation,null);
    }
    DuelSnapshot(int session,int width,int height,long capturedAt,Vision.Result observation,int[] normalizedPixels){
        this(session,width,height,capturedAt,observation,normalizedPixels,null);
    }
    DuelSnapshot(int session,int width,int height,long capturedAt,Vision.Result observation,int[] normalizedPixels,Rect controls){
        this.session=session;this.width=width;this.height=height;this.capturedAt=capturedAt;this.observation=observation;
        signature=normalizedPixels==null?null:new FrameSignature(normalizedPixels);
        capturedOverlay=controls==null?new Rect():new Rect(controls);
    }
    /** Canonical controls belonging to this screenshot, never a later live panel position. */
    public Rect overlayBounds(){return new Rect(capturedOverlay);}
    /** Small immutable samples of static TEAM chrome; hero animation is not a scene change. */
    static final class FrameSignature {
        private static final int COLS=60,ROWS=30;
        private final int[] colors=new int[COLS*ROWS];
        FrameSignature(int[] pixels){
            for(int row=0;row<ROWS;row++)for(int col=0;col<COLS;col++){
                int x=x(col),y=y(row),red=0,green=0,blue=0;
                for(int dy=-3;dy<=3;dy+=3)for(int dx=-3;dx<=3;dx+=3){
                    int c=pixels[(y+dy)*1170+x+dx];red+=c>>16&255;green+=c>>8&255;blue+=c&255;
                }
                colors[row*COLS+col]=(red/9<<16)|(green/9<<8)|(blue/9);
            }
        }
        private static int x(int col){return (int)((col+.5)*1170/COLS);}
        private static int y(int row){return (int)((row+.5)*540/ROWS);}
        private static boolean stable(int x,int y){
            return x>=105&&x<1065&&(y<70||y>=205&&y<255||y>=450||x<215||x>=970)&&
                !(x>=820&&x<960&&y>=450&&y<520);
        }
        private static boolean covered(int x,int y,Rect overlay,int width,int height){
            if(overlay==null||overlay.isEmpty())return false;
            float nativeX=x*width/1170f,nativeY=y*height/540f;
            float dx=6*width/1170f,dy=6*height/540f;
            return nativeX>=overlay.left-dx&&nativeX<=overlay.right+dx&&nativeY>=overlay.top-dy&&nativeY<=overlay.bottom+dy;
        }
        boolean changedFrom(FrameSignature before,Rect beforeOverlay,Rect nowOverlay,int width,int height){
            return changedFrom(before,beforeOverlay,nowOverlay,null,width,height);
        }
        boolean changedFrom(FrameSignature before,Rect beforeOverlay,Rect nowOverlay,Rect currentOverlay,int width,int height){
            if(before==null)return false;
            int eligible=0,changed=0,tiles=0;boolean[] touched=new boolean[12];
            for(int row=0;row<ROWS;row++)for(int col=0;col<COLS;col++){
                int x=x(col),y=y(row);
                if(!stable(x,y)||covered(x,y,beforeOverlay,width,height)||covered(x,y,nowOverlay,width,height)||covered(x,y,currentOverlay,width,height))continue;
                eligible++;
                int a=before.colors[row*COLS+col],b=colors[row*COLS+col];
                int delta=Math.abs((a>>16&255)-(b>>16&255))+Math.abs((a>>8&255)-(b>>8&255))+Math.abs((a&255)-(b&255));
                if(delta>80){changed++;int tile=(row/10)*4+col/15;if(!touched[tile]){touched[tile]=true;tiles++;}}
            }
            return eligible>=96&&changed>=eligible*.30&&tiles>=4;
        }
    }
    static synchronized void register(PopoService service,PopoDuelBridge bridge){OWNERS.put(service,new WeakReference<PopoDuelBridge>(bridge));}
    static synchronized void unregister(PopoService service){OWNERS.remove(service);}
    /** Called on the existing capture worker before the full bitmap is recycled. */
    public static DuelSnapshot capture(PopoService service,Bitmap full,int session,long capturedAt){
        return capture(service,full,full,session,capturedAt);
    }
    /** Canonical recognition frame plus the unscaled selected pane's content for ticket OCR. */
    public static DuelSnapshot capture(PopoService service,Bitmap full,Bitmap nativeContent,int session,long capturedAt){
        return capture(service,full,nativeContent,session,capturedAt,null);
    }
    public static DuelSnapshot capture(PopoService service,Bitmap full,Bitmap nativeContent,int session,long capturedAt,Rect controls){
        return capture(service,full,nativeContent,session,capturedAt,controls,false);
    }
    /** Optional passive recognition protects a known arena menu from farm recovery while duel is OFF. */
    public static DuelSnapshot capture(PopoService service,Bitmap full,Bitmap nativeContent,int session,long capturedAt,Rect controls,boolean protectIdle){
        PopoDuelBridge bridge;
        synchronized(DuelSnapshot.class){WeakReference<PopoDuelBridge> ref=OWNERS.get(service);bridge=ref==null?null:ref.get();}
        return bridge==null?null:bridge.capture(full,nativeContent,session,capturedAt,controls,protectIdle);
    }
}

package com.cq.popo;

import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Region;
import java.util.List;

/** Immutable exact foreign-cover pixels belonging to one selected pane's content. */
public final class PaneOcclusion {
    private final Rect content;
    private final Region blocked;
    private final boolean visible;

    /** Callers resolve unreadable OS regions to conservative outer bounds first. */
    public PaneOcclusion(Rect content,List<Region> blockedRegions){
        this.content=content==null?new Rect():new Rect(content);
        Region union=new Region();boolean remaining=false;
        try{
            if(this.content.isEmpty()||blockedRegions==null)throw new IllegalArgumentException("missing occlusion geometry");
            for(Region region:blockedRegions){
                if(region==null)throw new IllegalArgumentException("missing cover region");
                // Read and copy before operating; no published OS region is changed.
                if(region.isEmpty())continue;
                Region piece=new Region(region);piece.op(this.content,Region.Op.INTERSECT);
                union.op(piece,Region.Op.UNION);
            }
            Region uncovered=new Region(this.content);
            remaining=uncovered.op(union,Region.Op.DIFFERENCE);
        }catch(RuntimeException unavailable){
            // A failed read or union cannot silently authorize an uncovered pixel.
            union=new Region(this.content);remaining=false;
        }
        blocked=union;visible=remaining;
    }

    public boolean hasVisibleContent(){return visible;}

    /** Exact clipped screen pixels; callers never receive our mutable Region. */
    public Region mask(){
        try{return new Region(blocked);}
        catch(RuntimeException unavailable){return new Region(content);}
    }

    public boolean sameMask(PaneOcclusion other){
        if(other==null||!content.equals(other.content))return false;
        try{return blocked.equals(other.blocked);}
        catch(RuntimeException unavailable){return false;}
    }

    /**
     * Conservative path envelope, rather than sampled points: even a one-pixel
     * region crossed between samples blocks the whole gesture. Curved or bent
     * paths may be refused when only their enclosing rectangle crosses a cover.
     */
    public boolean allows(Path screenPath){
        if(!visible||screenPath==null)return false;
        try{
            Path path=new Path(screenPath);if(path.isEmpty())return false;
            RectF bounds=new RectF();path.computeBounds(bounds,true);
            if(!finite(bounds.left)||!finite(bounds.top)||!finite(bounds.right)||!finite(bounds.bottom)||
                    bounds.left>bounds.right||bounds.top>bounds.bottom||
                    bounds.left<content.left||bounds.top<content.top||
                    bounds.right>=content.right||bounds.bottom>=content.bottom)return false;
            // Skia resets nonfinite path bounds to (0,0,0,0). A translated copy
            // must translate every bound; this also preserves a real origin tap.
            Path shifted=new Path(path);shifted.offset(1,1);
            RectF moved=new RectF();shifted.computeBounds(moved,true);
            if(moved.left!=bounds.left+1||moved.top!=bounds.top+1||
                    moved.right!=bounds.right+1||moved.bottom!=bounds.bottom+1)return false;
            double left=Math.floor(bounds.left)-1,top=Math.floor(bounds.top)-1;
            double right=Math.ceil(bounds.right)+1,bottom=Math.ceil(bounds.bottom)+1;
            if(left<Integer.MIN_VALUE||top<Integer.MIN_VALUE||right>Integer.MAX_VALUE||bottom>Integer.MAX_VALUE)return false;
            Rect envelope=new Rect((int)left,(int)top,(int)right,(int)bottom);
            Region overlap=new Region(blocked);
            return !overlap.op(envelope,Region.Op.INTERSECT);
        }catch(RuntimeException malformed){return false;}
    }

    private static boolean finite(float value){return !Float.isNaN(value)&&!Float.isInfinite(value);}
}

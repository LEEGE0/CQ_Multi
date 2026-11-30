package com.cq.popo;

import android.graphics.Rect;
import android.graphics.Region;

/** Exact OS touchable-region cover checks without modifying a published snapshot. */
public final class WindowRegionPolicy {
    private WindowRegionPolicy(){}
    /**
     * A readable nonempty region is authoritative, including holes in its bounds.
     * Missing/empty/unreadable regions retain the conservative outer-window check.
     */
    public static boolean intersects(Region region,Rect fallback,Rect target){
        if(target==null||target.isEmpty())return false;
        try{
            if(region!=null&&!region.isEmpty()){
                Region overlap=new Region(region);
                return overlap.op(target,Region.Op.INTERSECT);
            }
        }catch(RuntimeException unavailable){
            // A failed OS-region read cannot make a possible cover disappear.
        }
        return fallback==null||fallback.isEmpty()||Rect.intersects(fallback,target);
    }
}

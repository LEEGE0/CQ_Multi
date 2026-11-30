package com.cq.popo;

import android.graphics.Rect;
import android.graphics.Region;
import java.util.Collections;

/** Detect false rectangular covers without weakening real or unknown covers. */
public final class WindowRegionPolicyTest {
    private static int assertions;
    private static boolean legacy;
    private static void check(boolean value,String reason){if(!value)throw new AssertionError(reason);assertions++;}
    private static boolean intersects(Region region,Rect fallback,Rect target){
        // Explicit old-behavior witness; the normal path calls the real helper.
        return legacy?Rect.intersects(fallback,target):WindowRegionPolicy.intersects(region,fallback,target);
    }
    private static Region pieces(){
        Region region=new Region(0,0,709,100);
        region.op(new Rect(0,1400,709,1536),Region.Op.UNION);return region;
    }
    public static void main(String[] args){
        legacy=args.length>0&&args[0].equals("--legacy-rect");
        Rect outer=new Rect(0,0,709,1536),target=new Rect(0,214,709,612),away=new Rect(800,0,1000,1536);
        Region separated=pieces(),before=new Region(separated);
        check(separated.getBounds().equals(outer),"two disjoint pieces reproduce a full enclosing window rectangle");
        check(!intersects(separated,outer,target),"a reported region hole must not falsely cover the other pane");
        check(separated.equals(before),"intersection must not mutate the observed OS region");
        check(target.equals(new Rect(0,214,709,612))&&outer.equals(new Rect(0,0,709,1536)),"intersection must not mutate caller rectangles");
        separated.op(new Rect(100,200,200,300),Region.Op.UNION);
        check(intersects(separated,outer,target),"any real region overlap must remain blocking");
        check(intersects(null,outer,target),"unknown region falls back to enclosing outer bounds");
        check(intersects(new Region(),outer,target),"empty region is unavailable and falls back conservatively");
        check(!intersects(null,away,target),"fallback outside target is not a cover");
        Region unreadable=pieces();unreadable.failOnRead=true;
        check(intersects(unreadable,outer,target),"unreadable region falls back conservatively");
        unreadable=pieces();unreadable.failOnCopy=true;
        check(intersects(unreadable,outer,target),"failed region copy falls back conservatively");
        unreadable=pieces();unreadable.failOnOp=true;
        check(intersects(unreadable,outer,target),"failed exact intersection falls back conservatively");
        check(!intersects(unreadable,away,target),"unreadable region still uses the actual outer fallback");
        check(!intersects(new Region(0,100,709,214),outer,target),"touching edges do not intersect");
        check(intersects(new Region(0,213,1,215),outer,target),"one pixel of real overlap must not be discarded");
        check(intersects(null,null,target)&&intersects(null,new Rect(),target),"unavailable region and fallback cannot authorize a nonempty target");
        check(!intersects(separated,outer,new Rect())&&!intersects(separated,outer,null),"an absent target has no content pixels to intersect");
        // Layer, identity and own-overlay policy remains the existing production policy.
        GameWindowPolicy.Candidate pane=new GameWindowPolicy.Candidate(GameWindowPolicy.CQ_PACKAGE,7,0,73,709,754,1);
        GameWindowPolicy.Cover overlapping=new GameWindowPolicy.Cover(11,2,0,200,709,300,false);
        check(!GameWindowPolicy.unobscured(pane,0,214,709,612,Collections.singletonList(overlapping)),"higher real cover still revokes input");
        check(GameWindowPolicy.unobscured(pane,0,214,709,612,Collections.singletonList(new GameWindowPolicy.Cover(11,0,0,200,709,300,false))),"lower-layer peer is not a foreground cover");
        check(GameWindowPolicy.unobscured(pane,0,214,709,612,Collections.singletonList(new GameWindowPolicy.Cover(11,2,0,200,709,300,true))),"own overlay retains the separate gesture-path guard");
        check(GameWindowPolicy.unobscured(pane,0,214,709,612,Collections.singletonList(new GameWindowPolicy.Cover(7,2,0,200,709,300,false))),"selected identity is never its own cover");
        System.out.println("PASS WindowRegionPolicyTest: "+assertions+" assertions; no focus or active state required");
    }
}

package com.cq.popo;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.Region;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;

public final class PaneOcclusionTest {
    private static int count;
    private static void check(boolean value,String reason){if(!value)throw new AssertionError(reason);count++;}
    private static Path tap(float x,float y){Path p=new Path();p.moveTo(x,y);return p;}
    private static Path line(float x,float y,float x2,float y2){Path p=tap(x,y);p.lineTo(x2,y2);return p;}
    private static PaneOcclusion of(Rect content,Region... pieces){return new PaneOcclusion(content,Arrays.asList(pieces));}
    public static void main(String[] args){
        Rect content=new Rect(0,270,1080,877);
        Region edge=new Region(1033,516,1080,933);
        PaneOcclusion partial=of(content,edge);
        check(partial.hasVisibleContent(),"real-device 47px right strip must leave upper pane analyzable");
        check(partial.allows(tap(500,600)),"uncovered center tap allowed");
        check(!partial.allows(tap(1050,600)),"foreign system edge tap refused");
        check(!partial.allows(line(500,600,1050,600)),"stroke crossing foreign edge refused");
        check(partial.mask().getBounds().equals(new Rect(1033,516,1080,877)),"foreign region clipped exactly to selected content");
        check(!partial.mask().contains(1032,600)&&partial.mask().contains(1033,600)&&!partial.mask().contains(1033,515),"exact mask keeps neighboring pixels visible");
        check(!partial.allows(tap(1032.5f,600)),"fractional tap within one-pixel inflated cover envelope refused");
        check(partial.allows(tap(1031,600)),"tap with sufficient clearance remains allowed");
        check(!of(content,new Region(content)).hasVisibleContent(),"fully covered content blocked");
        check(!of(content,new Region(content)).allows(tap(500,600)),"fully covered pane authorizes no paths");
        PaneOcclusion clear=of(content);
        check(clear.hasVisibleContent()&&clear.allows(tap(500,600)),"no cover permits analysis and safe paths");
        check(of(content,new Region(1200,0,1300,1000)).sameMask(clear),"foreign region outside selected pane contributes no mask");
        Region pieces=new Region(0,270,1080,400);pieces.op(new Rect(0,700,1080,877),Region.Op.UNION);
        PaneOcclusion hole=of(content,pieces);
        check(hole.hasVisibleContent()&&hole.allows(tap(500,550)),"exact disjoint region hole stays usable");
        check(!hole.allows(tap(500,350))&&!hole.allows(tap(500,750)),"both disjoint region pieces block input");
        check(!hole.allows(line(500,350,500,750)),"stroke through both pieces refused");
        PaneOcclusion thin=of(content,new Region(101,600,102,601));
        check(!thin.allows(line(100,600,104,600)),"one pixel region between 2px sample positions still blocks crossing");
        check(!thin.allows(tap(101,600)),"one-pixel covered tap refused");
        Region left=new Region(0,270,540,877),right=new Region(540,270,1080,877);
        check(!of(content,left,right).hasVisibleContent(),"two windows jointly covering full pane block analysis");
        Rect mutableContent=new Rect(content);Region mutableRegion=new Region(edge);ArrayList<Region> mutableList=new ArrayList<>();mutableList.add(mutableRegion);
        PaneOcclusion owned=new PaneOcclusion(mutableContent,mutableList);
        mutableContent.right=1;mutableRegion.op(new Rect(content),Region.Op.UNION);mutableList.clear();
        check(owned.hasVisibleContent()&&owned.sameMask(partial),"constructor owns defensive copies of content, list and regions");
        Region returned=owned.mask();returned.op(new Rect(content),Region.Op.UNION);
        check(owned.sameMask(partial)&&owned.allows(tap(500,600)),"mask accessor returns defensive copy");
        check(!partial.sameMask(hole)&&!partial.sameMask(null),"different exact masks differ");
        check(!clear.sameMask(of(new Rect(0,0,1080,877))),"same empty mask in different content does not match");
        check(of(content,new Region()).sameMask(clear),"root handles unavailable region fallback; explicit empty blocked piece has no pixels");
        check(!new PaneOcclusion(content,null).hasVisibleContent(),"unavailable blocked-region list fails closed");
        check(!of(content,(Region)null).hasVisibleContent(),"unreadable null blocked entry fails closed");
        Region broken=new Region(edge);broken.failOnCopy=true;check(!of(content,broken).hasVisibleContent(),"failed Region copy fails closed");
        broken=new Region(edge);broken.failOnRead=true;check(!of(content,broken).hasVisibleContent(),"failed Region read fails closed");
        broken=new Region(edge);broken.failOnOp=true;check(!of(content,broken).hasVisibleContent(),"failed Region union/intersection fails closed");
        check(!new PaneOcclusion(null,Collections.<Region>emptyList()).hasVisibleContent(),"missing content fails closed");
        check(!of(new Rect()).hasVisibleContent(),"empty content fails closed");
        check(!clear.allows(null)&&!clear.allows(new Path()),"null and genuinely empty path rejected");
        PaneOcclusion origin=of(new Rect(0,0,100,100));
        check(origin.allows(tap(0,0)),"legitimate zero-length origin tap remains valid");
        check(!origin.allows(tap(Float.NaN,0))&&!origin.allows(tap(0,Float.POSITIVE_INFINITY)),"nonfinite tap rejected even when Skia bounds reset to zero");
        check(!origin.allows(line(20,20,Float.NaN,20)),"nonfinite interior path data rejected");
        check(!origin.allows(tap(100,10))&&!origin.allows(tap(-.1f,10)),"paths outside content refused");
        check(!origin.allows(line(10,10,Float.MAX_VALUE,20)),"extreme coordinates rejected without integer overflow");
        Path multiple=tap(500,550);multiple.moveTo(500,350);check(!hole.allows(multiple),"any contour entering cover refused");
        System.out.println("PASS PaneOcclusionTest: "+count+" checks");
    }
}

package com.cq.popo;

import com.cq.popo.core.Observation;
import com.cq.popo.core.Recognizer;
import com.cq.popo.core.RgbImage;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;

/** Restores the legacy right anchor only while recognizing the merchant panel. */
public final class ShopViewportAdapter {
    private final Recognizer probe;
    private final ShopItemMatcher items;

    public ShopViewportAdapter(Map<String,RgbImage> templates){
        probe=new Recognizer(new HashMap<String,RgbImage>(templates));
        items=new ShopItemMatcher(templates);
    }

    /** Build scale variants on the asset-loading worker, before any screenshot is acquired. */
    public void warmup(int width,int height){items.warmup(width,height);ShopAvailabilityAdapter.warmup(width,height);}

    public static final class Result {
        public final Observation observation;
        /** Subtract from every source action x/x2 before scaling to canonical coordinates. */
        public final float offsetX;
        private Result(Observation observation,float offsetX){this.observation=observation;this.offsetX=offsetX;}
    }

    public Result inspect(RgbImage image,Observation raw){
        // BUY is centered on the unshifted canvas. Refine only its item type;
        // the original close/price anchors and Controller verification remain.
        if(raw!=null&&raw.screen==Observation.Screen.BUY)
            return new Result(items.refine(image,raw),0);
        if(raw==null||raw.screen!=Observation.Screen.SHOP&&raw.screen!=Observation.Screen.RECOVERY&&raw.screen!=Observation.Screen.UNKNOWN)
            return new Result(raw,0);
        // PaneGeometry fits a 960-wide game inside 1170 canonical pixels, leaving
        // 105 pixels at the right. The merchant is anchored to the game edge;
        // the original core expects it at the legacy canvas edge instead.
        int offset=Math.round(image.width*105f/1170f);
        int[] translated=new int[image.pixels.length];
        Arrays.fill(translated,0xff000000);
        for(int y=0;y<image.height;y++)
            System.arraycopy(image.pixels,y*image.width,translated,y*image.width+offset,image.width-offset);
        RgbImage shiftedImage=new RgbImage(image.width,image.height,translated);
        Observation shifted=probe.inspect(shiftedImage);
        if(shifted.screen==Observation.Screen.SHOP)return new Result(ShopAvailabilityAdapter.filter(shiftedImage,items.refine(shiftedImage,shifted)),offset);
        if(raw.screen==Observation.Screen.SHOP){
            // Do not alternate raw and translated product keys within one shop.
            Observation hold=new Observation(Observation.Screen.UNKNOWN);
            hold.width=raw.width;hold.height=raw.height;
            return new Result(hold,0);
        }
        return new Result(raw,0);
    }
}

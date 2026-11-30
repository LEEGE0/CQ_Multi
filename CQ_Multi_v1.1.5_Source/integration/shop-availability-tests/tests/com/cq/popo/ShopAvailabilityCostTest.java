package com.cq.popo;
import com.cq.popo.core.*;import java.nio.file.*;import java.util.*;
/** Offline host overhead only; no device freshness/deadline claim. */
public final class ShopAvailabilityCostTest{
 public static void main(String[] args)throws Exception{
  Path root=Paths.get(args[0]);RgbImage sold=ShopAvailabilityTest.translate(ShopAvailabilityTest.farm(ShopAvailabilityTest.read(root.resolve("integration/shop-availability-tests/fixtures/20261113-soldout-slot-2.png")),true),69);
  RgbImage erased=ShopAvailabilityTest.paint(sold,550,143,623,161,0xffa79a74);
  long preparing=System.nanoTime();ShopAvailabilityAdapter.warmup(768,355);System.out.printf("availability_mask_warmup_ms=%.3f (existing template worker)%n",(System.nanoTime()-preparing)/1e6);
  for(RgbImage im:new RgbImage[]{sold,erased}){
   double[] ms=new double[7];
   for(int i=0;i<ms.length;i++){Observation o=ShopAvailabilityTest.shop("ticket",588,138.5f);long start=System.nanoTime();ShopAvailabilityAdapter.filter(im,o);ms[i]=(System.nanoTime()-start)/1e6;}
   double cold=ms[0];Arrays.sort(ms);System.out.printf("availability_filter_only scenario=%s first_ms=%.3f median_ms=%.3f (offline host, not device proof)%n",im==sold?"actual-soldout":"erased-unknown",cold,ms[ms.length/2]);
  }
 }
}

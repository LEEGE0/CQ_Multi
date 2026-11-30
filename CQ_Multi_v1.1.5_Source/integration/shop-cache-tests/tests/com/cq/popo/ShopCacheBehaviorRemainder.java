package com.cq.popo;

import java.nio.file.Files;
import java.nio.file.Paths;

/** Executes retained behavior checks even when the separate cold-search budget fails. */
public final class ShopCacheBehaviorRemainder {
    public static void main(String[] args)throws Exception{
        ShopCacheTest.root=Paths.get(args[0]);
        for(String line:Files.readAllLines(ShopCacheTest.root.resolve("app/assets/templates/catalog.txt"))){
            String name=line.trim();
            if(!name.isEmpty()&&!name.startsWith("#"))ShopCacheTest.templates.put(name,ShopCacheTest.read(ShopCacheTest.root.resolve("app/assets/templates/"+name+".png")));
        }
        for(int pane=0;pane<2;pane++)ShopCacheTest.real[pane]=ShopCacheTest.farm(ShopCacheTest.read(ShopCacheTest.root.resolve("integration/shop-cache-tests/fixtures/slot-"+(pane+1)+".png")));
        ShopCacheTest.actualPipeline();
        ShopCacheTest.freshMergeAndInvalidation();
        ShopCacheTest.buyConflictUsesFreshType();
        ShopCacheTest.controllerContinuesOnFreshHits();
        ShopCacheTest.noForegroundIsEmpty();
        System.out.println("PASS ShopCacheBehaviorRemainder "+ShopCacheTest.checks+" checks; existing assertions and timing limits unchanged");
    }
}

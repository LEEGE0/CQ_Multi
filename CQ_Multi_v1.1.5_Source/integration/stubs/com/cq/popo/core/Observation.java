package com.cq.popo.core;
/** Compile-only original APK API; this and nested types are NEVER packaged. */
public final class Observation {
 public enum Screen {BUY,CHALLENGE,CLEAR,COMBAT,DELEGATE,PORTALS,RECOVERY,RESULT,SHOP,STAGE,TEAM,TOWN,UNKNOWN}
 public static final class Point {public final float x,y;public Point(float x,float y){this.x=x;this.y=y;}}
 public static final class Product {public final String type;public final float x,y;public Product(String type,float x,float y){this.type=type;this.x=x;this.y=y;}public String key(){return null;}}
 public final Screen screen;
 public float width,height;
 public String itemType;
 public final java.util.Map<String,Point> points=new java.util.HashMap<>();
 public final java.util.Set<String> flags=new java.util.HashSet<>();
 public final java.util.List<Product> products=new java.util.ArrayList<>();
 public int[] railPixels;public long railSignature;
 public com.cq.popo.QuizSnapshot quiz;
 public com.cq.popo.DuelSnapshot duel;
 public Observation(Screen screen){this.screen=screen;}
 public boolean has(String flag){return false;}
 public Point p(String name){return null;}
 public Observation at(String name,float x,float y){return this;}
 public Observation flag(String name){return this;}
 public Observation item(String type){return this;}
 public Observation signature(long value){return this;}
}

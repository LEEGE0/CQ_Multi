package com.cq.duel.core;
public final class Coordinates {
    public static final class Point {
        public final float x,y;
        public Point(float x,float y){this.x=x;this.y=y;}
    }
    /** The combat viewport is 16:9, centered inside the landscape display. */
    public static Point referencePoint(int width,int height,float referenceX,float referenceY){
        float gameWidth=Math.min(width,height*16f/9f);
        float gameHeight=gameWidth*9f/16f;
        float left=(width-gameWidth)/2f,top=(height-gameHeight)/2f;
        return new Point(left+(referenceX-210f)*gameWidth/1920f,top+referenceY*gameHeight/1080f);
    }
    public static Point menuPoint(int width,int height,float referenceX,float referenceY){
        return new Point(referenceX*width/1170f,referenceY*height/540f);
    }
    public static Point clampOverlay(int width,int height,int overlayWidth,int overlayHeight,int x,int y){
        return new Point(Math.max(0,Math.min(x,Math.max(0,width-overlayWidth))),Math.max(0,Math.min(y,Math.max(0,height-overlayHeight))));
    }
}

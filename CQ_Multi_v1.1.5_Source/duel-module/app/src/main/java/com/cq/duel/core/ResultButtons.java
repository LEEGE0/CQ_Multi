package com.cq.duel.core;

/** Classifies buttons only after the result-dialog context has been verified. */
public final class ResultButtons {
    public enum State { READY, EMPTY, WAIT }
    private ResultButtons(){}
    public static State classify(Pixels image){
        if(image==null||image.width!=1170||image.height!=540||image.argb==null||image.argb.length!=1170*540)return State.WAIT;
        double green=coverage(image,397,429,556,476,0);
        if(green<.55)return State.WAIT;
        double cyan=coverage(image,608,429,781,476,1);
        double grey=coverage(image,608,429,781,476,2);
        if(cyan>=.55&&grey<.30)return State.READY;
        if(grey>=.80&&cyan<.05)return State.EMPTY;
        return State.WAIT;
    }
    private static double coverage(Pixels image,int left,int top,int right,int bottom,int mode){
        int count=0,total=(right-left)*(bottom-top);
        for(int y=top;y<bottom;y++)for(int x=left;x<right;x++){
            int c=image.argb[y*image.width+x],r=c>>16&255,g=c>>8&255,b=c&255;
            boolean match;
            if(mode==0)match=g>130&&g>r*1.12&&g>b*1.2;
            else if(mode==1)match=g>120&&b>120&&g>r*1.25&&b>r*1.25;
            else{int max=Math.max(r,Math.max(g,b)),min=Math.min(r,Math.min(g,b)),mean=(r+g+b)/3;match=max-min<28&&mean>90&&mean<220;}
            if(match)count++;
        }
        return count/(double)total;
    }
}

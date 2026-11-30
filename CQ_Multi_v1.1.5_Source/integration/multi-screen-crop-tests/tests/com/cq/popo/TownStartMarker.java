package com.cq.popo;

import android.graphics.Bitmap;
import java.awt.image.BufferedImage;

/**
 * Independent translation of retained Matcher.find's 96 bright RGB samples.
 * Measures selected production Recognizer.inspect marker gates. It does not
 * replace/full-test Recognizer or execute its earlier-priority branches.
 */
final class TownStartMarker {
    static float score(Bitmap canonical,BufferedImage template){
        return score(canonical,template,.65f,.83f,.95f,.99f);
    }
    static float score(Bitmap canonical,BufferedImage template,float x1,float y1,float x2,float y2){
        int width=Math.round(1170f*354.5f/540f),height=355;
        Bitmap farm=Bitmap.createScaledBitmap(canonical,width,height,true);
        int[] frame=new int[width*height];farm.getPixels(frame,0,width,0,0,width,height);
        int tw=template.getWidth(),th=template.getHeight();
        int[] colors=template.getRGB(0,0,tw,th,null,0,tw),bright=new int[tw*th];
        int count=0;
        for(int i=0;i<colors.length;i++){
            int c=colors[i];
            if(Math.max(c>>16&255,Math.max(c>>8&255,c&255))>110)bright[count++]=i;
        }
        if(count<10){count=colors.length;for(int i=0;i<count;i++)bright[i]=i;}
        int samples=Math.min(96,count);int[] offsets=new int[samples],expected=new int[samples];
        for(int i=0;i<samples;i++){
            int at=bright[((i*37)%count+(count*i)/samples)%count];
            offsets[i]=(at/tw)*width+at%tw;expected[i]=colors[at];
        }
        float best=-1;
        int left=(int)(width*x1),right=(int)(width*x2)-tw;
        int top=(int)(height*y1),bottom=(int)(height*y2)-th;
        for(int y=top;y<=bottom;y++)for(int x=left;x<=right;x++){
            int delta=0;
            for(int i=0;i<samples;i++){
                int a=frame[y*width+x+offsets[i]],b=expected[i];
                delta+=Math.abs((a>>16&255)-(b>>16&255))+Math.abs((a>>8&255)-(b>>8&255))+Math.abs((a&255)-(b&255));
            }
            best=Math.max(best,1-delta/(samples*765f));
        }
        return best;
    }
}

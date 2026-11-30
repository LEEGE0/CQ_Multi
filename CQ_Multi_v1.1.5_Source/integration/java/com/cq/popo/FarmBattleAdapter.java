package com.cq.popo;

import com.cq.popo.core.Observation;
import com.cq.popo.core.RgbImage;
import java.util.Map;

/** Positive running-battle HUD evidence supplements only the legacy fallback.
 * No state, timers, actions or stopped-delegation flags are inferred here. */
public final class FarmBattleAdapter {
    private final RgbImage close;
    public FarmBattleAdapter(Map<String,RgbImage> templates){close=templates.get("close");}

    public Observation refine(RgbImage image,Observation raw){
        if(image==null||raw==null||raw.screen!=Observation.Screen.UNKNOWN&&raw.screen!=Observation.Screen.RECOVERY)return raw;
        if(!battleHud(image))return raw;
        // A real popup can leave battle chrome visible behind it. Its actual
        // foreground X outranks the HUD; an incidental background match cannot.
        if(raw.screen==Observation.Screen.RECOVERY&&genuineClose(image,raw.p("close")))return raw;
        Observation battle=new Observation(Observation.Screen.COMBAT);
        battle.width=image.width;battle.height=image.height;return battle;
    }

    private static boolean battleHud(RgbImage image){
        if(image.width<64||image.height<32)return false;
        if(ratio(image,1018,7,1057,47,0)<.30f||ratio(image,1029,16,1035,34,1)<.25f||ratio(image,1039,16,1045,34,1)<.30f)return false;
        if(ratio(image,113,450,174,531,2)<.30f||ratio(image,113,450,174,531,1)<.01f)return false;
        int rings=0;for(int i=0;i<8;i++)if(skillRing(image,289+97*i,450,374+97*i,536)>.20f)rings++;
        return rings>=6;
    }
    private static int left(int x,RgbImage image){return x*image.width/1170;}
    private static int top(int y,RgbImage image){return y*image.height/540;}
    private static int right(int x,RgbImage image){return (x*image.width+1169)/1170;}
    private static int bottom(int y,RgbImage image){return (y*image.height+539)/540;}
    private static float ratio(RgbImage image,int l,int t,int r,int b,int kind){
        int found=0,total=0;
        for(int y=top(t,image);y<bottom(b,image);y++)for(int x=left(l,image);x<right(r,image);x++){if(color(image.pixels[y*image.width+x],kind))found++;total++;}
        return total==0?0:found/(float)total;
    }
    private static boolean color(int rgb,int kind){
        int r=rgb>>16&255,g=rgb>>8&255,b=rgb&255;
        if(kind==0)return r>180&&g>55&&g<170&&b<110;
        if(kind==1)return Math.min(r,Math.min(g,b))>195&&Math.max(r,Math.max(g,b))-Math.min(r,Math.min(g,b))<65;
        if(kind==2)return g>110&&g-r>20&&g-b>8;
        return r>150&&g>75&&r-b>50&&g-b>25;
    }
    private static float skillRing(RgbImage image,int l,int t,int r,int b){
        int found=0,total=0;
        for(int y=top(t,image);y<bottom(b,image);y++)for(int x=left(l,image);x<right(r,image);x++){
            float cx=(x+.5f)*1170/image.width,cy=(y+.5f)*540/image.height;
            if(cx>=l+5&&cx<r-5&&cy>=t+5&&cy<b-5)continue;
            if(color(image.pixels[y*image.width+x],3))found++;total++;
        }
        return total==0?0:found/(float)total;
    }
    private static boolean ink(int rgb){int r=rgb>>16&255,g=rgb>>8&255,b=rgb&255;return r>110&&g>75&&r-g>10&&g-b>20;}
    private static int luma(int rgb){return ((rgb>>16&255)*77+(rgb>>8&255)*150+(rgb&255)*29)>>8;}
    private static int difference(int a,int b){return Math.abs((a>>16&255)-(b>>16&255))+Math.abs((a>>8&255)-(b>>8&255))+Math.abs((a&255)-(b&255));}
    private boolean genuineClose(RgbImage image,Observation.Point point){
        if(close==null||point==null)return false;
        for(float scale:new float[]{1,.9f,1.1f}){
            int width=Math.round(close.width*scale),height=Math.round(close.height*scale),l=Math.round(point.x-width/2f),t=Math.round(point.y-height/2f);
            if(l<0||t<0||l+width>image.width||t+height>image.height)continue;
            int foreground=0,gold=0,background=0,error=0,bright=0,dark=0;
            for(int y=0;y<close.height;y++)for(int x=0;x<close.width;x++){
                int expected=close.pixels[y*close.width+x],sx=l+Math.min(width-1,(int)((x+.5f)*width/close.width)),sy=t+Math.min(height-1,(int)((y+.5f)*height/close.height));
                int actual=image.pixels[sy*image.width+sx];
                if(ink(expected)){foreground++;if(ink(actual))gold++;error+=difference(expected,actual);bright+=luma(actual);}
                else{background++;dark+=luma(actual);}
            }
            if(foreground>0&&background>0&&gold>=foreground*.60f&&error<=foreground*3*35&&bright/(float)foreground-dark/(float)background>=25)return true;
        }
        return false;
    }
}

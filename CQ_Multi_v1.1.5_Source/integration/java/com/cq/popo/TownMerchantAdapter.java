package com.cq.popo;

import com.cq.popo.core.Observation;
import com.cq.popo.core.Recognizer;
import com.cq.popo.core.RgbImage;
import java.util.HashMap;
import java.util.Map;

/** Town-only support for regional merchant appearances; original core stays unchanged. */
public final class TownMerchantAdapter {
    private final Recognizer townProbe;
    private static final float[][] DIGIT_SLOTS={{.17f,.27f},{.28f,.43f},{.50f,.64f},{.67f,.82f}};

    public TownMerchantAdapter(Map<String,RgbImage> templates){
        townProbe=new Recognizer(new HashMap<String,RgbImage>(templates));
    }

    /** Colon pills seen on the previous frame, used to see the countdown digits change. */
    private Pill[] lastPills=new Pill[0];
    /** Unchanged frames after which a once-changing pill is treated as stopped. */
    static final int STALE_FRAMES=24;

    static final class Pill{
        final int left,top,w,h;final boolean[] ink;
        boolean changed;int unchanged;
        Pill(int left,int top,int w,int h,boolean[] ink){this.left=left;this.top=top;this.w=w;this.h=h;this.ink=ink;}
        boolean same(Pill o){return Math.abs(left-o.left)<=2&&Math.abs(top-o.top)<=2&&Math.abs(w-o.w)<=2&&Math.abs(h-o.h)<=2;}
        Observation.Point center(){return new Observation.Point(left+(w-1)/2f,top+(h-1)/2f);}
    }

    public synchronized Observation refine(RgbImage image,Observation raw){
        if(image==null||raw==null||raw.screen!=Observation.Screen.TOWN&&raw.screen!=Observation.Screen.UNKNOWN)return raw;
        Observation town=raw;
        if(raw.screen==Observation.Screen.UNKNOWN){
            town=recoverTown(image);
            if(town==null)return raw;
        }
        Observation.Point timer=countdown(image);
        if(timer==null)return town;
        Observation result=copy(town);
        result.flag("timer").flag("merchantTimer").at("popo",timer.x,timer.y+65f*image.height/355f);
        return result;
    }

    /** Restore only the known 105px side margins, then let the original town anchor decide. */
    private Observation recoverTown(RgbImage image){
        int margin=Math.round(image.width*105f/1170f),content=image.width-2*margin;
        if(margin<1||content<1||!blackMargins(image,margin))return null;
        int[] pixels=new int[image.pixels.length];
        for(int x=0;x<image.width;x++){
            float source=margin+(x+.5f)*content/image.width-.5f;
            int left=Math.max(margin,Math.min(image.width-margin-1,(int)Math.floor(source)));
            int right=Math.min(image.width-margin-1,left+1);
            float fraction=Math.max(0,Math.min(1,source-left));
            for(int y=0;y<image.height;y++)pixels[y*image.width+x]=blend(image.pixels[y*image.width+left],image.pixels[y*image.width+right],fraction);
        }
        // Tracking from an earlier candidate must never supply timer/popo evidence here.
        townProbe.resetTracking();
        Observation probe=townProbe.inspect(new RgbImage(image.width,image.height,pixels));
        if(probe.screen!=Observation.Screen.TOWN||probe.p("townStart")==null)return null;
        Observation result=new Observation(Observation.Screen.TOWN);
        result.width=image.width;result.height=image.height;
        Observation.Point start=probe.p("townStart");
        result.at("townStart",margin+start.x*content/image.width,start.y);
        if(probe.has("leftEnd"))result.flag("leftEnd");
        if(probe.has("rightEnd"))result.flag("rightEnd");
        return result;
    }

    private static boolean blackMargins(RgbImage image,int margin){
        int dark=0,total=0;
        for(int y=0;y<image.height;y+=4)for(int x:new int[]{margin/2,image.width-1-margin/2}){
            int c=image.pixels[y*image.width+x];total++;
            if(((c>>16)&255)<18&&((c>>8)&255)<18&&(c&255)<18)dark++;
        }
        return dark*10>=total*9;
    }
    private static int blend(int a,int b,float f){
        int r=Math.round(((a>>16)&255)*(1-f)+((b>>16)&255)*f);
        int g=Math.round(((a>>8)&255)*(1-f)+((b>>8)&255)*f);
        int bl=Math.round((a&255)*(1-f)+(b&255)*f);
        return 0xff000000|r<<16|g<<8|bl;
    }

    /**
     * Red pill plus time-text layout, never the first arbitrary red banner.
     * The digits are not read: a pill passes on its MM:SS / M:SS layout, or, when
     * that layout check is too strict for the current digits or scale, on a colon
     * with text on both sides whose text changes between frames like a running clock.
     */
    private Observation.Point countdown(RgbImage image){
        int width=image.width,height=image.height;
        int top=(int)(height*.24f),bottom=(int)(height*.58f),left=(int)(width*.07f),right=(int)(width*.98f);
        boolean[] seen=new boolean[image.pixels.length];int[] queue=new int[image.pixels.length];
        Observation.Point found=null;boolean ambiguous=false;
        java.util.List<Pill> pills=new java.util.ArrayList<Pill>();
        for(int y=top;y<bottom;y++)for(int x=left;x<right;x++){
            int first=y*width+x;if(seen[first]||!red(image.pixels[first]))continue;
            int head=0,tail=1,minX=x,maxX=x,minY=y,maxY=y;queue[0]=first;seen[first]=true;
            while(head<tail){
                int p=queue[head++],px=p%width,py=p/width;
                minX=Math.min(minX,px);maxX=Math.max(maxX,px);minY=Math.min(minY,py);maxY=Math.max(maxY,py);
                for(int d=0;d<4;d++){
                    int nx=px+(d==0?-1:d==1?1:0),ny=py+(d==2?-1:d==3?1:0);
                    if(nx<left||nx>=right||ny<top||ny>=bottom)continue;
                    int next=ny*width+nx;
                    if(!seen[next]&&red(image.pixels[next])){seen[next]=true;queue[tail++]=next;}
                }
            }
            int w=maxX-minX+1,h=maxY-minY+1;float sx=width/768f,sy=height/355f;
            if(w<26*sx||w>80*sx||h<7*sy||h>16*sy||w<2.6f*h||w>6*h||tail<.28f*w*h)continue;
            if(clockText(image,minX,minY,w,h)){
                // Two genuine-looking countdowns do not establish which body should receive input.
                if(found!=null)ambiguous=true;
                found=new Observation.Point((minX+maxX)/2f,(minY+maxY)/2f);
                continue;
            }
            if(looseClock(image,minX,minY,w,h))pills.add(new Pill(minX,minY,w,h,inkMask(image,minX,minY,w,h)));
        }
        // Follow colon pills across frames: a running clock changes its text, static artwork does not.
        Pill changing=null;int changingCount=0;
        for(Pill pill:pills){
            for(Pill before:lastPills){
                if(!pill.same(before))continue;
                boolean differs=pill.w==before.w&&pill.h==before.h?inkDiffers(pill.ink,before.ink):true;
                pill.changed=before.changed||differs;
                pill.unchanged=differs?0:before.unchanged+1;
                if(pill.unchanged>STALE_FRAMES)pill.changed=false;
                break;
            }
            if(pill.changed){changing=pill;changingCount++;}
        }
        lastPills=pills.toArray(new Pill[0]);
        if(ambiguous)return null;
        if(found!=null){
            // A second, changing clock elsewhere is just as ambiguous as two layout matches.
            if(changing!=null&&Math.abs(changing.center().x-found.x)>4)return null;
            return found;
        }
        return changingCount==1?changing.center():null;
    }
    /** A colon with text-like ink on both sides; weaker than clockText, so it needs a changing frame too. */
    private static boolean looseClock(RgbImage image,int left,int top,int w,int h){
        for(int x=(int)(w*.25f);x<=(int)(w*.62f);x++){
            if(!colonAt(image,left,top,w,h,x)||!twoDots(image,left,top,w,h,x))continue;
            float c=x/(float)w;
            float[] before={.08f,Math.max(.09f,c-.04f)},after={Math.min(.91f,c+.04f),.92f};
            if(text(image,left,top,w,h,before)&&text(image,left,top,w,h,after))return true;
        }
        return false;
    }
    /** The colon column holds exactly two short pale runs, unlike letter strokes. */
    private static boolean twoDots(RgbImage image,int left,int top,int w,int h,int x){
        int runs=0,length=0,longest=0;
        for(int y=(int)(h*.15f);y<=(int)Math.ceil(h*.88f)&&y<h;y++){
            if(pale(image.pixels[(top+y)*image.width+left+x])){if(length==0)runs++;length++;longest=Math.max(longest,length);}
            else length=0;
        }
        return runs==2&&longest<=Math.max(2,Math.round(h*.30f));
    }
    private static boolean text(RgbImage image,int left,int top,int w,int h,float[] slot){
        int count=0,area=0,minY=h,maxY=-1;
        for(int y=(int)(h*.20f);y<=(int)(h*.85f);y++)for(int x=(int)(w*slot[0]);x<=(int)(w*slot[1]);x++){
            area++;if(pale(image.pixels[(top+y)*image.width+left+x])){count++;minY=Math.min(minY,y);maxY=Math.max(maxY,y);}
        }
        return area>0&&count>=3&&count<area*.8f&&maxY-minY+1>=Math.ceil(h*.40f);
    }
    private static boolean[] inkMask(RgbImage image,int left,int top,int w,int h){
        boolean[] mask=new boolean[w*h];
        for(int y=0;y<h;y++)for(int x=0;x<w;x++)mask[y*w+x]=pale(image.pixels[(top+y)*image.width+left+x]);
        return mask;
    }
    private static boolean inkDiffers(boolean[] a,boolean[] b){
        int diff=0;for(int i=0;i<a.length;i++)if(a[i]!=b[i])diff++;
        return diff>=3;
    }
    private static boolean red(int c){int r=(c>>16)&255,g=(c>>8)&255,b=c&255;return r>170&&g<125&&b<125&&r>1.55f*g;}
    private static boolean pale(int c){int r=(c>>16)&255,g=(c>>8)&255,b=c&255;return r>=185&&g>=130&&b>=115&&r-g<=110;}

    private static boolean clockText(RgbImage image,int left,int top,int w,int h){
        boolean four=colon(image,left,top,w,h);
        // Fixed-width MM:SS, including right-aligned M:SS with the first slot empty.
        boolean first=digit(image,left,top,w,h,DIGIT_SLOTS[0]);
        if(!first&&ink(image,left,top,w,h,DIGIT_SLOTS[0])>1)four=false;
        for(int i=1;i<DIGIT_SLOTS.length;i++)if(!digit(image,left,top,w,h,DIGIT_SLOTS[i]))four=false;
        if(four)return true;
        // A centered or narrower M:SS pill moves the colon left. Its three
        // digit fields must still flank the same independently validated colon.
        for(int x=(int)(w*.30f);x<=(int)(w*.50f);x++){
            if(!colonAt(image,left,top,w,h,x))continue;
            float center=x/(float)w;
            if(digit(image,left,top,w,h,new float[]{center-.24f,center-.04f})&&
               digit(image,left,top,w,h,new float[]{center+.04f,center+.24f})&&
               digit(image,left,top,w,h,new float[]{center+.24f,center+.45f}))return true;
        }
        return false;
    }
    private static int ink(RgbImage image,int left,int top,int w,int h,float[] slot){
        int count=0;
        for(int y=(int)(h*.25f);y<=(int)(h*.80f);y++)for(int x=(int)(w*slot[0]);x<=(int)(w*slot[1]);x++)if(pale(image.pixels[(top+y)*image.width+left+x]))count++;
        return count;
    }
    private static boolean digit(RgbImage image,int left,int top,int w,int h,float[] slot){
        int minY=h,maxY=-1,count=0,area=0;
        for(int y=(int)(h*.25f);y<=(int)(h*.80f);y++)for(int x=(int)(w*slot[0]);x<=(int)(w*slot[1]);x++){
            area++;if(pale(image.pixels[(top+y)*image.width+left+x])){count++;minY=Math.min(minY,y);maxY=Math.max(maxY,y);}
        }
        return count>=Math.max(4,(int)(w*h*.015f))&&maxY-minY+1>=Math.ceil(h*.50f)&&count<area*.9f;
    }
    private static boolean colon(RgbImage image,int left,int top,int w,int h){
        for(int x=(int)(w*.42f);x<=(int)(w*.50f);x++)if(colonAt(image,left,top,w,h,x))return true;
        return false;
    }
    private static boolean colonAt(RgbImage image,int left,int top,int w,int h,int x){
        int gap=Math.round(h*.50f);
        int upper=dot(image,left+x,top+(int)Math.ceil(h*.28f),top+gap-1);
        int lower=dot(image,left+x,top+gap+1,top+(int)(h*.75f));
        int middle=(image.pixels[(top+gap)*image.width+left+x]>>8)&255;
        return upper>=middle+20&&lower>=middle+20;
    }
    private static int dot(RgbImage image,int x,int top,int bottom){
        int peak=-256;
        for(int y=top;y<=bottom;y++){
            int index=y*image.width+x,c=image.pixels[index],g=(c>>8)&255;
            int left=(image.pixels[index-1]>>8)&255,right=(image.pixels[index+1]>>8)&255;
            // A two-pixel antialiased dot can have a shallow inner edge. Both
            // edges must still descend, with substantial combined prominence.
            if(pale(c)&&g>=left+4&&g>=right+4&&2*g-left-right>=30)peak=Math.max(peak,g);
        }
        return peak;
    }
    private static Observation copy(Observation raw){
        Observation result=new Observation(raw.screen);result.width=raw.width;result.height=raw.height;result.itemType=raw.itemType;
        result.points.putAll(raw.points);result.flags.addAll(raw.flags);result.products.addAll(raw.products);
        result.railPixels=raw.railPixels;result.railSignature=raw.railSignature;result.quiz=raw.quiz;result.duel=raw.duel;
        return result;
    }
}

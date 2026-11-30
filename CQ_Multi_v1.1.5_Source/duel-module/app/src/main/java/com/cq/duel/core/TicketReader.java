package com.cq.duel.core;

import java.io.DataInputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/** Offline HUD reader. A complete ticket icon, numerator and /6 are required. */
public final class TicketReader {
    private final List<Glyph> digitGlyphs=new ArrayList<Glyph>();
    private final List<Integer> labels=new ArrayList<Integer>();
    private final Glyph suffix;
    private static final int[] CUTOFFS={100,125,150};
    public TicketReader(Vision.AssetSource source) throws IOException {
        Glyph context=null;
        try(DataInputStream in=new DataInputStream(source.open("vision/tickets.bin"))) {
            if(in.readInt()!=0x43515431)throw new IOException("Unsupported ticket asset");
            int count=in.readInt();
            if(count<11 || count>64)throw new IOException("Invalid ticket glyph count");
            for(int i=0;i<count;i++) {
                String label=in.readUTF();int w=in.readInt(),h=in.readInt();
                if(w<1 || h<1 || w>64 || h>64)throw new IOException("Invalid ticket glyph");
                boolean[] ink=new boolean[w*h];
                for(int j=0;j<ink.length;j++)ink[j]=in.readUnsignedByte()!=0;
                Glyph glyph=new Glyph(w,h,ink);
                if(label.equals("/6"))context=glyph;
                else if(label.length()==1 && label.charAt(0)>='0' && label.charAt(0)<='9'){digitGlyphs.add(glyph);labels.add(label.charAt(0)-'0');}
                else throw new IOException("Unknown ticket glyph");
            }
        }
        for(int digit=0;digit<10;digit++)if(!labels.contains(digit))throw new IOException("Missing ticket digit");
        if(context==null)throw new IOException("Missing ticket context");
        suffix=context;
    }
    public static final class Observation {
        public final TicketState state;
        /** Optional diagnostic/charge evidence; a missing count never blocks AVAILABLE. */
        public final Integer count;
        private Observation(TicketState state,Integer count){this.state=state;this.count=count;}
    }
    private static final Observation UNKNOWN=new Observation(TicketState.UNKNOWN,null);
    public Integer read(Pixels image){return observe(image).count;}
    public Integer readBand(Pixels image,int screenHeight){return observeBand(image,screenHeight).count;}
    public Observation observe(Pixels image){return image==null?UNKNOWN:observeBand(image,image.height);}
    /** A native-resolution top band avoids copying/resizing the rest of the screenshot. */
    public Observation observeBand(Pixels image,int screenHeight) {
        if(image==null || image.width<200 || screenHeight<100 || image.height<1 || image.argb==null
            || (long)image.width*image.height!=image.argb.length)return UNKNOWN;
        double scale=screenHeight/540.0;
        if(image.height<Math.ceil(40*scale))return UNKNOWN;
        Pixels band=locatingBand(image,scale);
        double best=.26;int sx=-1,sy=-1;
        List<int[]> contexts=new ArrayList<int[]>();
        // Uniform scaling preserves the font on both full-width and centered HUDs.
        for(int y=12;y<=27;y++)for(int x=(int)(band.width*.60);x<=band.width-suffix.w-15;x++) {
            double error=suffix.error(band,x,y);
            if(error<.26 && locatingContext(band,x,y) && iconRight(band,x,y-2,y+suffix.h+2,1)>0) {
                contexts.add(new int[]{x,y});
                if(error<best){best=error;sx=x;sy=y;}
            }
        }
        if(sx<0)return UNKNOWN;
        for(int[] other:contexts)if(Math.abs(other[0]-sx)>suffix.w)return UNKNOWN;
        int left=(int)Math.floor((sx-1)*scale),right=(int)Math.ceil((sx+suffix.w+1)*scale);
        int top=(int)Math.floor((sy-2)*scale),bottom=(int)Math.ceil((sy+suffix.h+2)*scale);
        if(left<0 || right>image.width || top<0 || bottom>image.height)return UNKNOWN;
        List<Box> context=boxes(image,left,top,right,bottom,150,Math.max(1,(int)Math.floor(scale)));
        if(context.size()!=2)return UNKNOWN;
        Box slash=context.get(0),six=context.get(1);
        if(slash.w()<scale*7 || slash.w()>scale*14 || six.w()<scale*7 || six.w()>scale*14
            || Math.abs(slash.h()-six.h())>scale*2 || six.x-slash.end()>scale*5)return UNKNOWN;
        // Find the green ticket's right boundary, not an arbitrary 29px tail of the number.
        int iconRight=iconRight(image,slash.x,top,bottom,scale);
        if(iconRight<0 || slash.x-iconRight<scale*12)return UNKNOWN;
        int from=iconRight+Math.max(3,(int)Math.ceil(6*scale));
        List<Box> number=boxes(image,from,top,slash.x-1,bottom,150,Math.max(1,(int)Math.floor(scale)));
        if(number.isEmpty() || number.size()>9)return UNKNOWN;
        Box first=number.get(0),last=number.get(number.size()-1);
        if(first.x-from<scale*2 || slash.x-last.end()<scale || slash.x-last.end()>scale*5)return UNKNOWN;
        for(Box box:number)if(box.w()<scale*2 || box.w()>scale*14 || box.h()<scale*7
            || Math.abs(box.y-six.y)>scale*2 || Math.abs(box.h()-six.h())>scale*2)return UNKNOWN;
        Integer[] readings=new Integer[CUTOFFS.length];
        TicketState[] states=new TicketState[CUTOFFS.length];
        for(int i=0;i<CUTOFFS.length;i++) {
            int cutoff=CUTOFFS[i];
            Glyph localSix=crop(image,six,cutoff);
            int value=0;boolean valid=true,available=true;TicketState firstState=TicketState.UNKNOWN;
            for(int j=0;j<number.size();j++) {
                Glyph actual=crop(image,number.get(j),cutoff);
                if(actual.w/(double)actual.h>.65 && actual.count>actual.ink.length*.90){valid=false;available=false;break;}
                int digit=-1;double error=.30,next=1;
                double[] scores=new double[10];
                java.util.Arrays.fill(scores,1);
                for(int n=0;n<digitGlyphs.size();n++) {
                    int label=labels.get(n);
                    scores[label]=Math.min(scores[label],digitGlyphs.get(n).error(actual));
                }
                // A same-field match is used only when the shapes closely agree.
                // A merely closer 6 must never turn a raster-shifted 8 into 6.
                double sameSix=localSix.error(actual);
                // At fewer than 11 native rows, 8's upper-right stroke can collapse
                // into 6 under resampling. The stored bank may still recognize it,
                // but local calibration must not promote that ambiguous shape.
                if(actual.h>=11 && localSix.h>=11 && sameSix<.08)scores[6]=Math.min(scores[6],sameSix);
                for(int n=0;n<scores.length;n++) {
                    double candidate=scores[n];
                    if(candidate<error){next=error;error=candidate;digit=n;}
                    else next=Math.min(next,candidate);
                }
                double positive=1;
                for(int n=1;n<scores.length;n++)positive=Math.min(positive,scores[n]);
                TicketState shape=TicketState.UNKNOWN;
                if(scores[0]<.30 && positive-scores[0]>=.045)shape=TicketState.ZERO;
                else if(positive<.30 && scores[0]-positive>=.045)shape=TicketState.AVAILABLE;
                if(j==0)firstState=shape;
                // Only the first digit must distinguish zero from positive. Later
                // glyphs need to be valid numerals, not identifiable quantities.
                if(Math.min(scores[0],positive)>=.30 || (j==0 && (shape==TicketState.UNKNOWN
                    || (number.size()>1 && shape==TicketState.ZERO))))available=false;
                if(digit<0 || next-error<.045 || (j==0 && number.size()>1 && digit==0)
                    || (digit>=0 && value>(Integer.MAX_VALUE-digit)/10))valid=false;
                if(valid)value=value*10+digit;
            }
            if(valid)readings[i]=value;
            states[i]=available?firstState:TicketState.UNKNOWN;
        }
        TicketState state=TicketState.UNKNOWN;
        if(states[0]!=TicketState.UNKNOWN && (states[0]==states[1] || states[0]==states[2]))state=states[0];
        else if(states[1]!=TicketState.UNKNOWN && states[1]==states[2])state=states[1];
        Integer count=null;
        if(readings[0]!=null && (readings[0].equals(readings[1])||readings[0].equals(readings[2])))count=readings[0];
        else if(readings[1]!=null && readings[1].equals(readings[2]))count=readings[1];
        if(TicketState.fromCount(count)!=state)count=null;
        return new Observation(state,count);
    }
    private boolean locatingContext(Pixels band,int x,int y) {
        List<Box> parts=boxes(band,x-1,y-2,x+suffix.w+1,y+suffix.h+2,150,1);
        return parts.size()==2 && parts.get(0).w()>=7 && parts.get(0).w()<=14
            && parts.get(1).w()>=7 && parts.get(1).w()<=14
            && Math.abs(parts.get(0).h()-parts.get(1).h())<=2;
    }
    private static Pixels locatingBand(Pixels source,double scale) {
        int w=(int)Math.round(source.width/scale),h=42;
        int[] data=new int[w*h];
        for(int y=0;y<h;y++)for(int x=0;x<w;x++) {
            double fx=(x+.5)*scale-.5,fy=(y+.5)*scale-.5;
            int x0=Math.max(0,Math.min(source.width-1,(int)Math.floor(fx)));
            int y0=Math.max(0,Math.min(source.height-1,(int)Math.floor(fy)));
            int x1=Math.min(source.width-1,x0+1),y1=Math.min(source.height-1,y0+1);
            double dx=Math.max(0,fx-x0),dy=Math.max(0,fy-y0);int rgb=0xff000000;
            for(int shift=0;shift<=16;shift+=8) {
                double a=(source.argb[y0*source.width+x0]>>shift&255)*(1-dx)+(source.argb[y0*source.width+x1]>>shift&255)*dx;
                double b=(source.argb[y1*source.width+x0]>>shift&255)*(1-dx)+(source.argb[y1*source.width+x1]>>shift&255)*dx;
                rgb|=(int)Math.round(a*(1-dy)+b*dy)<<shift;
            }
            data[y*w+x]=rgb;
        }
        return new Pixels(w,h,data);
    }
    private static int iconRight(Pixels image,int slash,int top,int bottom,double scale) {
        int from=Math.max(0,slash-(int)Math.ceil(150*scale));
        int to=slash-(int)Math.ceil(12*scale),start=-1,last=-1,best=-1;
        int y0=Math.max(0,top-(int)Math.ceil(8*scale)),y1=Math.min(image.height,bottom+(int)Math.ceil(4*scale));
        for(int x=from;x<to;x++) {
            int count=0;
            for(int y=y0;y<y1;y++) {
                int c=image.argb[y*image.width+x],r=c>>16&255,g=c>>8&255,b=c&255;
                if(g>115 && r>75 && g>r*.94 && g>b*1.4 && r>b*1.2)count++;
            }
            if(count>=Math.max(2,(int)(scale*2))) {if(start<0)start=x;last=x;}
            else if(start>=0 && x-last>scale*2) {
                if(last-start>=scale*12 && last-start<=scale*38)best=last+1;
                start=-1;
            }
        }
        if(start>=0 && last-start>=scale*12 && last-start<=scale*38)best=last+1;
        return best;
    }
    private static List<Box> boxes(Pixels image,int left,int top,int right,int bottom,int cutoff,int bridge) {
        List<Box> result=new ArrayList<Box>();int start=-1,last=-1;
        for(int x=left;x<right;x++) {
            boolean used=false;for(int y=top;y<bottom;y++)if(pale(image.argb[y*image.width+x],cutoff)){used=true;break;}
            if(used){if(start<0)start=x;last=x;}
            else if(start>=0 && x-last>bridge){result.add(bounds(image,start,top,last+1,bottom,cutoff));start=-1;}
        }
        if(start>=0)result.add(bounds(image,start,top,last+1,bottom,cutoff));
        return result;
    }
    private static Box bounds(Pixels image,int left,int top,int right,int bottom,int cutoff) {
        int y0=bottom,y1=top;
        for(int y=top;y<bottom;y++)for(int x=left;x<right;x++)if(pale(image.argb[y*image.width+x],cutoff)){y0=Math.min(y0,y);y1=Math.max(y1,y+1);}
        return new Box(left,y0,right,y1);
    }
    private static Glyph crop(Pixels image,Box box,int cutoff) {
        boolean[] bits=new boolean[box.w()*box.h()];
        for(int y=0;y<box.h();y++)for(int x=0;x<box.w();x++)bits[y*box.w()+x]=pale(image.argb[(box.y+y)*image.width+box.x+x],cutoff);
        return new Glyph(box.w(),box.h(),bits);
    }
    private static boolean pale(int color) {return pale(color,150);}
    private static boolean pale(int color,int cutoff) {
        int r=color>>16&255,g=color>>8&255,b=color&255;
        return Math.min(r,Math.min(g,b))>cutoff && Math.max(r,Math.max(g,b))-Math.min(r,Math.min(g,b))<90;
    }
    private static final class Box {
        final int x,y,right,bottom;
        Box(int x,int y,int right,int bottom){this.x=x;this.y=y;this.right=right;this.bottom=bottom;}
        int w(){return right-x;}int h(){return bottom-y;}int end(){return right;}
    }
    private static final class Glyph {
        final int w,h,count;final boolean[] ink;
        Glyph(int w,int h,boolean[] ink){this.w=w;this.h=h;this.ink=ink;int n=0;for(boolean b:ink)if(b)n++;count=n;}
        double error(Pixels image,int x,int y) {
            int actual=0,intersection=0;
            for(int py=0;py<h;py++)for(int px=0;px<w;px++)if(pale(image.argb[(y+py)*image.width+x+px])){actual++;if(ink[py*w+px])intersection++;}
            return actual+count==0?1:1-2.0*intersection/(actual+count);
        }
        double error(Glyph actual) {
            if(Math.abs(w/(double)h-actual.w/(double)actual.h)>.22)return 1;
            int intersection=0,total=0;
            for(int y=0;y<24;y++)for(int x=0;x<24;x++) {
                boolean a=ink[(y*h/24)*w+x*w/24],b=actual.ink[(y*actual.h/24)*actual.w+x*actual.w/24];
                if(a)total++;if(b)total++;if(a&&b)intersection++;
            }
            return total==0?1:1-2.0*intersection/total;
        }
    }
}

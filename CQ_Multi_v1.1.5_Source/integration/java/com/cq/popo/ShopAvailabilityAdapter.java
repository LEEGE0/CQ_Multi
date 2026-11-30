package com.cq.popo;

import com.cq.popo.core.Observation;
import com.cq.popo.core.RgbImage;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/** Positive SOLD OUT evidence only; an unmatched/occluded label changes nothing.
 * The embedded shape is the actual 105x24 photo crop (734,219)-(839,243),
 * integration/shop-availability-tests/fixtures/20261113-soldout-slot-2.png.
 * Its SHA and the deterministic dark/bright mask recipe are recorded beside
 * the unchanged fixture. No template asset, core recognizer or BUY API changes.
 */
public final class ShopAvailabilityAdapter {
    private ShopAvailabilityAdapter(){}
    private static final String[] GLYPH={
        ".........................................................................................................",
        ".........................................................................................................",
        ".....            .......... ......  #.......  ....... # ................ ##............... ## ...........",
        ".... ############ ....##########.. ##..... ##### .... ##.....   ........ ## ...  ######  . ## ...........",
        ".... ############ ....########## . ##.....####### ... ##.... ## ........ ## ... ######## . ## ...........",
        "....   ###  ###   ....   ####   .. ##.... ##   ### .. ##.... ## ........ ## ... ######## . ## ...........",
        "....   ##   ###  ......   ###.. #####....### .. ###.. ##.... ## ........ ## ... ##       . ## ...........",
        "....   ##   ###   ...... #### .######... ## ....###.. ## ... ## ........ ## ... ## ....... ##  ..........",
        "... ############# ......######    ### ...###....###.. ## ... ## ........ ## ... ## ....... ##### ........",
        "... ############# .... #### #### . ##.... ###  ### .. ## ... ## ........ ## ... ## ....... ##### ........",
        "..     # ##   #    .. ####   ### . ##.....####### ... ## ... ## ........ ## ... ## ....... ###   ........",
        ". ################# . ##  ..   # . ##.....  #### ....### ... ## .......  ## ... ## ......  ##    ........",
        ". ################# ..         #   # .......    ..... ## ... ##      ##  ## ... ###     ## ## ...........",
        ".        ###        ... . ###########........   ..... ## ... ##########  ## ... ########## ## ...........",
        "..       ####      ......  ##########........## ..... ## ... #########   ## ... ########   ## ...........",
        ".... ############ .......         ### .......###     ### ...             ## ....           ## ...........",
        ".... ############........ ########### .......########### ....     ...... ## ........ ..... ## ...........",
        ".... ###      ### ....... ########### .......########### ............... ## .............. ## ....    ...",
        ".... ###      ###........ ###         .......###     ### ............... ## .............. ## .... ## ...",
        ".... ############........ ########### .......########### ............... ## .............. ## .... ## ...",
        ".... ############........ ########### .......########### ...............    ..............    .... #  ...",
        "....  #      #   ........    ######   .......            ................  ................   ....    ...",
        ".....            ........... .    . ..........          .................................................",
        "........................................................................................................."
    };
    private static int preparedWidth,preparedHeight;
    private static List<Variant> prepared;

    /** The input and product points must share the same (possibly shifted) image.
     * Only positively recognized full labels on that product card remove it.
     * Price/close anchors, rail samples, counters and BUY observations stay owned
     * by their original implementation.
     */
    public static Observation filter(RgbImage image,Observation known){
        if(image==null||known==null||known.screen!=Observation.Screen.SHOP||known.products.isEmpty())return known;
        List<Variant> variants=variants(image.width,image.height);
        for(Iterator<Observation.Product> it=known.products.iterator();it.hasNext();){
            Observation.Product product=it.next();
            if(("ticket".equals(product.type)||"key".equals(product.type))&&soldOut(image,product,variants))it.remove();
        }
        return known;
    }
    /** Precompute immutable shape samples on the existing template worker. */
    static void warmup(int width,int height){variants(width,height);}
    private static synchronized List<Variant> variants(int width,int height){
        if(prepared!=null&&preparedWidth==width&&preparedHeight==height)return prepared;
        List<Variant> result=new ArrayList<Variant>();
        // The photographed cell is 155x230 at 1170x540. This bounded allowance
        // handles ordinary capture resampling, not arbitrary zoom or glyph OCR.
        int minWidth=Math.max(30,(int)Math.floor(105*width/1170f*.85f));
        int maxWidth=Math.max(minWidth,(int)Math.ceil(105*width/1170f*1.15f));
        int minHeight=Math.max(9,(int)Math.floor(24*height/540f*.85f));
        int maxHeight=Math.max(minHeight,(int)Math.ceil(24*height/540f*1.15f));
        for(int w=minWidth;w<=maxWidth;w++)for(int h=minHeight;h<=maxHeight;h++)result.add(new Variant(w,h));
        preparedWidth=width;preparedHeight=height;prepared=result;return result;
    }
    private static boolean soldOut(RgbImage im,Observation.Product product,List<Variant> variants){
        float sx=im.width/768f,sy=im.height/355f;
        // Product y may be an icon center or a word center + literal 47 farm
        // pixels. Search the overlay band, never the price/currency row.
        if(product.x<=im.width*.55f||product.x>=im.width*.96f||product.y<im.height*.31f||product.y>im.height*.52f)return false;
        float maxDx=12*sx;
        for(Variant v:variants){
            int left=Math.max((int)Math.ceil(im.width*.535f),(int)Math.ceil(product.x-maxDx-v.width/2f));
            int right=Math.min((int)Math.floor(im.width*.98f)-v.width,(int)Math.floor(product.x+maxDx-v.width/2f));
            int top=Math.max((int)Math.ceil(im.height*.39f-v.height/2f),(int)Math.ceil(product.y-15*sy-v.height/2f));
            int bottom=Math.min((int)Math.floor(im.height*.48f-v.height/2f),(int)Math.floor(product.y+31*sy-v.height/2f));
            top=Math.max(0,top);bottom=Math.min(im.height-v.height,bottom);
            for(int y=top;y<=bottom;y++)for(int x=left;x<=right;x++)if(matches(im,x,y,v))return true;
        }
        return false;
    }
    private static boolean matches(RgbImage im,int x,int y,Variant v){
        int failed=0;
        for(int i=0;i<v.anchor.length;i++){
            int k=v.anchor[i],lum=luma(im.pixels[(y+v.ys[k])*im.width+x+v.xs[k]]);
            if((v.ink[k]?lum>137:lum<122)&&++failed>1)return false;
        }
        long[] sum=new long[5],square=new long[5],cross=new long[5],count=new long[5],labelSum=new long[5];
        int fgCount=0,bgCount=0;long fg=0,bg=0;
        for(int i=0;i<v.xs.length;i++){
            int value=luma(im.pixels[(y+v.ys[i])*im.width+x+v.xs[i]]),bucket=v.buckets[i],label=v.ink[i]?1:-1;
            sum[bucket]+=value;square[bucket]+=(long)value*value;cross[bucket]+=(long)value*label;count[bucket]++;labelSum[bucket]+=label;
            if(v.ink[i]){fg+=value;fgCount++;}else{bg+=value;bgCount++;}
        }
        if(fgCount==0||bgCount==0||fg/(float)fgCount>125||bg/(float)bgCount<130||bg/(float)bgCount>210||bg/(float)bgCount-fg/(float)fgCount<35)return false;
        long total=0,totalSquare=0,totalCross=0,totalCount=0,totalLabel=0;
        // Every syllable region must agree. A partial/covered/clipped word is
        // unknown and must not classify either this or a neighboring card.
        for(int i=0;i<5;i++){
            if(correlation(sum[i],square[i],cross[i],count[i],labelSum[i])<.73f)return false;
            total+=sum[i];totalSquare+=square[i];totalCross+=cross[i];totalCount+=count[i];totalLabel+=labelSum[i];
        }
        return correlation(total,totalSquare,totalCross,totalCount,totalLabel)>=.86f;
    }
    private static float correlation(long sum,long square,long cross,long count,long labelSum){
        if(count<8)return -1;
        double variance=square-sum*(double)sum/count,labelVariance=count-labelSum*(double)labelSum/count;
        if(variance<100||labelVariance<1)return -1;
        return (float)(-(cross-sum*(double)labelSum/count)/Math.sqrt(variance*labelVariance));
    }
    private static int luma(int rgb){return ((rgb>>16&255)*77+(rgb>>8&255)*150+(rgb&255)*29)>>8;}
    private static final class Variant{
        final int width,height;final int[] xs,ys,buckets,anchor;final boolean[] ink;
        Variant(int width,int height){
            this.width=width;this.height=height;
            List<Integer> xx=new ArrayList<Integer>(),yy=new ArrayList<Integer>(),bb=new ArrayList<Integer>(),anchors=new ArrayList<Integer>();List<Boolean> ii=new ArrayList<Boolean>();
            for(int y=0;y<height;y++)for(int x=0;x<width;x++){
                int rx=Math.min(104,(int)((x+.5f)*105/width)),ry=Math.min(23,(int)((y+.5f)*24/height));char c=GLYPH[ry].charAt(rx);if(c==' ')continue;
                int index=xx.size();xx.add(x);yy.add(y);bb.add(Math.min(4,x*5/width));ii.add(c=='#');
                // Interior anchors reject backgrounds cheaply before correlation.
                if(rx>0&&ry>0&&rx<104&&ry<23&&GLYPH[ry].charAt(rx-1)==c&&GLYPH[ry].charAt(rx+1)==c&&GLYPH[ry-1].charAt(rx)==c&&GLYPH[ry+1].charAt(rx)==c)anchors.add(index);
            }
            xs=new int[xx.size()];ys=new int[xx.size()];buckets=new int[xx.size()];ink=new boolean[xx.size()];
            for(int i=0;i<xs.length;i++){xs[i]=xx.get(i);ys[i]=yy.get(i);buckets[i]=bb.get(i);ink[i]=ii.get(i);}
            // Both foreground and negative space are required; a gray icon or
            // blank disabled background cannot pass merely by matching a color.
            List<Integer> fg=new ArrayList<Integer>(),bg=new ArrayList<Integer>();for(int i:anchors)(ink[i]?fg:bg).add(i);
            int n=Math.min(6,Math.min(fg.size(),bg.size()));anchor=new int[n*2];for(int i=0;i<n;i++){anchor[i*2]=fg.get(i*fg.size()/n);anchor[i*2+1]=bg.get(i*bg.size()/n);}
        }
    }
}

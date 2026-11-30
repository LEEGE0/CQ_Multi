package com.cq.popo;

import com.cq.popo.core.Observation;
import com.cq.popo.core.RgbImage;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Conservative supplement for an already confirmed SHOP or BUY observation.
 * Background pixels are excluded by an explicit foreground mask. Masked color
 * agreement alone is insufficient: spatial foreground contrast must correlate
 * as well, so flat green/white panels do not become products.
 *
 * Width and height are searched independently at .70..1.50 of the original
 * 768x355 farm template size. Icons use .05 scale steps; words cover every
 * integer width and .05 height steps, including endpoint rounding. This is
 * a finite mobile-resampling allowance, not arbitrary zoom or perspective OCR.
 * No screen, controller state, counters, or action anchors are inferred here.
 */
public final class ShopItemMatcher {
    private static final String[] SHOP={"ticket_word","key_word","ticket_icon","key_icon"};
    private static final String[] BUY={"buy_ticket_word","buy_key_word","buy_ticket_icon","buy_key_icon"};
    private final Map<String,Pattern> patterns=new HashMap<String,Pattern>();
    private final Map<String,List<Variant>> variants=new HashMap<String,List<Variant>>();
    private int cachedWidth,cachedHeight;
    private List<Detection> last=Collections.emptyList();
    private DetectionCache detectionCache;

    public ShopItemMatcher(Map<String,RgbImage> templates){
        for(String name:SHOP)add(name,templates.get(name));
        for(String name:BUY)add(name,templates.get(name));
    }
    private void add(String name,RgbImage image){if(image!=null&&image.width>0&&image.height>0)patterns.put(name,new Pattern(name,image));}

    /** Rectangle is the full scaled template crop, not only its foreground. */
    public static final class Detection {
        public final String template,type;
        public final int x,y,width,height;
        public final float score,colorError,correlation;
        private Detection(String template,int x,int y,Variant v,float error,float correlation){
            this.template=template;type=template.contains("ticket")?"ticket":"key";
            this.x=x;this.y=y;width=v.width;height=v.height;colorError=error;this.correlation=correlation;
            score=(1-error/255f)*.45f+correlation*.55f;
        }
        public float centerX(){return x+width/2f;}
        public float centerY(){return y+height/2f;}
    }
    /** Read-only snapshot of evidence accepted during the latest refine call. */
    public synchronized List<Detection> detections(){return new ArrayList<Detection>(last);}
    /** Original-size mask for diagnostics; true pixels alone contribute color. */
    public boolean[] foregroundMask(String template){Pattern p=patterns.get(template);return p==null?new boolean[0]:p.mask.clone();}

    /** Precompute immutable scale samples on the template-loading worker. */
    public synchronized void warmup(int width,int height){prepare(width,height);}

    public synchronized Observation refine(RgbImage image,Observation known){
        last=Collections.emptyList();
        if(image==null||known==null||known.screen!=Observation.Screen.SHOP&&known.screen!=Observation.Screen.BUY){detectionCache=null;return known;}
        prepare(image.width,image.height);
        boolean buyScreen=known.screen==Observation.Screen.BUY;
        int roiLeft=(int)(image.width*(buyScreen?.25f:.535f)),roiTop=(int)(image.height*(buyScreen?.29f:.225f));
        int roiRight=(int)(image.width*(buyScreen?.62f:.98f)),roiBottom=(int)(image.height*(buyScreen?.59f:.50f));
        List<Detection> found;
        if(detectionCache!=null&&detectionCache.matches(image,known.screen,roiLeft,roiTop,roiRight,roiBottom))found=detectionCache.detections;
        else{
            FrameStats stats=new FrameStats(image,roiLeft,roiTop,roiRight,roiBottom);
            found=new ArrayList<Detection>();
            for(String name:known.screen==Observation.Screen.SHOP?SHOP:BUY){
                List<Variant> scaled=variants.get(name);if(scaled==null)continue;
                boolean word=name.endsWith("word"),buy=known.screen==Observation.Screen.BUY;
                int left=(int)(image.width*(buy?(word?.41f:.25f):.535f));
                int right=(int)(image.width*(buy?(word?.62f:.42f):.98f));
                int top=(int)(image.height*(buy?(word?.29f:.37f):(word?.225f:.33f)));
                int bottom=(int)(image.height*(buy?(word?.37f:.59f):(word?.302f:.50f)));
                List<Detection> hits=find(image,name,scaled,left,top,right,bottom,stats);
                for(Detection d:hits)if(buy||d.centerX()>image.width*.55f&&d.centerX()<image.width*.96f)found.add(d);
            }
            Collections.sort(found,new Comparator<Detection>(){public int compare(Detection a,Detection b){return Float.compare(b.score,a.score);}});
            for(int i=found.size()-1;i>=0;i--){Detection small=found.get(i);if(!small.template.endsWith("word"))continue;
                for(int j=0;j<i;j++){Detection large=found.get(j);if(large.template.endsWith("word")&&!small.type.equals(large.type)&&large.score-small.score>.08f&&small.x>=large.x-1&&small.y>=large.y-1&&small.x+small.width<=large.x+large.width+1&&small.y+small.height<=large.y+large.height+1){found.remove(i);break;}}
            }
            detectionCache=new DetectionCache(image,known.screen,roiLeft,roiTop,roiRight,roiBottom,found);
            found=detectionCache.detections;
        }
        // Only immutable pixel evidence is reused. Every call merges it into
        // this fresh observation, retaining current anchors, rail and conflicts.
        if(known.screen==Observation.Screen.BUY){
            Set<String> types=new HashSet<String>();for(Detection d:found)types.add(d.type);
            // Contradictory foreground evidence must not authorize a price tap.
            if(types.size()>1)known.itemType="";
            else if(types.size()==1){String type=types.iterator().next();known.itemType=known.itemType!=null&&!known.itemType.isEmpty()&&!known.itemType.equals(type)?"":type;}
        }else{
            // Word centers and literal +47 farm-pixel vertical offset are the
            // original core contract. Existing trusted products retain identity.
            for(Detection d:found){
                boolean conflicting=false;
                for(Detection other:found)if(!other.type.equals(d.type)&&Math.abs(other.centerX()-d.centerX())<40){conflicting=true;break;}
                for(Observation.Product p:known.products)if(!p.type.equals(d.type)&&Math.abs(p.x-d.centerX())<40){conflicting=true;break;}
                if(conflicting)continue;
                boolean duplicate=false;
                for(Observation.Product p:known.products)if(p.type.equals(d.type)&&Math.abs(p.x-d.centerX())<40){duplicate=true;break;}
                if(!duplicate)known.products.add(new Observation.Product(d.type,d.centerX(),d.centerY()+(d.template.endsWith("word")?47:0)));
            }
            Collections.sort(known.products,new Comparator<Observation.Product>(){public int compare(Observation.Product a,Observation.Product b){return Float.compare(a.x,b.x);}});
        }
        last=Collections.unmodifiableList(found);return known;
    }
    private void prepare(int width,int height){
        if(width==cachedWidth&&height==cachedHeight)return;
        detectionCache=null;
        variants.clear();cachedWidth=width;cachedHeight=height;
        for(Pattern p:patterns.values()){
            List<Variant> list=new ArrayList<Variant>();Set<String> sizes=new HashSet<String>();
            int firstX=p.name.endsWith("word")?(int)Math.floor(p.image.width*width/768f*.70f):14;
            int lastX=p.name.endsWith("word")?Math.round(p.image.width*width/768f*1.50f):30;
            for(int ix=firstX;ix<=lastX;ix++)for(int iy=14;iy<=30;iy++){
                int w=p.name.endsWith("word")?ix:Math.max(6,Math.round(p.image.width*width/768f*ix/20f));
                int h=Math.max(6,Math.round(p.image.height*height/355f*iy/20f));
                int minW=!p.name.endsWith("word")&&(ix==14||ix==30)?Math.max(6,(int)Math.floor(p.image.width*width/768f*ix/20f)):w;
                int minH=(iy==14||iy==30)?Math.max(6,(int)Math.floor(p.image.height*height/355f*iy/20f)):h;
                for(int ww=minW;ww<=w;ww++)for(int hh=minH;hh<=h;hh++)if(sizes.add(ww+":"+hh)){
                    for(int mode=0;mode<2;mode++){Variant v=new Variant(p,ww,hh,mode,width,height);if(v.count>=12)list.add(v);}
                }
            }
            variants.put(p.name,list);
        }
    }
    /** Exact copied pixels cover every candidate, anchor, edge and variance read.
     * Changes outside this ROI still belong to the fresh original observation. */
    private static final class DetectionCache {
        final Observation.Screen screen;
        final int width,height,left,top,right,bottom;
        final int[] pixels;
        final List<Detection> detections;
        DetectionCache(RgbImage image,Observation.Screen screen,int left,int top,int right,int bottom,List<Detection> found){
            this.screen=screen;width=image.width;height=image.height;this.left=left;this.top=top;this.right=right;this.bottom=bottom;
            pixels=new int[(right-left)*(bottom-top)];
            for(int y=top;y<bottom;y++)System.arraycopy(image.pixels,y*width+left,pixels,(y-top)*(right-left),right-left);
            detections=Collections.unmodifiableList(new ArrayList<Detection>(found));
        }
        boolean matches(RgbImage image,Observation.Screen screen,int left,int top,int right,int bottom){
            if(this.screen!=screen||width!=image.width||height!=image.height||this.left!=left||this.top!=top||this.right!=right||this.bottom!=bottom)return false;
            int i=0;for(int y=top;y<bottom;y++)for(int x=left;x<right;x++)if(pixels[i++]!=image.pixels[y*width+x])return false;
            return true;
        }
    }
    private static List<Detection> find(RgbImage im,String name,List<Variant> variants,int left,int top,int right,int bottom,FrameStats stats){
        List<Detection> hits=new ArrayList<Detection>();
        left=Math.max(0,left);top=Math.max(0,top);right=Math.min(im.width,right);bottom=Math.min(im.height,bottom);
        if(variants.isEmpty())return hits;
        ColorDistances distances=new ColorDistances(im,variants.get(0).pattern,stats.left,stats.top,stats.stride-1,stats.sums.length/stats.stride-1);
        for(Variant v:variants){
            int maxX=right-v.width,maxY=bottom-v.height;if(maxX<left||maxY<top)continue;
            // Search all integer positions. A small color gate rejects almost
            // all candidates before the full foreground/contrast calculation.
            for(int y=top;y<=maxY;y++)for(int x=left;x<=maxX;x++){
                float[] result=score(im,x,y,v,stats,distances);if(result==null)continue;
                Detection d=new Detection(name,x,y,v,result[0],result[1]);
                boolean duplicate=false;
                for(int i=0;i<hits.size();i++)if(Math.abs(hits.get(i).centerX()-d.centerX())<Math.max(10,v.width*.45f)&&Math.abs(hits.get(i).centerY()-d.centerY())<Math.max(8,v.height*.45f)){
                    if(d.score>hits.get(i).score)hits.set(i,d);duplicate=true;break;
                }
                if(!duplicate&&hits.size()<12)hits.add(d);
            }
        }
        return hits;
    }
    private static float[] score(RgbImage im,int x,int y,Variant v,FrameStats stats,ColorDistances distances){
        if(v.variance<=0)return null;
        int gate=0;
        for(int k=0;k<6;k++){
            int i=v.anchors[k],rgb=im.pixels[(y+v.ys[i])*im.width+x+v.xs[i]];
            gate+=difference(rgb,v.colors[i]);
            if(gate>(k+1)*135)return null;
        }
        if(stats.uniform(x,y,v.width,v.height))return null;
        // RGB L1 triangle inequality: distance to a shared palette center,
        // minus this sample's exact template radius, bounds its true error.
        // Nonnegative partial sums above 25*3*count cannot pass the original MAE.
        int base=(y-distances.top)*distances.width+x-distances.left;int bound=0;
        for(int i=0;i<v.count;i++){int q=distances.values[base+v.paletteOffsets[i]]-v.radii[i];if(q>0)bound+=q;if(bound>v.count*75)return null;}
        // Keep the original prefix gate and final exact color error. Luminance
        // and correlation need work only after a candidate passes color error.
        long error=0;
        for(int i=0;i<v.count;i++){
            int rgb=im.pixels[(y+v.ys[i])*im.width+x+v.xs[i]];
            error+=difference(rgb,v.colors[i]);if(error>(i+1)*180||error>v.count*75)return null;
        }
        float mae=error/(v.count*3f);if(mae>25)return null;
        long sum=0,squares=0,cross=0;
        for(int i=0;i<v.count;i++){
            int value=luma(im.pixels[(y+v.ys[i])*im.width+x+v.xs[i]]);sum+=value;squares+=(long)value*value;cross+=(long)value*v.values[i];
        }
        double variance=squares-sum*(double)sum/v.count;
        // A solid fill has zero spatial evidence even if its RGB is perfect.
        if(variance<v.variance*.20||variance<100)return null;
        float correlation=(float)((cross-sum*v.sum/(double)v.count)/Math.sqrt(variance*v.variance));
        if(Float.isNaN(correlation)||Float.isInfinite(correlation)||correlation<.70f)return null;
        int edges=0,contrast=0;
        for(int i=0;i<v.edgeX.length;i++){
            int a=im.pixels[(y+v.edgeY[i])*im.width+x+v.edgeX[i]],b=im.pixels[(y+v.edgeOtherY[i])*im.width+x+v.edgeOtherX[i]];
            int delta=difference(a,b);contrast+=delta;if(delta>=54)edges++;
        }
        boolean strongInterior=correlation>=.92f&&mae<=12;
        if(!strongInterior&&(v.edgeX.length<6||edges<v.edgeX.length*.65f||contrast<v.edgeX.length*72))return null;
        return new float[]{mae,Math.min(1,correlation)};
    }
    /** Exact integral luminance variance skips uniform windows, including white
     * panels, without assuming that six foreground anchors have varied ink. */
    private static final class FrameStats{
        final int left,top,stride;final int[] sums;final long[] squares;
        FrameStats(RgbImage im,int left,int top,int right,int bottom){
            this.left=left;this.top=top;stride=right-left+1;int h=bottom-top+1;sums=new int[stride*h];squares=new long[stride*h];
            for(int y=1;y<h;y++){int sum=0;long square=0;for(int x=1;x<stride;x++){
                int v=luma(im.pixels[(top+y-1)*im.width+left+x-1]);sum+=v;square+=(long)v*v;int i=y*stride+x;sums[i]=sums[i-stride]+sum;squares[i]=squares[i-stride]+square;
            }}
        }
        boolean uniform(int x,int y,int width,int height){
            int a=(y-top)*stride+x-left,b=a+width,c=a+height*stride,d=c+width;
            long sum=sums[d]-sums[b]-sums[c]+sums[a],square=squares[d]-squares[b]-squares[c]+squares[a],n=(long)width*height;
            return square*n==sum*sum;
        }
    }
    private static int difference(int a,int b){return Math.abs((a>>16&255)-(b>>16&255))+Math.abs((a>>8&255)-(b>>8&255))+Math.abs((a&255)-(b&255));}
    private static int luma(int rgb){return ((rgb>>16&255)*77+(rgb>>8&255)*150+(rgb&255)*29)>>8;}
    private static boolean isForeground(String name,int rgb){
        int r=rgb>>16&255,g=rgb>>8&255,b=rgb&255;
        if(name.contains("ticket_icon"))return g-Math.max(r,b)>23&&g>120;
        if(name.endsWith("icon"))return b>=r*.85f&&b>=g*.90f&&Math.max(r,Math.max(g,b))>110&&!(r-g>6&&g-b>6);
        return Math.min(r,Math.min(g,b))>=118&&Math.max(r,Math.max(g,b))-Math.min(r,Math.min(g,b))<=75;
    }
    private static final class Pattern{
        final String name;final RgbImage image;final boolean[] mask;final int[] centers;
        Pattern(String name,RgbImage image){
            this.name=name;this.image=image;mask=new boolean[image.pixels.length];List<Integer> colors=new ArrayList<Integer>();
            for(int i=0;i<mask.length;i++){mask[i]=isForeground(name,image.pixels[i]);if(mask[i])colors.add(image.pixels[i]);}
            centers=new int[Math.min(16,colors.size())];if(centers.length==0)return;
            centers[0]=colors.get(0);
            // Deterministic farthest-first palette; it only tightens a bound.
            for(int k=1;k<centers.length;k++){
                int best=-1,wanted=colors.get(0);
                for(int rgb:colors){int min=999;for(int j=0;j<k;j++)min=Math.min(min,difference(rgb,centers[j]));if(min>best){best=min;wanted=rgb;}}
                centers[k]=wanted;
            }
        }
    }
    private static final class ColorDistances{
        final int left,top,width;final short[] values;
        ColorDistances(RgbImage im,Pattern pattern,int left,int top,int width,int height){
            this.left=left;this.top=top;this.width=width;int size=width*height;
            // Exact RGB distances are 0..765, safely represented by a short.
            values=new short[size*pattern.centers.length];
            for(int k=0;k<pattern.centers.length;k++)for(int y=0;y<height;y++)for(int x=0;x<width;x++)
                values[k*size+y*width+x]=(short)difference(im.pixels[(top+y)*im.width+left+x],pattern.centers[k]);
        }
    }
    private static final class Variant{
        final Pattern pattern;final int[] paletteOffsets,radii;
        final int width,height,count;final int[] xs,ys,colors,values,edgeX,edgeY,edgeOtherX,edgeOtherY,anchors=new int[6];final long sum;final double variance;
        Variant(Pattern p,int width,int height,int mode,int frameWidth,int frameHeight){
            pattern=p;
            boolean smooth=mode==1;float phase=-.00001f;
            this.width=width;this.height=height;
            List<Integer> xx=new ArrayList<Integer>(),yy=new ArrayList<Integer>(),cc=new ArrayList<Integer>();
            for(int y=0;y<height;y++)for(int x=0;x<width;x++){
                float mappedX=(x+.5f)*p.image.width/width,mappedY=(y+.5f)*p.image.height/height;
                if(!smooth&&(Math.abs(mappedX-Math.round(mappedX))<.0001f||Math.abs(mappedY-Math.round(mappedY))<.0001f))continue;
                int sx=Math.min(p.image.width-1,(int)((x+.5f)*p.image.width/width+phase));
                int sy=Math.min(p.image.height-1,(int)((y+.5f)*p.image.height/height+phase));
                float fx=(x+.5f)*p.image.width/width-.5f,fy=(y+.5f)*p.image.height/height-.5f;
                if(smooth?coverage(p,fx,fy,p.image.width/(float)width,p.image.height/(float)height)>=.75f:p.mask[sy*p.image.width+sx]){xx.add(x);yy.add(y);cc.add(smooth?resample(p,fx,fy,p.image.width/(float)width,p.image.height/(float)height):p.image.pixels[sy*p.image.width+sx]);}
            }
            count=Math.min(80,xx.size());xs=new int[count];ys=new int[count];colors=new int[count];values=new int[count];long total=0,squared=0;
            for(int i=0;i<count;i++){int j=i*xx.size()/count;xs[i]=xx.get(j);ys[i]=yy.get(j);colors[i]=cc.get(j);values[i]=luma(colors[i]);total+=values[i];squared+=(long)values[i]*values[i];}
            boolean buy=p.name.startsWith("buy_");
            int roiWidth=(int)(frameWidth*(buy?.62f:.98f))-(int)(frameWidth*(buy?.25f:.535f));
            int roiHeight=(int)(frameHeight*(buy?.59f:.50f))-(int)(frameHeight*(buy?.29f:.225f));
            // Bound traversal may prefer bright samples. The exact scoring
            // arrays and their original prefix order remain unchanged.
            Integer[] order=new Integer[count];for(int i=0;i<count;i++)order[i]=i;java.util.Arrays.sort(order,new Comparator<Integer>(){public int compare(Integer a,Integer b){return Integer.compare(values[b],values[a]);}});
            paletteOffsets=new int[count];radii=new int[count];
            for(int i=0;i<count;i++){
                int j=order[i],nearest=0,min=999;
                for(int k=0;k<p.centers.length;k++){int error=difference(colors[j],p.centers[k]);if(error<min){nearest=k;min=error;}}
                radii[i]=min;paletteOffsets[i]=nearest*roiWidth*roiHeight+ys[j]*roiWidth+xs[j];
            }
            sum=total;variance=squared-total*(double)total/Math.max(1,count);
            List<Integer> ex=new ArrayList<Integer>(),ey=new ArrayList<Integer>(),ox=new ArrayList<Integer>(),oy=new ArrayList<Integer>();
            for(int i=0;i<xx.size();i++){
                int x=xx.get(i),y=yy.get(i),color=cc.get(i);boolean added=false;
                for(int distance=1;distance<=3&&!added;distance++)for(int axis=0;axis<4&&!added;axis++){
                    int nx=x+(axis==0?distance:axis==1?-distance:0),ny=y+(axis==2?distance:axis==3?-distance:0);
                    if(nx<0||ny<0||nx>=width||ny>=height)continue;
                    int sx=Math.max(0,Math.min(p.image.width-1,(int)((nx+.5f)*p.image.width/width-.00001f))),sy=Math.max(0,Math.min(p.image.height-1,(int)((ny+.5f)*p.image.height/height-.00001f)));
                    if(!p.mask[sy*p.image.width+sx]&&difference(color,p.image.pixels[sy*p.image.width+sx])>120){ex.add(x);ey.add(y);ox.add(nx);oy.add(ny);added=true;}
                }
            }
            int edges=Math.min(32,ex.size());edgeX=new int[edges];edgeY=new int[edges];edgeOtherX=new int[edges];edgeOtherY=new int[edges];
            for(int i=0;i<edges;i++){int j=i*ex.size()/edges;edgeX[i]=ex.get(j);edgeY[i]=ey.get(j);edgeOtherX[i]=ox.get(j);edgeOtherY[i]=oy.get(j);}
            for(int k=0;k<6;k++)anchors[k]=count==0?0:k*(count-1)/5;
            if(count>0){int strongest=0;for(int i=1;i<count;i++)if(values[i]>values[strongest])strongest=i;anchors[0]=strongest;}
        }
    }
    private static float coverage(Pattern p,float x,float y,float scaleX,float scaleY){
        float rx=Math.max(1,scaleX),ry=Math.max(1,scaleY),sum=0,total=0;
        for(int iy=Math.max(0,(int)Math.floor(y-ry));iy<=Math.min(p.image.height-1,(int)Math.ceil(y+ry));iy++)for(int ix=Math.max(0,(int)Math.floor(x-rx));ix<=Math.min(p.image.width-1,(int)Math.ceil(x+rx));ix++){
            float weight=Math.max(0,1-Math.abs(ix-x)/rx)*Math.max(0,1-Math.abs(iy-y)/ry);total+=weight;if(p.mask[iy*p.image.width+ix])sum+=weight;
        }
        return total==0?0:sum/total;
    }
    /** Triangle resampling expands its footprint on reduction, as image decoders do. */
    private static int resample(Pattern p,float x,float y,float scaleX,float scaleY){
        RgbImage im=p.image;
        float rx=Math.max(1,scaleX),ry=Math.max(1,scaleY),red=0,green=0,blue=0,total=0;
        for(int iy=Math.max(0,(int)Math.floor(y-ry));iy<=Math.min(im.height-1,(int)Math.ceil(y+ry));iy++)for(int ix=Math.max(0,(int)Math.floor(x-rx));ix<=Math.min(im.width-1,(int)Math.ceil(x+rx));ix++){
            float weight=Math.max(0,1-Math.abs(ix-x)/rx)*Math.max(0,1-Math.abs(iy-y)/ry);if(!p.mask[iy*im.width+ix])continue;int rgb=im.pixels[iy*im.width+ix];total+=weight;red+=(rgb>>16&255)*weight;green+=(rgb>>8&255)*weight;blue+=(rgb&255)*weight;
        }
        return 0xff000000|Math.round(red/total)<<16|Math.round(green/total)<<8|Math.round(blue/total);
    }
}

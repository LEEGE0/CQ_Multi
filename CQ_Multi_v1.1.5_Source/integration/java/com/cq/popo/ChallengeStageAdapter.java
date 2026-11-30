package com.cq.popo;

import com.cq.popo.core.Action;
import com.cq.popo.core.Observation;
import com.cq.popo.core.RgbImage;
import java.util.HashMap;
import java.util.Map;

/** Additional evidence for the three east-region choices; legacy routes are untouched. */
public final class ChallengeStageAdapter {
    private static final String ROUTE="eastChallengeRoute";
    private static final String[] NAMES={"첩첩산중","아수라장","능곡지변"};
    private final Map<String,Pattern> patterns=new HashMap<String,Pattern>();

    public ChallengeStageAdapter(Map<String,RgbImage> templates){
        for(String name:new String[]{"east_region_card","east_stage_title","east_stage1_name","east_stage2_name","east_stage3_name","prepare","prepare_on","boost_on","close"}){
            RgbImage image=templates.get(name);if(image!=null)patterns.put(name,new Pattern(image));
        }
    }

    public Observation refine(RgbImage image,Observation raw,int targetStage){
        if(targetStage<4||targetStage>6)return raw;
        if(image==null||raw==null||image.width<2||image.height<2)return raw;
        if(raw.screen!=Observation.Screen.CHALLENGE&&raw.screen!=Observation.Screen.STAGE&&raw.screen!=Observation.Screen.UNKNOWN&&raw.screen!=Observation.Screen.RECOVERY)return raw;
        // A body-popup close outranks the stage underneath it. The normal
        // region-screen X remains in the top-right corner in both layouts.
        if(raw.screen==Observation.Screen.RECOVERY){
            Observation.Point close=raw.p("close");
            if(close==null||close.x<image.width*.85f||close.y>image.height*60f/355f)return raw;
        }
        // Each probe owns its pixels. Both layouts map evidence back to the
        // original farm canvas before the unchanged Controller sees it.
        Observation wrongRegionClose=null;
        for(int mode=0;mode<2;mode++){
            int margin=mode==0?0:Math.round(image.width*105f/1170f);
            View view=new View(image,margin,image.width-margin);
            Match title=text(view.image,"east_stage_title",0,2,220,44);
            if(title!=null){
                Match[] rows={text(view.image,"east_stage1_name",100,88,400,139),text(view.image,"east_stage2_name",100,138,400,188),text(view.image,"east_stage3_name",100,185,400,239)};
                if(rows[0]!=null&&rows[1]!=null&&rows[2]!=null&&aligned(rows)){
                    Match prepare=color(view.image,"prepare_on",490,275,710,334,.90f);
                    if(prepare==null)prepare=color(view.image,"prepare",490,275,710,334,.90f);
                    if(prepare!=null){
                        Match popup=bodyClose(view.image);if(popup!=null)return popup(raw,view,popup);
                        Observation result=observation(raw,Observation.Screen.STAGE).flag(ROUTE);
                        int selected=0;
                        for(int i=0;i<3;i++){
                            result.at("stage"+(i+1),view.x(rows[i].cx()),view.y(rows[i].cy()));
                            if(yellow(view.image,rows[i].x+110,Math.round(rows[i].cy()))){result.flag("stage"+(i+1));selected++;}
                        }
                        if(selected>1)return observation(raw,Observation.Screen.UNKNOWN);
                        result.at("prepare",view.x(prepare.cx()),view.y(prepare.cy()));
                        // The toggle lies immediately left of this same-frame
                        // prepare label; both points use this probe's transform.
                        result.at("boost",view.x(prepare.cx()-110),view.y(prepare.cy()));
                        if(color(view.image,"boost_on",Math.round(prepare.cx()-132),Math.round(prepare.cy()-16),Math.round(prepare.cx()-80),Math.round(prepare.cy()+15),.93f)!=null)result.flag("boostOn");
                        return result;
                    }
                }
            }
            if(raw.screen==Observation.Screen.STAGE){Match close=color(view.image,"close",680,0,768,60,.92f);if(close!=null)wrongRegionClose=observation(raw,Observation.Screen.RECOVERY).flag(ROUTE).at("close",view.x(close.cx()),view.y(close.cy()));}
            Match card=text(view.image,"east_region_card",0,195,768,278);
            if(card!=null&&raw.screen!=Observation.Screen.STAGE){
                Match popup=bodyClose(view.image);if(popup!=null)return popup(raw,view,popup);
                return observation(raw,Observation.Screen.CHALLENGE).flag(ROUTE).at("judgement",view.x(card.cx()),view.y(card.cy()));
            }
        }
        // An old STAGE must never authorize preparing a different region.
        if(raw.screen==Observation.Screen.STAGE)return wrongRegionClose!=null?wrongRegionClose:observation(raw,Observation.Screen.UNKNOWN);
        // Preserve the original carousel-search behavior without its old card.
        if(raw.screen==Observation.Screen.CHALLENGE)return observation(raw,Observation.Screen.CHALLENGE).flag(ROUTE);
        return raw;
    }

    /** Includes verified wrong-region close actions in stage-setting freshness checks. */
    public static boolean stageSelection(Observation observation){
        return observation!=null&&(observation.screen==Observation.Screen.CHALLENGE||observation.screen==Observation.Screen.STAGE||observation.screen==Observation.Screen.RECOVERY&&observation.has(ROUTE));
    }

    public static Action relabel(Action action,Observation observation,int targetStage){
        if(targetStage<4||targetStage>6||action==null||observation==null||!observation.has(ROUTE))return action;
        if(observation.screen==Observation.Screen.CHALLENGE){
            if(action.kind==Action.Kind.SWIPE)return Action.swipe(action.x,action.y,action.x2,action.y2,"도전 목록에서 혼란한 동부 삼국 찾기");
            if(action.kind==Action.Kind.TAP&&"judgement".equals(action.target))return Action.tap(action.target,new Observation.Point(action.x,action.y),"도전 → 혼란한 동부 삼국 카드 선택");
        }
        if(observation.screen==Observation.Screen.STAGE&&action.kind==Action.Kind.TAP&&("stage"+(targetStage-3)).equals(action.target))
            return Action.tap(action.target,new Observation.Point(action.x,action.y),"STAGE 0"+(targetStage-3)+" "+NAMES[targetStage-4]+" 선택");
        return action;
    }

    private static Observation observation(Observation raw,Observation.Screen screen){Observation o=new Observation(screen);o.width=raw.width;o.height=raw.height;return o;}
    private static Observation popup(Observation raw,View view,Match close){return observation(raw,Observation.Screen.RECOVERY).flag(ROUTE).at("close",view.x(close.cx()),view.y(close.cy()));}
    private static boolean aligned(Match[] r){return Math.abs(r[0].x-r[1].x)<9&&Math.abs(r[1].x-r[2].x)<9&&r[1].cy()-r[0].cy()>43&&r[1].cy()-r[0].cy()<55&&r[2].cy()-r[1].cy()>43&&r[2].cy()-r[1].cy()<55;}
    private static boolean white(int c){int r=c>>16&255,g=c>>8&255,b=c&255;return r>165&&g>160&&b>130&&Math.max(r,Math.max(g,b))-Math.min(r,Math.min(g,b))<85;}
    // Resampling can darken a white stroke by ten levels; the original
    // foreground mask stays fixed while candidates receive this allowance.
    private static boolean present(int c){int r=c>>16&255,g=c>>8&255,b=c&255;return r>155&&g>150&&b>120&&Math.max(r,Math.max(g,b))-Math.min(r,Math.min(g,b))<85;}
    private static boolean present(int c,int relief){int r=c>>16&255,g=c>>8&255,b=c&255;return r>155-relief&&g>150-relief&&b>120-relief&&Math.max(r,Math.max(g,b))-Math.min(r,Math.min(g,b))<85;}
    private static boolean yellow(RgbImage im,int x,int y){int hits=0,count=0;for(int yy=Math.max(0,y-3);yy<=Math.min(im.height-1,y+3);yy++)for(int xx=Math.max(0,x-3);xx<=Math.min(im.width-1,x+3);xx++){int c=im.pixels[yy*im.width+xx],r=c>>16&255,g=c>>8&255,b=c&255;count++;if(r>150&&g>120&&b<115&&r>g*.9f)hits++;}return count>0&&hits>count*.7f;}

    private Match text(RgbImage im,String name,int left,int top,int right,int bottom){
        Pattern p=patterns.get(name);if(p==null||p.fg.length<12||p.bg.length<12)return null;
        boolean fitCard="east_region_card".equals(name),fitTitle="east_stage_title".equals(name),fitText=fitCard||fitTitle;Match[] seeds=fitText?new Match[3]:null;
        Match best=null;float score=name.endsWith("_name")?.80f:.84f;
        for(int y=top;y<=Math.min(im.height,bottom)-p.image.height;y++)for(int x=left;x<=Math.min(im.width,right)-p.image.width;x++){
            int quick=0;for(int i=0;i<24;i++){int at=p.fg[i*p.fg.length/24];if(present(im.pixels[(y+at/p.image.width)*im.width+x+at%p.image.width]))quick++;}if(quick<12)continue;
            int yes=0;for(int at:p.fg)if(present(im.pixels[(y+at/p.image.width)*im.width+x+at%p.image.width]))yes++;
            float foreground=yes/(float)p.fg.length;if(foreground<(fitCard?.68f:.78f))continue;
            int no=0;for(int at:p.bg)if(!present(im.pixels[(y+at/p.image.width)*im.width+x+at%p.image.width]))no++;
            float background=no/(float)p.bg.length,s=foreground*.6f+background*.4f;
            if(fitText&&background>.62f&&s>.73f)seed(seeds,new Match(x,y,p.image.width,p.image.height,s));
            if(foreground>=.78f&&background>.73f&&s>score&&(!fitCard||glyphsPresent(im,p,x,y,p.image.width,p.image.height,0,0))){score=s;best=new Match(x,y,p.image.width,p.image.height,s);}
        }
        return best!=null||!fitText?best:fitText(im,p,seeds,left,top,right,bottom);
    }
    // Small card and region-title text can shift strokes during resampling.
    // Fit bounded crops near strong fixed-size evidence; never scale the
    // frame or lower .84. Existing fixed-size acceptance stays unchanged;
    // fitted titles still require all three aligned rows and prepare above.
    private static void seed(Match[] seeds,Match candidate){
        for(int i=0;i<seeds.length;i++)if(seeds[i]!=null&&Math.abs(seeds[i].x-candidate.x)<8&&Math.abs(seeds[i].y-candidate.y)<5){if(candidate.score>seeds[i].score)seeds[i]=candidate;return;}
        int slot=0;for(int i=1;i<seeds.length;i++)if(seeds[slot]!=null&&(seeds[i]==null||seeds[i].score<seeds[slot].score))slot=i;
        if(seeds[slot]==null||candidate.score>seeds[slot].score)seeds[slot]=candidate;
    }
    private static Match fitText(RgbImage im,Pattern p,Match[] seeds,int left,int top,int right,int bottom){
        Match best=null;float score=.84f;
        for(Match seed:seeds)if(seed!=null)for(int h=p.image.height-1;h<=p.image.height+1;h++)for(int w=p.image.width-3;w<=p.image.width+3;w++)
        for(int y=seed.y-2;y<=seed.y+2;y++)for(int x=seed.x-2;x<=seed.x+2;x++){
            if(x<left||y<top||x+w>Math.min(im.width,right)||y+h>Math.min(im.height,bottom))continue;
            for(int phase=0;phase<=1;phase++)for(int relief=0;relief<=5;relief+=5){
                int quick=0;for(int i=0;i<24;i++)if(fittedPresent(im,p,p.fg[i*p.fg.length/24],x,y,w,h,relief,phase*.5f))quick++;if(quick<18)continue;
                int yes=0;for(int at:p.fg)if(fittedPresent(im,p,at,x,y,w,h,relief,phase*.5f))yes++;
                float foreground=yes/(float)p.fg.length;if(foreground<.82f)continue;
                int no=0;for(int at:p.bg)if(!fittedPresent(im,p,at,x,y,w,h,relief,phase*.5f))no++;
                float background=no/(float)p.bg.length,s=foreground*.6f+background*.4f;
                if(background<=.76f||s<=score||!glyphsPresent(im,p,x,y,w,h,relief,phase*.5f))continue;
                score=s;best=new Match(x,y,w,h,s);
            }
        }
        return best;
    }
    private static boolean glyphsPresent(RgbImage im,Pattern p,int x,int y,int w,int h,int relief,float phase){
        for(int[] glyph:p.glyphs){int hits=0;for(int at:glyph)if(fittedPresent(im,p,at,x,y,w,h,relief,phase))hits++;if(hits<glyph.length*.65f)return false;}return true;
    }
    private static boolean fittedPresent(RgbImage im,Pattern p,int at,int x,int y,int w,int h,int relief,float phase){
        float sx=x+(at%p.image.width+.5f)*w/p.image.width-.5f,sy=y+(at/p.image.width+.5f)*h/p.image.height-.5f+phase;
        int x0=Math.max(x,Math.min(x+w-1,(int)Math.floor(sx))),x1=Math.min(x+w-1,x0+1),y0=Math.max(y,Math.min(y+h-1,(int)Math.floor(sy))),y1=Math.min(y+h-1,y0+1);
        float fx=Math.max(0,sx-x0),fy=Math.max(0,sy-y0);int c=0;
        for(int shift=0;shift<=16;shift+=8){float a=(im.pixels[y0*im.width+x0]>>shift&255)*(1-fx)+(im.pixels[y0*im.width+x1]>>shift&255)*fx,b=(im.pixels[y1*im.width+x0]>>shift&255)*(1-fx)+(im.pixels[y1*im.width+x1]>>shift&255)*fx;c|=Math.round(a*(1-fy)+b*fy)<<shift;}
        return present(c,relief);
    }
    // The original core may identify its legacy card before looking for close.
    // Only a strict same-frame RGB close can outrank newly verified east evidence.
    // Sparse bright-stroke checks make this full-body probe cheap on normal cards.
    private Match bodyClose(RgbImage im){
        Pattern p=patterns.get("close");if(p==null||p.bright.length<12)return null;
        int w=p.image.width,h=p.image.height,quickLimit=Math.round(12*765*.04f),limit=Math.round(w*h*765*.04f);Match best=null;float score=.96f;
        for(int y=0;y<=im.height-h;y++)for(int x=0;x<=im.width-w;x++){
            if(x+w/2f>=im.width*.85f&&y+h/2f<=60)continue;
            int difference=0;for(int i=0;i<12;i++){int at=p.bright[i*p.bright.length/12];difference+=difference(im.pixels[(y+at/w)*im.width+x+at%w],p.image.pixels[at]);if(difference>quickLimit)break;}if(difference>quickLimit)continue;
            difference=0;for(int j=0;j<h&&difference<=limit;j++)for(int i=0;i<w;i++){difference+=difference(im.pixels[(y+j)*im.width+x+i],p.image.pixels[j*w+i]);if(difference>limit)break;}
            float s=1-difference/(w*h*765f);if(s>score){score=s;best=new Match(x,y,w,h,s);if(difference==0)return best;}
        }
        return best;
    }
    private static int difference(int a,int b){return Math.abs((a>>16&255)-(b>>16&255))+Math.abs((a>>8&255)-(b>>8&255))+Math.abs((a&255)-(b&255));}
    private Match color(RgbImage im,String name,int left,int top,int right,int bottom,float threshold){
        Pattern p=patterns.get(name);if(p==null)return null;Match best=null;float score=threshold;
        int w=p.image.width,h=p.image.height;
        for(int y=Math.max(0,top);y<=Math.min(im.height,bottom)-h;y++)for(int x=Math.max(0,left);x<=Math.min(im.width,right)-w;x++){
            int difference=0;for(int j=0;j<h;j++)for(int i=0;i<w;i++){int a=im.pixels[(y+j)*im.width+x+i],b=p.image.pixels[j*w+i];difference+=Math.abs((a>>16&255)-(b>>16&255))+Math.abs((a>>8&255)-(b>>8&255))+Math.abs((a&255)-(b&255));}
            float s=1-difference/(w*h*765f);if(s>score){score=s;best=new Match(x,y,w,h,s);}
        }
        return best;
    }
    private static final class Match {final int x,y,w,h;final float score;Match(int x,int y,int w,int h,float s){this.x=x;this.y=y;this.w=w;this.h=h;score=s;}float cx(){return x+w/2f;}float cy(){return y+h/2f;}}
    private static final class Pattern {
        final RgbImage image;final int[] fg,bg,bright;final int[][] glyphs;
        Pattern(RgbImage image){this.image=image;boolean[] mask=new boolean[image.pixels.length];int positives=0,negatives=0;for(int i=0;i<mask.length;i++)if(mask[i]=white(image.pixels[i]))positives++;
            boolean[] negative=new boolean[mask.length];for(int y=0;y<image.height;y++)for(int x=0;x<image.width;x++)if(!mask[y*image.width+x]){for(int dy=-1;dy<=1;dy++)for(int dx=-1;dx<=1;dx++){int xx=x+dx,yy=y+dy;if(xx>=0&&xx<image.width&&yy>=0&&yy<image.height&&mask[yy*image.width+xx])negative[y*image.width+x]=true;}if(negative[y*image.width+x])negatives++;}
            fg=sample(mask,positives);bg=sample(negative,negatives);
            boolean[] light=new boolean[mask.length];int countLight=0;for(int i=0;i<light.length;i++){int c=image.pixels[i];if(light[i]=Math.max(c>>16&255,Math.max(c>>8&255,c&255))>160)countLight++;}bright=sample(light,countLight);
            java.util.ArrayList<int[]> runs=new java.util.ArrayList<int[]>();int start=-1;
            for(int x=0;x<=image.width;x++){boolean occupied=false;if(x<image.width)for(int y=0;y<image.height;y++)if(mask[y*image.width+x]){occupied=true;break;}
                if(occupied&&start<0)start=x;if(!occupied&&start>=0){int count=0;for(int y=0;y<image.height;y++)for(int xx=start;xx<x;xx++)if(mask[y*image.width+xx])count++;int[] glyph=new int[count];int n=0;for(int y=0;y<image.height;y++)for(int xx=start;xx<x;xx++)if(mask[y*image.width+xx])glyph[n++]=y*image.width+xx;if(count>=8)runs.add(glyph);start=-1;}}
            glyphs=runs.toArray(new int[runs.size()][]);
        }
        private static int[] sample(boolean[] mask,int count){int[] result=new int[Math.min(384,count)];if(result.length==0)return result;int n=0,k=0;for(int i=0;i<mask.length;i++)if(mask[i]){if(n*result.length/count==k){result[k++]=i;if(k==result.length)break;}n++;}return result;}
    }
    private static final class View {
        final RgbImage image;final float left,width,sourceHeight;
        View(RgbImage source,int left,int right){this.left=left;width=right-left;sourceHeight=source.height;int[] pixels=new int[768*355];for(int y=0;y<355;y++)for(int x=0;x<768;x++){
            float sx=left+(x+.5f)*width/768f-.5f,sy=(y+.5f)*source.height/355f-.5f;
            int x0=Math.max(left,Math.min(right-1,(int)Math.floor(sx))),x1=Math.min(right-1,x0+1),y0=Math.max(0,Math.min(source.height-1,(int)Math.floor(sy))),y1=Math.min(source.height-1,y0+1);float fx=Math.max(0,sx-x0),fy=Math.max(0,sy-y0);int color=0xff000000;
            for(int shift=0;shift<=16;shift+=8){float a=(source.pixels[y0*source.width+x0]>>shift&255)*(1-fx)+(source.pixels[y0*source.width+x1]>>shift&255)*fx,b=(source.pixels[y1*source.width+x0]>>shift&255)*(1-fx)+(source.pixels[y1*source.width+x1]>>shift&255)*fx;color|=Math.round(a*(1-fy)+b*fy)<<shift;}pixels[y*768+x]=color;
        }image=new RgbImage(768,355,pixels);}
        float x(float x){return left+x*width/768f;}float y(float y){return y*sourceHeight/355f;}
    }
}

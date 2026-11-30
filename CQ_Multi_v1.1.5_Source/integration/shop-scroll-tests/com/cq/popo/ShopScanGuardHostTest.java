package com.cq.popo;

import android.graphics.Bitmap;
import android.graphics.Path;
import android.os.SystemClock;
import com.cq.popo.core.*;
import java.awt.image.BufferedImage;
import java.io.File;
import javax.imageio.ImageIO;

/**
 * Merchant visits must end. Production PopoService + original APK Controller,
 * actual merchant photograph, synthetic animation/translation of its cards.
 * Android transport is doubled; this does not prove live device scrolling.
 */
public final class ShopScanGuardHostTest {
    static int assertions;
    static void check(boolean ok,String message){assertions++;if(!ok)throw new AssertionError(message);}
    static BufferedImage base()throws Exception{return ImageIO.read(new File(MultiFarmHostTest.root,"integration/duel-protection-tests/fixtures/merchant-v105.png"));}
    static BufferedImage copy(BufferedImage im){BufferedImage c=new BufferedImage(im.getWidth(),im.getHeight(),BufferedImage.TYPE_INT_ARGB);c.getGraphics().drawImage(im,0,0,null);return c;}
    /** Pulsing glow around each card icon, reaching into the original rail band. */
    static BufferedImage animated(BufferedImage source,int phase){
        BufferedImage im=copy(source);int[] cx={605,765,928};int cy=205,r=68;
        int delta=(int)Math.round(40*Math.sin(phase*1.9));
        for(int c:cx)for(int y=cy-r;y<=cy+r;y++)for(int x=c-r;x<=c+r;x++){
            if((x-c)*(x-c)+(y-cy)*(y-cy)>r*r)continue;
            int rgb=im.getRGB(x,y);int rr=clamp(((rgb>>16)&255)+delta),gg=clamp(((rgb>>8)&255)+delta),bb=clamp((rgb&255)+delta);
            im.setRGB(x,y,0xff000000|rr<<16|gg<<8|bb);
        }
        return im;
    }
    static int clamp(int v){return Math.max(0,Math.min(255,v));}
    /** Cards translated by dx canonical pixels inside the list viewport. */
    static BufferedImage translated(BufferedImage source,int dx){
        BufferedImage im=copy(source);int left=528,right=1020,top=114,bottom=335;int[] src=source.getRGB(left,top,right-left,bottom-top,null,0,right-left);
        for(int y=top;y<bottom;y++)for(int x=left;x<right;x++){
            int from=x-left+dx;int w=right-left;from=((from%w)+w)%w;
            im.setRGB(x,y,src[(y-top)*w+from]);
        }
        return im;
    }
    static PopoService.FrameRequest last;
    static Observation inspect(PopoService p,BufferedImage im)throws Exception{
        SystemClock.now=Math.max(SystemClock.now,p.dueAt());
        PopoService.FrameRequest r=p.frameRequest();Bitmap b=new Bitmap(im);Observation o=p.inspect(r,b,b,SystemClock.now);last=r;return o;
    }
    static ShopScanGuard.Sample sample(PopoService p,BufferedImage im)throws Exception{
        Observation o=inspect(p,im);check(o.screen==Observation.Screen.SHOP,"merchant fixture stays SHOP");
        check(last.shopSample!=null,"production inspect samples SHOP cards");return (ShopScanGuard.Sample)last.shopSample;
    }
    static Controller core(PopoService p)throws Exception{return (Controller)MultiFarmHostTest.field(PopoService.class,"controller").get(p);}

    /** Card animation is not movement; real translation is. */
    static void detector()throws Exception{
        MultiFarmHostTest.reset();MultiService host=new MultiService();PopoService p=MultiFarmHostTest.pane(host,1);
        BufferedImage base=base();
        ShopScanGuard.Sample still=sample(p,base);
        for(int phase=1;phase<6;phase++){
            ShopScanGuard.Sample glow=sample(p,animated(base,phase));
            check(still.stationary(glow),"pulsing card glow phase "+phase+" is stationary, error="+still.error(glow,0));
            for(int dx:new int[]{40,90,150,213,320}){
                check(!still.stationary(sample(p,translated(animated(base,phase),dx))),"forward translation "+dx+" with glow is movement");
                check(!still.stationary(sample(p,translated(animated(base,phase),-dx))),"reverse translation "+dx+" with glow is movement");
            }
        }
        // Evidence that the original strict rail test fails on the same glow.
        RgbImage a=farm(base),b=farm(animated(base,1));
        java.lang.reflect.Method rail=Recognizer.class.getMethod("railPixels",RgbImage.class);int[] ra=(int[])rail.invoke(null,shift(a)),rb=(int[])rail.invoke(null,shift(b));int changed=0;long sum=0;
        for(int i=0;i<ra.length;i++){int d=Math.abs(ra[i]-rb[i]);sum+=d;if(d>18)changed++;}
        check(changed>=.025*ra.length||sum>=3L*ra.length,"glow alone defeats the original rail comparison changed="+changed+"/"+ra.length);
    }
    static RgbImage farm(BufferedImage im){
        int w=Math.round(1170f*354.5f/540f),h=355;BufferedImage s=new BufferedImage(w,h,BufferedImage.TYPE_INT_ARGB);
        java.awt.Graphics2D g=s.createGraphics();g.setRenderingHint(java.awt.RenderingHints.KEY_INTERPOLATION,java.awt.RenderingHints.VALUE_INTERPOLATION_BILINEAR);g.drawImage(im,0,0,w,h,null);g.dispose();
        return new RgbImage(w,h,s.getRGB(0,0,w,h,null,0,w));
    }
    static RgbImage shift(RgbImage image){
        int offset=Math.round(image.width*105f/1170f);int[] t=new int[image.pixels.length];java.util.Arrays.fill(t,0xff000000);
        for(int y=0;y<image.height;y++)System.arraycopy(image.pixels,y*image.width,t,y*image.width+offset,image.width-offset);
        return new RgbImage(image.width,image.height,t);
    }

    interface Frames {BufferedImage at(int frame)throws Exception;}
    /** Runs one pane until the core closes the merchant; returns frames used, or -1. */
    static int visit(PopoService p,MultiService host,Frames frames,int limit,boolean cancelSwipes)throws Exception{
        for(int frame=0;frame<limit;frame++){
            Observation o=inspect(p,frames.at(frame));check(o.screen==Observation.Screen.SHOP,"visit frame stays SHOP");
            p.frameReady(last,o);Object item=MultiFarmHostTest.pending.get(p);
            if(item==null){check(host.traces.get(host.traces.size()-1).contains("guard virtual-swipe"),"only a bounded virtual swipe skips dispatch");SystemClock.now+=400;continue;}
            Action a=MultiFarmHostTest.action(item);
            if("close".equals(a.target))return frame;
            int index=host.broker.queued.size();MultiFarmHostTest.run(item);check(host.broker.queued.size()==index+1,"merchant action submits");
            if(cancelSwipes&&a.kind==Action.Kind.SWIPE){host.broker.queued.get(index).callback.onCancelled(host.broker.queued.get(index).gesture);SystemClock.now+=400;}
            else check(host.broker.deliver(index),"merchant action delivers");
        }
        return -1;
    }
    static boolean traced(MultiService host,String text){for(String t:host.traces)if(t.contains(text))return true;return false;}

    static void animatedCatalogCloses()throws Exception{
        MultiFarmHostTest.reset();MultiService host=new MultiService();PopoService p=MultiFarmHostTest.pane(host,1);BufferedImage base=base();
        int used=visit(p,host,f->animated(base,f+1),12,false);
        check(used>=0&&used<=6,"animated static catalog closes through original reset+scan, frames="+used);
        check(traced(host,"guard rail=stationary"),"guard supplied stationary rails");
        check(!traced(host,"forced="),"normal animated visit needs no forced bound");
        check(core(p).waitingForTimer(),"core enters its timer wait after close");
    }
    static void retryUsesFullSwipe()throws Exception{
        MultiFarmHostTest.reset();MultiService host=new MultiService();PopoService p=MultiFarmHostTest.pane(host,2);BufferedImage base=base();
        float shortest=Float.MAX_VALUE;
        for(int frame=0;frame<6;frame++){
            Observation o=inspect(p,base);p.frameReady(last,o);Object item=MultiFarmHostTest.pending.get(p);Action a=MultiFarmHostTest.action(item);
            if(a.kind==Action.Kind.SWIPE)shortest=Math.min(shortest,Math.abs(a.x2-a.x));
            int index=host.broker.queued.size();MultiFarmHostTest.run(item);check(host.broker.deliver(index),"delivers");
            if("close".equals(a.target))break;
        }
        check(shortest>=355*.39f,"retry swipes keep full length shortest="+shortest);
        check(traced(host,"retry=full-lane"),"core short retry replaced");
    }
    static void endlessMovementIsBounded()throws Exception{
        MultiFarmHostTest.reset();MultiService host=new MultiService();PopoService p=MultiFarmHostTest.pane(host,1);BufferedImage base=base();
        int used=visit(p,host,f->translated(base,(f%2)*150),60,false);
        check(used>0,"a catalog that always appears to move still closes, frames="+used);
        check(traced(host,"forced=reset-swipes")&&traced(host,"forced=scan-swipes"),"reset and scan bounds both applied");
        check(core(p).waitingForTimer(),"bounded visit ends in the core timer wait");
    }
    static void cancelledSwipesAreBounded()throws Exception{
        MultiFarmHostTest.reset();MultiService host=new MultiService();PopoService p=MultiFarmHostTest.pane(host,1);BufferedImage base=base();
        int used=visit(p,host,f->base,20,true);
        check(used>0&&used<=ShopScanGuard.MAX_CANCELLED_SWIPES+4,"blocked swipes cannot hold the merchant open, frames="+used);
        check(traced(host,"forced=cancelled-swipes"),"cancelled-swipe bound applied");
    }
    static void visitTimeIsBounded()throws Exception{
        MultiFarmHostTest.reset();MultiService host=new MultiService();PopoService p=MultiFarmHostTest.pane(host,1);BufferedImage base=base();
        long start=SystemClock.now;
        int used=visit(p,host,f->{SystemClock.now=Math.max(SystemClock.now,start+(f>=4?ShopScanGuard.MAX_VISIT_MS:0));return translated(base,(f%2)*150);},20,false);
        check(used>0,"visit time bound closes the merchant, frames="+used);
        check(traced(host,"forced=visit-time"),"time bound applied");
    }
    static void unknownFramesCloseMerchant()throws Exception{
        MultiFarmHostTest.reset();MultiService host=new MultiService();PopoService p=MultiFarmHostTest.pane(host,1);BufferedImage base=base();
        Observation shop=inspect(p,base);p.frameReady(last,shop);int index=host.broker.queued.size();MultiFarmHostTest.run(MultiFarmHostTest.pending.get(p));check(host.broker.deliver(index),"first merchant swipe");
        Action close=null;long began=SystemClock.now;
        for(int i=0;i<60&&close==null;i++){
            SystemClock.now=Math.max(SystemClock.now,p.dueAt())+500;
            Observation unknown=new Observation(Observation.Screen.UNKNOWN);unknown.width=768;unknown.height=355;
            p.frameReady(MultiFarmHostTest.request(p,0),unknown);Object item=MultiFarmHostTest.pending.get(p);
            if(item!=null)close=MultiFarmHostTest.action(item);
        }
        check(close!=null&&"close".equals(close.target),"unreadable merchant frames end with the merchant X");
        check(SystemClock.now-began>=ShopScanGuard.UNKNOWN_CLOSE_MS,"X is not pressed before the unknown timeout");
        index=host.broker.queued.size();MultiFarmHostTest.run(MultiFarmHostTest.pending.get(p));check(host.broker.queued.size()==index+1,"X submits");
        Path path=host.broker.queued.get(index).gesture.getStroke(0).getPath();float x=path.points.get(0)[0],y=path.points.get(0)[1];
        check(x>980&&x<1050&&y>45&&y<100,"X tap lands on the merchant close button x="+x+" y="+y);
        // Unknown frames outside a merchant visit are untouched.
        MultiFarmHostTest.reset();MultiService other=new MultiService();PopoService q=MultiFarmHostTest.pane(other,1);
        for(int i=0;i<60;i++){
            SystemClock.now=Math.max(SystemClock.now,q.dueAt())+500;Observation unknown=new Observation(Observation.Screen.UNKNOWN);unknown.width=768;unknown.height=355;
            q.frameReady(MultiFarmHostTest.request(q,0),unknown);check(MultiFarmHostTest.pending.get(q)==null,"no merchant visit, no blind X tap");
        }
    }
    static Action waitAction(){return Action.waitFor("wait");}
    /** A merchant closed by its X behind the core is closed by the core on reopen. */
    static void reopenedMerchantIsBounded()throws Exception{
        ShopScanGuard guard=new ShopScanGuard();Controller core=new Controller();long t=1000;
        Observation shop=new Observation(Observation.Screen.SHOP).at("close",738,47);shop.width=768;shop.height=355;
        guard.beforeCore(core,shop,null,true,69,t);check(guard.visiting()&&!guard.forced(),"merchant visit starts unbounded");
        Action close=null;
        for(int i=0;i<30&&close==null;i++){
            t+=1000;Observation unknown=new Observation(Observation.Screen.UNKNOWN);unknown.width=768;unknown.height=355;
            guard.beforeCore(core,unknown,null,false,0,t);Action a=guard.afterCore(unknown,waitAction(),t);
            if(a.kind==Action.Kind.TAP)close=a;
        }
        check(close!=null&&guard.canonicalTap(close),"unknown frames close the merchant");
        check(Math.abs(close.x-(738-69)*1170f/768)<1&&Math.abs(close.y-47*540f/355)<1,"X uses the last recognized merchant close point");
        Observation town=new Observation(Observation.Screen.TOWN);town.width=768;town.height=355;
        guard.beforeCore(core,town,null,false,0,t+1000);check(!guard.visiting(),"town ends the visit");
        guard.beforeCore(core,shop,null,false,69,t+5000);check(guard.visiting()&&guard.forced(),"reopened merchant visit is bounded until the core closes it");
        guard.reset();guard.beforeCore(core,shop,null,false,69,t+9000);check(!guard.forced(),"run restart clears the bound");
    }
    public static void main(String[] args)throws Exception{
        MultiFarmHostTest.root=new File(args[0]);File dir=new File(MultiFarmHostTest.root,"app/assets/templates");
        for(String name:java.nio.file.Files.readAllLines(new File(dir,"catalog.txt").toPath())){name=name.trim();if(!name.isEmpty()&&!name.startsWith("#"))MultiFarmHostTest.templates.put(name,MultiFarmHostTest.rgb(new File(dir,name+".png")));}
        check(Controller.class.getProtectionDomain().getCodeSource().getLocation().toString().endsWith("/v105-core-original.jar"),"actual original APK Controller is executed");
        detector();
        animatedCatalogCloses();
        retryUsesFullSwipe();
        endlessMovementIsBounded();
        cancelledSwipesAreBounded();
        visitTimeIsBounded();
        unknownFramesCloseMerchant();
        reopenedMerchantIsBounded();
        System.out.println("PASS ShopScanGuardHostTest "+assertions+" checks; production PopoService + original APK Controller; merchant visits end under animation, endless movement, blocked swipes, time and unreadable frames");
    }
}

package com.cq.popo;

import android.accessibilityservice.GestureDescription;
import android.graphics.Bitmap;
import android.graphics.Path;
import android.graphics.Rect;
import android.os.Handler;
import android.os.SystemClock;
import com.cq.duel.core.*;
import com.cq.popo.core.*;
import java.awt.image.BufferedImage;
import java.io.File;
import java.lang.reflect.*;
import java.nio.file.Files;
import java.util.*;
import javax.imageio.ImageIO;

/** Production PopoService, its actual PendingFarm, unchanged APK core, and real arena vision. */
public final class MultiFarmHostTest {
    static int assertions;static File root;static Map<String,RgbImage> templates=new HashMap<>();
    static final Field pending=field(PopoService.class,"pendingFarm");
    static Field field(Class<?> type,String name){try{Field f=type.getDeclaredField(name);f.setAccessible(true);return f;}catch(Exception e){throw new AssertionError(e);}}
    static void check(boolean ok,String message){assertions++;if(!ok)throw new AssertionError(message);}
    static void near(float actual,float expected,String message){check(Math.abs(actual-expected)<=2.01f,message+" actual="+actual+" expected="+expected);}
    static RgbImage rgb(File file)throws Exception{BufferedImage image=ImageIO.read(file);int w=image.getWidth(),h=image.getHeight();return new RgbImage(w,h,image.getRGB(0,0,w,h,null,0,w));}
    static void reset(){Handler.reset();SystemClock.now=10000;}
    static PopoService pane(MultiService host,int slot)throws Exception{
        PopoService pane=new PopoService(host,slot);
        pane.bind(new GameWindowPolicy.Candidate(GameWindowPolicy.CQ_PACKAGE,slot,slot==1?0:1100,0,slot==1?960:2060,540,1));
        pane.updateOcclusion(new PaneOcclusion());pane.templates(templates);pane.startRun();return pane;
    }
    static PopoService.FrameRequest request(PopoService pane,float offset){PopoService.FrameRequest request=pane.frameRequest();request.capturedAt=SystemClock.now;request.farmOffsetX=offset;return request;}
    static Action tap(String name,float x,float y)throws Exception{return (Action)Action.class.getMethod("tap",String.class,Observation.Point.class,String.class).invoke(null,name,new Observation.Point(x,y),"test");}
    static Object queue(PopoService pane,Action action,String screen,float offset,long time)throws Exception{
        Class<?> cls=Class.forName("com.cq.popo.PopoService$PendingFarm");
        Constructor<?> constructor=cls.getDeclaredConstructor(PopoService.class,int.class,Action.class,float.class,float.class,long.class,String.class,float.class);constructor.setAccessible(true);
        Object item=constructor.newInstance(pane,PopoService.access$5(pane).token(),action,768f,355f,time,screen,offset);pending.set(pane,item);return item;
    }
    static Action action(Object item)throws Exception{return (Action)field(item.getClass(),"action").get(item);}
    static void run(Object item){((Runnable)item).run();}
    static void finish(Object item,boolean delivered,boolean rollback)throws Exception{Method finish=item.getClass().getDeclaredMethod("finish",boolean.class,boolean.class);finish.setAccessible(true);finish.invoke(item,delivered,rollback);}
    static Path path(MultiService host,int index){return host.broker.queued.get(index).gesture.getStroke(0).getPath();}
    static void verifyPath(Path path,Action action,float offset,String context){
        near(path.points.get(0)[0],(action.x-offset)*1170/768,context+" x inverse translation");
        near(path.points.get(0)[1],action.y*540/355,context+" y scaling");
        if(action.kind==Action.Kind.SWIPE){check(path.points.size()==2,context+" keeps swipe endpoint");near(path.points.get(1)[0],(action.x2-offset)*1170/768,context+" x2 inverse translation");near(path.points.get(1)[1],action.y2*540/355,context+" y2 scaling");
            near(path.points.get(1)[0]-path.points.get(0)[0],(action.x2-action.x)*1170/768,context+" same jitter preserves rail length");}
    }
    static void repeatCountDragCoordinatesStayOnRail()throws Exception{
        for(int jitterX=0;jitterX<5;jitterX++)for(int jitterY=0;jitterY<5;jitterY++){
            reset();MultiService host=new MultiService();PopoService pane=pane(host,1);
            final int[] choices={jitterX,jitterY};
            field(PopoService.class,"entropy").set(pane,new Random(){
                int index;
                @Override public int nextInt(int bound){return choices[index++%choices.length]%bound;}
            });
            float endX=530f,railY=150f;
            Action drag=(Action)Action.class.getMethod("swipe",float.class,float.class,float.class,float.class,String.class)
                    .invoke(null,endX-.31f*768,railY,endX,railY,"위임 횟수 늘리기 · 드래그 완료 확인");
            Object item=queue(pane,drag,"DELEGATE",0,SystemClock.now);run(item);
            check(host.broker.queued.size()==1,"repeat-count drag submits for jitter "+jitterX+","+jitterY);
            Path physical=path(host,0);check(physical.points.size()==2,"repeat-count drag retains both path endpoints");
            float[][] endpoints={{drag.x*1170/768,drag.y*540/355},{drag.x2*1170/768,drag.y2*540/355}};
            for(int endpoint=0;endpoint<2;endpoint++){
                check(Math.abs(physical.points.get(endpoint)[0]-endpoints[endpoint][0])<=.001f,
                        "repeat-count x endpoint "+endpoint+" must stay on its intended rail for jitter "+jitterX+","+jitterY+
                        " actual="+physical.points.get(endpoint)[0]+" expected="+endpoints[endpoint][0]);
                check(Math.abs(physical.points.get(endpoint)[1]-endpoints[endpoint][1])<=.001f,
                        "repeat-count y endpoint "+endpoint+" must stay on its intended rail for jitter "+jitterX+","+jitterY);
            }
            check(host.broker.deliver(0),"repeat-count drag retains current dispatch guard");
        }
    }
    static void cancelledRepeatCountDragRetriesBeforeStartingWithPartialCount()throws Exception{
        reset();MultiService host=new MultiService();PopoService pane=pane(host,1);
        // Synthetic trusted recognition isolates actual host delivery and the
        // original Controller from image matching; maximum remains unselected.
        Observation delegate=new Observation(Observation.Screen.DELEGATE).flag("merchantOn").flag("boostOn")
                .at("max",486,144.5f).at("merchantCheck",292,211.5f).at("boostCheck",312,252).at("start",424,309.5f);
        delegate.width=768;delegate.height=355;
        pane.frameReady(request(pane,0),delegate);Object first=pending.get(pane);
        check(first!=null&&action(first).kind==Action.Kind.SWIPE,"configured synthetic DELEGATE queues its first repeat-count drag");
        run(first);check(host.broker.accept(0),"first repeat-count drag is physically accepted");
        host.broker.queued.get(0).callback.onCancelled(host.broker.queued.get(0).gesture);
        check(pending.get(pane)==null,"physical cancellation releases the first drag");
        SystemClock.now=pane.dueAt();
        pane.frameReady(request(pane,0),delegate);Object retry=pending.get(pane);
        check(retry!=null&&action(retry).kind==Action.Kind.SWIPE,"cancelled repeat-count drag retries instead of sending START");
        check(retry!=first,"retry retains separate delivery ownership");
        Action retried=action(retry);run(retry);
        check(host.broker.deliver(1),"retry completes through the actual PendingFarm callback");
        check(pending.get(pane)==null,"completed retry releases its host ownership");
        SystemClock.now+=retried.delay;
        check(!delegate.has("maxOn"),"synthetic observation still represents a partial repeat count");
        pane.frameReady(request(pane,0),delegate);Object start=pending.get(pane);
        check(start!=null&&action(start).kind==Action.Kind.TAP&&action(start).target.equals("start"),
                "one completed repeat-count drag allows START with the current partial count");
    }
    static void actualShop()throws Exception{
        reset();MultiService host=new MultiService();PopoService left=pane(host,1),right=pane(host,2);
        Bitmap merchant=new Bitmap(ImageIO.read(new File(root,"integration/duel-protection-tests/fixtures/merchant-v105.png")));
        boolean[] closed={false,false};boolean originalTiming=true;
        for(int frame=0;frame<6;frame++)for(PopoService pane:new PopoService[]{left,right}){
            if(closed[pane.slot-1])continue;
            SystemClock.now=Math.max(SystemClock.now,pane.dueAt());
            PopoService.FrameRequest request=pane.frameRequest();Observation observation=pane.inspect(request,merchant,merchant,SystemClock.now);
            check(observation.screen==Observation.Screen.SHOP,"production inspect translates actual merchant to SHOP");check(request.farmOffsetX==69,"production request owns its 69px translation");
            pane.frameReady(request,observation);Object item=pending.get(pane);check(item!=null,"actual Controller queues merchant rail or close");
            Action action=action(item);closed[pane.slot-1]="close".equals(action.target);int index=host.broker.queued.size();run(item);check(host.broker.queued.size()==index+1,"actual PendingFarm submits merchant input");
            if(frame==0)verifyPath(path(host,index),action,69,"actual SHOP pane "+pane.slot+" frame "+frame);
            originalTiming&=host.broker.queued.get(index).gesture.getStroke(0).getDuration()==action.duration;
            check(host.broker.deliver(index),"fresh merchant input passes guard");
            originalTiming&=pane.dueAt()==SystemClock.now+Math.max(100,action.delay);
            check(pane.tickets()==0&&pane.keys()==0,"rail and close cannot manufacture purchases");
        }
        check(closed[0]&&closed[1],"v1.1.1 compatibility: both panes must close a stable actual catalog within six fresh delivered frames");
        check(originalTiming,"merchant gesture and callback retain original Controller duration and settle delay");
        check(left.running()&&right.running()&&((Controller)field(PopoService.class,"controller").get(left)).waitingForTimer()&&((Controller)field(PopoService.class,"controller").get(right)).waitingForTimer(),"completed merchant scans preserve running timer wait in both panes");
        check(host.saved.get("state-slot1").getInt("duel_enabled",0)==0,"merchant handling does not opt in duel");
    }
    static Bitmap availableMerchant(String type)throws Exception{
        // Synthetic available icon on a real merchant photo. No BUY image or
        // Android gesture outcome is inferred from these controlled pixels.
        BufferedImage canvas=ImageIO.read(new File(root,"integration/shop-viewport-tests/fixtures/merchant-bilinear.png"));
        RgbImage icon=templates.get(type+"_icon");
        canvas.setRGB(407-icon.width/2,140-icon.height/2,icon.width,icon.height,icon.pixels,0,icon.width);
        return new Bitmap(canvas);
    }
    static void availableProductsFromImagesBothPanes()throws Exception{
        reset();MultiService host=new MultiService();PopoService left=pane(host,1),right=pane(host,2);
        for(PopoService pane:new PopoService[]{left,right}){
            int leftTickets=left.tickets(),leftKeys=left.keys(),rightTickets=right.tickets(),rightKeys=right.keys();
            String type=pane.slot==1?"ticket":"key";Bitmap image=availableMerchant(type);boolean selected=false;
            for(int frame=0;frame<3&&!selected;frame++){
                SystemClock.now=Math.max(SystemClock.now,pane.dueAt());PopoService.FrameRequest request=pane.frameRequest();Observation shop=pane.inspect(request,image,image,SystemClock.now);
                check(shop.screen==Observation.Screen.SHOP&&shop.products.size()==1&&type.equals(shop.products.get(0).type),"production pixels retain available "+type+" in pane "+pane.slot);
                pane.frameReady(request,shop);Object item=pending.get(pane);check(item!=null,"available card remains actionable");Action action=action(item);selected=type.equals(action.target);
                check(selected||action.kind==Action.Kind.SWIPE,"available item uses only the original initial reset before selection");
                int index=host.broker.queued.size();run(item);check(host.broker.deliver(index),"available card action completes through production PendingFarm");
            }
            check(selected,"v1.1.1 compatibility: available "+type+" must be selected after two original reset swipes without away/return proof");
            check(left.tickets()==leftTickets&&left.keys()==leftKeys&&right.tickets()==rightTickets&&right.keys()==rightKeys,"product selection preserves both panes' existing purchase counters");
            Observation buy=new Observation(Observation.Screen.BUY).at("close",669,47).at("price",550,300).item(type);buy.width=768;buy.height=355;
            SystemClock.now=pane.dueAt();transact(pane,buy,0,"TAP","price",false);
            check(pane.tickets()==0&&pane.keys()==0,"cancelled price cannot count a purchase");
            SystemClock.now=pane.dueAt();transact(pane,buy,0,"TAP","price",true);SystemClock.now=pane.dueAt();transact(pane,buy,0,"TAP","close",true);
            for(int sample=0;sample<2;sample++){
                SystemClock.now=pane.dueAt();PopoService.FrameRequest request=pane.frameRequest();Observation shop=pane.inspect(request,image,image,SystemClock.now);pane.frameReady(request,shop);
                check(pane.tickets()==(type.equals("ticket")?1:0)&&pane.keys()==(type.equals("key")?1:0),"matching merchant return counts exactly one "+type+" in its own pane");
                Object item=pending.get(pane);check(item!=null,"purchased card returns to original catalog scan");int index=host.broker.queued.size();run(item);check(host.broker.deliver(index),"post-purchase catalog scan retains production callback");
            }
        }
        check(left.tickets()==1&&left.keys()==0&&right.tickets()==0&&right.keys()==1,"ticket and key accounting remains isolated across both panes");
        check(left.cycles()==0&&right.cycles()==0&&!host.duelEnabled,"merchant purchases do not advance cycles or enable duel");
    }
    static void buyAndPaneIsolation()throws Exception{
        reset();MultiService host=new MultiService();PopoService a=pane(host,1),b=pane(host,2);
        Action shop=tap("close",738,47),buy=tap("price",550,300);
        Object first=queue(a,shop,"SHOP",69,SystemClock.now),second=queue(b,buy,"BUY",0,SystemClock.now);run(first);run(second);
        check(host.broker.queued.size()==2,"two panes retain separate pending submissions");verifyPath(path(host,0),shop,69,"SHOP close");verifyPath(path(host,1),buy,0,"BUY price");
        a.stopRun();check(!host.broker.deliver(0),"stop fences pane one's queued guard");check(host.broker.deliver(1),"pane one's stop leaves pane two's BUY current");
        check(pending.get(b)==null,"delivered pane two action finishes itself");long due=b.dueAt();
        host.broker.queued.get(0).callback.onCancelled(host.broker.queued.get(0).gesture);
        check(b.dueAt()==due,"stopped pane's late callback cannot replace other pane's schedule");
        check(a.tickets()==0&&b.tickets()==0&&a.keys()==0&&b.keys()==0,"transport alone never changes purchase accounting");
    }
    static Action transact(PopoService pane,Observation observation,float offset,String kind,String target,boolean delivered)throws Exception{
        pane.frameReady(request(pane,offset),observation);Object item=pending.get(pane);check(item!=null,"original Controller queues "+target);
        Action action=action(item);check(action.kind.name().equals(kind)&&action.target.equals(target),"original Controller preserves "+kind+" "+target);
        int index=pane.host.broker.queued.size();run(item);check(pane.host.broker.queued.size()==index+1,"current original action submits "+target);
        verifyPath(path(pane.host,index),action,offset,"purchase flow "+target);
        if(delivered)check(pane.host.broker.deliver(index),"purchase flow delivery remains guarded "+target);
        else pane.host.broker.queued.get(index).callback.onCancelled(pane.host.broker.queued.get(index).gesture);
        SystemClock.now+=delivered?action.delay:350;return action;
    }
    static void originalPurchaseFlow()throws Exception{
        reset();MultiService host=new MultiService();PopoService pane=pane(host,1);
        // Explicit synthetic ticket/card observations exercise original business APIs;
        // actual merchant fixture above deliberately contains no ticket/key product.
        Observation shop=new Observation(Observation.Screen.SHOP).at("close",738,47);shop.width=768;shop.height=355;shop.railSignature=42;
        shop.products.add(new Observation.Product("ticket",500,150));
        Observation buy=new Observation(Observation.Screen.BUY).at("close",669,47).at("price",550,300).item("ticket");buy.width=768;buy.height=355;
        transact(pane,shop,69,"SWIPE","",true);transact(pane,shop,69,"SWIPE","",true);transact(pane,shop,69,"TAP","ticket",true);
        check(pane.tickets()==0&&pane.keys()==0,"selecting a card alone does not count a purchase");
        transact(pane,buy,0,"TAP","price",false);check(pane.tickets()==0,"cancelled BUY price does not count a ticket");
        transact(pane,buy,0,"TAP","price",true);transact(pane,buy,0,"TAP","close",true);
        check(pane.tickets()==0,"BUY dismissal alone does not count a ticket before merchant return");
        transact(pane,shop,69,"SWIPE","",true);check(pane.tickets()==1&&pane.keys()==0,"original merchant return commits exactly one ticket");
        transact(pane,shop,69,"SWIPE","",true);check(pane.tickets()==1,"subsequent merchant observation does not duplicate purchase");
        check(!host.duelEnabled,"ticket purchase never changes explicit duel opt in");
    }
    static void fences()throws Exception{
        for(String condition:new String[]{"old-source","future-source","covered","physical","generation","scene","mask"}){
            reset();MultiService host=new MultiService();PopoService pane=pane(host,1);long time=SystemClock.now;
            if(condition.equals("old-source"))time-=1800;if(condition.equals("future-source"))time++;
            Object item=queue(pane,tap("close",738,47),"SHOP",69,time);
            if(condition.equals("covered"))host.safePath=false;if(condition.equals("physical"))host.allowed=false;
            if(condition.equals("generation"))pane.updateWindow(new GameWindowPolicy.Candidate(GameWindowPolicy.CQ_PACKAGE,1,0,0,950,540,1),true);
            if(condition.equals("scene")){PaneActionFence fence=(PaneActionFence)field(item.getClass(),"fence").get(item);fence.observe("BUY");}
            if(condition.equals("mask")){PopoService.FrameRequest request=request(pane,69);host.maskCurrent=false;pane.frameReady(request,new Observation(Observation.Screen.SHOP));check(pending.get(pane)==item,"stale-mask frame cannot alter pending state");host.allowed=false;}
            run(item);check(host.broker.queued.isEmpty(),condition+" prevents dispatch");check(pending.get(pane)==null,condition+" finishes rejected pending action");
        }
        reset();MultiService host=new MultiService();PopoService pane=pane(host,1);Object old=queue(pane,tap("close",738,47),"SHOP",69,SystemClock.now);
        Object replacement=queue(pane,tap("price",550,300),"BUY",0,SystemClock.now);long due=pane.dueAt();finish(old,false,true);
        check(pending.get(pane)==replacement,"old finish cannot clear replacement");check(pane.dueAt()==due,"old finish cannot reschedule replacement");run(replacement);check(host.broker.queued.size()==1,"replacement keeps current ownership");
        SystemClock.now+=1800;check(!host.broker.deliver(0),"queued physical guard rechecks original screenshot age");
    }
    static void acceptedFarmSurvivesItsOwnAnimation()throws Exception{
        reset();MultiService host=new MultiService();PopoService pane=pane(host,1);
        Action rail=(Action)Action.class.getMethod("swipe",float.class,float.class,float.class,float.class,String.class).invoke(null,530f,180f,670f,180f,"rail");
        Object item=queue(pane,rail,"SHOP",69,SystemClock.now-1500);run(item);
        check(host.broker.accept(0),"rail begins from a fresh screenshot");
        SystemClock.now+=360;
        check(host.broker.queued.get(0).guard.allowed(),"accepted 520ms rail can continue after its source screenshot ages out");
        Observation animation=new Observation(Observation.Screen.UNKNOWN);animation.width=768;animation.height=355;
        pane.frameReady(request(pane,0),animation);
        check(pending.get(pane)==item,"accepted rail animation cannot roll back the in-flight action");
        check(host.broker.deliver(0),"accepted rail completes after screen animation");
        check(pending.get(pane)==null,"completion releases accepted rail ownership");
        reset();host=new MultiService();pane=pane(host,1);
        Observation shop=new Observation(Observation.Screen.SHOP).at("close",738,47);shop.width=768;shop.height=355;shop.railSignature=42;shop.products.add(new Observation.Product("ticket",500,150));
        Observation buy=new Observation(Observation.Screen.BUY).at("close",669,47).at("price",550,300).item("ticket");buy.width=768;buy.height=355;
        transact(pane,shop,69,"SWIPE","",true);transact(pane,shop,69,"SWIPE","",true);
        pane.frameReady(request(pane,69),shop);item=pending.get(pane);check(action(item).target.equals("ticket"),"original core selects ticket before delayed completion");run(item);
        check(host.broker.accept(2),"selected product physically begins");
        pane.frameReady(request(pane,0),buy);
        check(pending.get(pane)==item,"BUY appearing during accepted product input retains selected product");
        check(host.broker.deliver(2),"product callback remains current after BUY appears");
        SystemClock.now=pane.dueAt();
        transact(pane,buy,0,"TAP","price",true);
        check(pane.tickets()==0&&pane.keys()==0,"accepted product transition preserves original price verification and counter timing");
    }
    static void staleMerchantFrameCannotForgetSelectedProduct()throws Exception{
        reset();MultiService host=new MultiService();PopoService pane=pane(host,1);
        Observation shop=new Observation(Observation.Screen.SHOP).at("close",738,47);shop.width=768;shop.height=355;shop.railSignature=42;shop.products.add(new Observation.Product("ticket",500,150));
        Observation buy=new Observation(Observation.Screen.BUY).at("close",669,47).at("price",550,300).item("ticket");buy.width=768;buy.height=355;
        transact(pane,shop,69,"SWIPE","",true);transact(pane,shop,69,"SWIPE","",true);
        pane.frameReady(request(pane,69),shop);Object product=pending.get(pane);run(product);check(host.broker.accept(2),"selected product begins before a capture finishes analysis");
        PopoService.FrameRequest inFlight=request(pane,69);
        SystemClock.now+=90;check(host.broker.deliver(2),"selected product completes before the older merchant analysis returns");
        pane.frameReady(inFlight,shop);
        check(pending.get(pane)==null,"merchant frame captured during input cannot consume the selected product after completion");
        SystemClock.now+=200;pane.frameReady(request(pane,0),buy);
        check(pending.get(pane)==null,"frames arriving during the original core's settle delay cannot trigger an early price input");
        SystemClock.now=pane.dueAt();
        transact(pane,buy,0,"TAP","price",true);
        check(pane.tickets()==0&&pane.keys()==0,"fresh matching BUY keeps original counter timing after stale merchant rejection");
    }
    static void acceptedFarmStillObeysOwnershipAndPhysicalGuards()throws Exception{
        for(String reason:new String[]{"stop","generation","physical","quiz","duel"}){
            reset();MultiService host=new MultiService();PopoService pane=pane(host,1);Object item=queue(pane,tap("price",550,300),"BUY",0,SystemClock.now);run(item);
            check(host.broker.accept(0),"BUY input starts before "+reason+" revokes it");
            if(reason.equals("stop"))pane.stopRun();
            else if(reason.equals("generation"))pane.updateWindow(new GameWindowPolicy.Candidate(GameWindowPolicy.CQ_PACKAGE,1,0,0,950,540,1),true);
            else if(reason.equals("physical"))host.allowed=false;
            else {host.quizOwns=reason.equals("quiz");host.duelOwns=reason.equals("duel");pane.frameReady(request(pane,0),new Observation(Observation.Screen.BUY));}
            check(!host.broker.queued.get(0).guard.allowed(),"accepted BUY remains fenced by "+reason);
            check(pane.tickets()==0&&pane.keys()==0,"revoked accepted BUY cannot manufacture a purchase for "+reason);
        }
    }
    static void arenaOwnership()throws Exception{
        RgbImage image=rgb(new File(root,"integration/duel-protection-tests/fixtures/arena-opponent-v105.png"));
        Vision vision=new Vision(path->Files.newInputStream(new File(root,"app/assets/"+path).toPath()));
        Vision.Result arena=vision.analyze(new Pixels(image.width,image.height,image.pixels));
        Bitmap arenaBitmap=new Bitmap(ImageIO.read(new File(root,"integration/duel-protection-tests/fixtures/arena-opponent-v105.png")));
        check(arena.screen==DuelEngine.Screen.OPPONENT,"actual arena produces production OPPONENT evidence");
        for(String owner:new String[]{"passive","quiz","duel","ordinary-recovery","stale-arena"}){
            reset();MultiService host=new MultiService();PopoService pane=pane(host,1);
            host.quizOwns=owner.equals("quiz");host.duelOwns=owner.equals("duel");
            if(!owner.equals("ordinary-recovery"))host.capture=new DuelSnapshot(PopoService.access$5(pane).token(),1170,540,SystemClock.now-(owner.equals("stale-arena")?1800:0),arena);
            PopoService.FrameRequest request=pane.frameRequest();Observation recovery=pane.inspect(request,arenaBitmap,arenaBitmap,SystemClock.now);
            check(recovery.screen==Observation.Screen.RECOVERY&&request.rawFarmScreen.equals("RECOVERY"),"actual arena reproduces original farm RECOVERY before ownership "+owner);
            Object existing=owner.equals("passive")?queue(pane,tap("close",669,47),"RECOVERY",0,SystemClock.now):null;
            pane.frameReady(request,recovery);
            if(owner.equals("ordinary-recovery")||owner.equals("stale-arena")){
                Object item=pending.get(pane);check(item!=null&&action(item).target.equals("close"),owner+" retains original Controller recovery close");
            }else{
                check(pending.get(pane)==null,owner+" suppresses farm Controller.close");
                if(existing!=null){run(existing);check(host.broker.queued.isEmpty(),"passive arena revokes previously delayed farm close");}
            }
            check(!host.duelEnabled,"frame ownership does not change duel opt in");
            check(host.ownerCalls.get(0).equals("quiz1"),"quiz gets first ownership decision");
            if(!owner.equals("quiz"))check(host.ownerCalls.get(1).equals("duel1"),"duel gets ownership before passive protection");
            if(owner.equals("passive"))check(pane.statusText().contains("OFF"),"passive owner preserves explicit OFF status");
        }
    }
    static void actualRunningBattleWaitsWithoutRecoveryTap()throws Exception{
        reset();MultiService host=new MultiService();PopoService pane=pane(host,2);
        Bitmap battle=new Bitmap(ImageIO.read(new File(root,"integration/farm-battle-tests/fixtures/running-auto-battle.png")));
        for(int frame=0;frame<3;frame++){
            PopoService.FrameRequest request=pane.frameRequest();Observation observation=pane.inspect(request,battle,battle,SystemClock.now);
            check(request.rawFarmScreen.equals("UNKNOWN"),"actual running battle retains honest original raw UNKNOWN diagnostic");
            check(observation.screen==Observation.Screen.COMBAT&&!observation.has("stopped")&&request.farmOffsetX==0,"actual production inspect recognizes running battle without inventing a stopped signal or shop translation");
            pane.frameReady(request,observation);
            check(pending.get(pane)==null&&host.broker.queued.isEmpty(),"running farm AUTO battle cannot queue generic recovery close or any new tap");
            check(pane.statusText().contains("전투 위임 중"),"actual original Controller remains in its battle wait behavior");
            check(pane.tickets()==0&&pane.keys()==0&&!host.duelEnabled,"battle recognition cannot alter purchases or duel opt-in");SystemClock.now+=1500;
        }
    }
    static void configuredStagesStayPerPane()throws Exception{
        int[] rows={1,2,3,1,2,3};
        for(int id=1;id<=6;id++){
            reset();MultiService host=new MultiService();PopoService a=pane(host,1),b=pane(host,2);
            a.setTargetStage(id);
            Observation menu=new Observation(Observation.Screen.STAGE);menu.width=768;menu.height=355;
            for(int n=1;n<=3;n++)menu.at("stage"+n,200,70+50*n);
            Controller ac=(Controller)field(PopoService.class,"controller").get(a),bc=(Controller)field(PopoService.class,"controller").get(b);
            Action selected=ac.next(SystemClock.now,menu),peer=bc.next(SystemClock.now,menu);
            check(selected.kind==Action.Kind.TAP&&selected.target.equals("stage"+rows[id-1]),"live pane setting "+id+" selects its intended actual Controller row");
            check(peer.target.equals("stage3"),"one pane's region setting cannot alter the other pane's original choice");
            check(host.saved.get("state-slot1").getInt("target_stage",0)==id,"saved stage ID "+id+" is retained without collapsing regions");
            PopoService restored=new PopoService(host,1);Controller loaded=(Controller)field(PopoService.class,"controller").get(restored);loaded.start();
            check(loaded.next(SystemClock.now,menu).target.equals("stage"+rows[id-1]),"pane recreation reloads region/row "+id);
        }
    }
    static void changedEastStageCannotUseOldInput()throws Exception{
        for(int[] change:new int[][]{{4,5},{4,3},{3,4}}){
            reset();MultiService host=new MultiService();PopoService a=pane(host,1),b=pane(host,2);a.setTargetStage(change[0]);
            Object old=queue(a,tap("stage1",200,120),"STAGE",0,SystemClock.now);a.setTargetStage(change[1]);run(old);
            check(host.broker.queued.isEmpty(),"changed east-stage choice must reject its old locally delayed row tap");
            Object peer=queue(b,tap("close",550,50),"SHOP",0,SystemClock.now);run(peer);check(host.broker.deliver(0),"stage-setting fence does not revoke the other pane");

            reset();host=new MultiService();a=pane(host,1);a.setTargetStage(change[0]);old=queue(a,tap("prepare",600,300),"STAGE",0,SystemClock.now);run(old);a.setTargetStage(change[1]);
            check(!host.broker.deliver(0),"changed east-stage choice must revoke already queued prepare input");

            reset();host=new MultiService();a=pane(host,1);a.setTargetStage(change[0]);PopoService.FrameRequest captured=request(a,0);a.setTargetStage(change[1]);
            Observation stage=new Observation(Observation.Screen.STAGE);stage.width=768;stage.height=355;for(int n=1;n<=3;n++)stage.at("stage"+n,200,70+50*n);
            a.frameReady(captured,stage);check(pending.get(a)==null,"changed east-stage choice must wait for a fresh farm capture");
        }
        for(String screen:new String[]{"STAGE","SHOP"}){
            reset();MultiService host=new MultiService();PopoService a=pane(host,1);a.setTargetStage(4);Object same=queue(a,tap("close",550,50),screen,0,SystemClock.now);a.setTargetStage(4);run(same);check(host.broker.deliver(0),"same-ID spinner callback preserves pending "+screen);
        }
        reset();MultiService host=new MultiService();PopoService a=pane(host,1);a.setTargetStage(4);Object shop=queue(a,tap("close",550,50),"SHOP",0,SystemClock.now);a.setTargetStage(5);run(shop);check(host.broker.deliver(0),"changing a stage does not cancel unrelated pending SHOP input");
        reset();host=new MultiService();a=pane(host,1);a.setTargetStage(1);Object legacy=queue(a,tap("stage1",200,120),"STAGE",0,SystemClock.now);a.setTargetStage(2);run(legacy);check(host.broker.deliver(0),"old-only setting behavior remains unchanged");
        reset();host=new MultiService();a=pane(host,1);a.setTargetStage(4);Observation foreignStage=new Observation(Observation.Screen.RECOVERY).at("close",550,50).flag("eastChallengeRoute");foreignStage.width=768;foreignStage.height=355;
        a.frameReady(request(a,0),foreignStage);Object oldRegionClose=pending.get(a);check(oldRegionClose!=null,"verified wrong-region recovery queues its close");a.setTargetStage(3);run(oldRegionClose);check(host.broker.queued.isEmpty(),"stage-origin recovery must not close the now-selected old region after settings change");
    }
    static Bitmap eastFrame(String file,boolean fitted)throws Exception{
        BufferedImage input=ImageIO.read(new File(root,"integration/challenge-stage-tests/fixtures/"+file));
        BufferedImage canvas=new BufferedImage(1170,540,BufferedImage.TYPE_INT_RGB);java.awt.Graphics2D graphics=canvas.createGraphics();
        graphics.setRenderingHint(java.awt.RenderingHints.KEY_INTERPOLATION,java.awt.RenderingHints.VALUE_INTERPOLATION_BILINEAR);
        graphics.drawImage(input,fitted?105:0,0,fitted?960:1170,540,null);graphics.dispose();return new Bitmap(canvas);
    }
    static void actualEastStagesReachPendingFarm()throws Exception{
        for(boolean fitted:new boolean[]{false,true})for(int id=4;id<=6;id++){
            reset();MultiService host=new MultiService();PopoService a=pane(host,1);a.setTargetStage(id);
            Bitmap menu=eastFrame("01-6529.jpg",fitted);PopoService.FrameRequest capture=a.frameRequest();Observation card=a.inspect(capture,menu,menu,SystemClock.now);
            check(card.screen==Observation.Screen.CHALLENGE,"actual east card reaches CHALLENGE through production inspect");a.frameReady(capture,card);Object pendingCard=pending.get(a);
            check(pendingCard!=null&&action(pendingCard).target.equals("judgement")&&action(pendingCard).message.contains("혼란한 동부 삼국"),"new choice queues the verified east-region card instead of the old card");
            Action select=action(pendingCard);check(select.x>280&&select.x<410,"east card location is the second card's actual title");run(pendingCard);check(host.broker.deliver(0),"east card dispatch uses the existing PendingFarm guard and callback");SystemClock.now+=select.delay;
            Bitmap stage=eastFrame("02-6531.jpg",fitted);capture=a.frameRequest();Observation rows=a.inspect(capture,stage,stage,SystemClock.now);check(rows.screen==Observation.Screen.STAGE,"actual new region reaches STAGE through production inspect");a.frameReady(capture,rows);Object next=pending.get(a);
            String expected=id==4?"prepare":"stage"+(id-3);check(next!=null&&action(next).target.equals(expected),"actual selected first row yields "+expected+" for choice "+id);
            run(next);check(host.broker.deliver(1),"new stage choice reaches actual PendingFarm dispatch");check(a.tickets()==0&&a.keys()==0&&a.cycles()==0,"new stage selection does not change purchase/cycle counters");
        }
    }
    static Bitmap regionalMerchantFrame(boolean fitted,boolean smooth)throws Exception{
        BufferedImage input=ImageIO.read(new File(root,"integration/town-merchant-tests/fixtures/01-6543.jpg"));
        BufferedImage canvas=new BufferedImage(1170,540,BufferedImage.TYPE_INT_RGB);java.awt.Graphics2D graphics=canvas.createGraphics();
        graphics.setRenderingHint(java.awt.RenderingHints.KEY_INTERPOLATION,smooth?java.awt.RenderingHints.VALUE_INTERPOLATION_BILINEAR:java.awt.RenderingHints.VALUE_INTERPOLATION_NEAREST_NEIGHBOR);
        graphics.drawImage(input,fitted?105:0,0,fitted?960:1170,540,null);graphics.dispose();return new Bitmap(canvas);
    }
    static void actualRegionalMerchantOpensBelowCountdown()throws Exception{
        for(boolean fitted:new boolean[]{false,true})for(boolean smooth:new boolean[]{false,true})for(int choice:new int[]{1,6}){
            reset();MultiService host=new MultiService();PopoService pane=pane(host,1);pane.setTargetStage(choice);Bitmap town=regionalMerchantFrame(fitted,smooth);
            for(int sample=0;sample<2;sample++){
                PopoService.FrameRequest capture=pane.frameRequest();Observation observed=pane.inspect(capture,town,town,SystemClock.now);
                check(observed.screen==Observation.Screen.TOWN&&observed.has("timer")&&observed.p("popo")!=null,"regional merchant requires town/countdown/point: fitted="+fitted+" smooth="+smooth+" choice="+choice+" raw="+capture.rawFarmScreen+" got="+observed.screen+" flags="+observed.flags);
                float expectedX=fitted?510.5f:538.5f;near(observed.p("popo").x,expectedX,"merchant point aligns with countdown rather than nearby girl");
                check(observed.p("popo").y>=194&&observed.p("popo").y<=225,"countdown-derived point lies inside the supplied merchant body");
                pane.frameReady(capture,observed);
                if(sample==0){check(pending.get(pane)==null,"first countdown sample preserves the original two-frame confirmation");SystemClock.now=Math.max(SystemClock.now+350,pane.dueAt());}
            }
            Object open=pending.get(pane);check(open!=null&&action(open).kind==Action.Kind.TAP&&action(open).target.equals("popo"),"second stable countdown queues merchant opening");
            run(open);check(host.broker.queued.size()==1&&host.broker.deliver(0),"merchant opening uses the existing guarded PendingFarm dispatch");
            check(!((Controller)field(PopoService.class,"controller").get(pane)).waitingForTimer(),"initial merchant detection cannot latch completed-shop timer waiting");
            check(pane.tickets()==0&&pane.keys()==0&&pane.cycles()==0,"recognizing and opening a merchant changes no purchase/cycle counters");
        }
        for(boolean quiz:new boolean[]{false,true}){
            reset();MultiService host=new MultiService();PopoService pane=pane(host,1);host.quizOwns=quiz;host.duelOwns=!quiz;Bitmap town=regionalMerchantFrame(true,true);
            for(int sample=0;sample<2;sample++){PopoService.FrameRequest capture=pane.frameRequest();Observation observed=pane.inspect(capture,town,town,SystemClock.now);check(observed.has("merchantTimer"),"ownership check uses a positively recognized merchant timer");pane.frameReady(capture,observed);SystemClock.now+=350;}
            check(pending.get(pane)==null&&host.broker.queued.isEmpty(),"new merchant evidence cannot compete with existing quiz/duel ownership");
            Controller core=(Controller)field(PopoService.class,"controller").get(pane);check(field(Controller.class,"merchantSamples").getInt(core)==0,"owned captures cannot advance farm merchant confirmation");
        }
    }
    public static void main(String[] args)throws Exception{
        root=new File(args[0]);File dir=new File(root,"app/assets/templates");
        for(String name:Files.readAllLines(new File(dir,"catalog.txt").toPath())){name=name.trim();if(!name.isEmpty()&&!name.startsWith("#"))templates.put(name,rgb(new File(dir,name+".png")));}
        for(String name:new String[]{"east_region_card","east_stage_title","east_stage1_name","east_stage2_name","east_stage3_name"})templates.put(name,rgb(new File(root,"app/assets/challenge-stages/"+name+".png")));
        check(Controller.class.getProtectionDomain().getCodeSource().getLocation().toString().endsWith("/v105-core-original.jar"),"executes actual original APK core, not signatures");
        if(args.length>1&&args[1].equals("available")){availableProductsFromImagesBothPanes();System.out.println("PASS available-products compatibility "+assertions+" assertions");return;}
        actualShop();availableProductsFromImagesBothPanes();
        actualRegionalMerchantOpensBelowCountdown();
        configuredStagesStayPerPane();
        changedEastStageCannotUseOldInput();
        actualEastStagesReachPendingFarm();
        repeatCountDragCoordinatesStayOnRail();cancelledRepeatCountDragRetriesBeforeStartingWithPartialCount();buyAndPaneIsolation();originalPurchaseFlow();fences();acceptedFarmSurvivesItsOwnAnimation();staleMerchantFrameCannotForgetSelectedProduct();acceptedFarmStillObeysOwnershipAndPhysicalGuards();arenaOwnership();actualRunningBattleWaitsWithoutRecoveryTap();
        System.out.println("PASS MultiFarmHostTest "+assertions+" assertions; production PopoService + PendingFarm, original APK core + real arena Vision");
    }
}

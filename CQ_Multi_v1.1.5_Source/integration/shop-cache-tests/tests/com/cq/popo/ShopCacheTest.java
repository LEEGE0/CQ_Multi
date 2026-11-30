package com.cq.popo;

import com.cq.popo.core.*;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.image.BufferedImage;
import java.nio.file.*;
import java.util.*;
import javax.imageio.ImageIO;

/** Real retained inputs; synthetic mutations below exercise exact cache invalidation. */
public final class ShopCacheTest {
    static int checks;
    static Path root;
    static final Map<String,RgbImage> templates=new HashMap<>();
    static RgbImage[] real=new RgbImage[2];
    static void check(boolean ok,String message){checks++;if(!ok)throw new AssertionError(message);}
    static RgbImage read(Path path)throws Exception{BufferedImage im=ImageIO.read(path.toFile());return new RgbImage(im.getWidth(),im.getHeight(),im.getRGB(0,0,im.getWidth(),im.getHeight(),null,0,im.getWidth()));}
    static RgbImage farm(RgbImage im){BufferedImage source=new BufferedImage(im.width,im.height,BufferedImage.TYPE_INT_RGB);source.setRGB(0,0,im.width,im.height,im.pixels,0,im.width);BufferedImage dest=new BufferedImage(768,355,BufferedImage.TYPE_INT_RGB);Graphics2D g=dest.createGraphics();g.setRenderingHint(RenderingHints.KEY_INTERPOLATION,RenderingHints.VALUE_INTERPOLATION_BILINEAR);g.drawImage(source,0,0,768,355,null);g.dispose();return new RgbImage(768,355,dest.getRGB(0,0,768,355,null,0,768));}
    static RgbImage shift(RgbImage im){int[] p=new int[im.pixels.length];Arrays.fill(p,0xff000000);for(int y=0;y<im.height;y++)System.arraycopy(im.pixels,y*im.width,p,y*im.width+69,im.width-69);return new RgbImage(im.width,im.height,p);}
    static Observation shop(){Observation o=new Observation(Observation.Screen.SHOP);o.width=768;o.height=355;return o;}
    static double elapsed(long start){return (System.nanoTime()-start)/1e6;}
    static String products(Observation o){StringBuilder b=new StringBuilder();for(Observation.Product p:o.products)b.append(p.type).append('@').append(p.x).append(',').append(p.y).append(';');return b.toString();}
    static void changedRealFrames()throws Exception{
        boolean fast=true;
        for(int pane=0;pane<2;pane++){
            RgbImage recorded=farm(read(root.resolve("integration/shop-cache-tests/fixtures/afterbuy-slot-"+(pane+1)+".png")));
            ShopViewportAdapter adapter=new ShopViewportAdapter(templates);adapter.warmup(768,355);Recognizer recognizer=new Recognizer(templates);double[] timings=new double[3];
            for(int frame=0;frame<timings.length;frame++){
                int[] pixels=recorded.pixels.clone();pixels[140*768+400]^=frame+1;
                // Inside the visible first-card icon band after the +69 shift.
                // Every input differs: whole-ROI cache reuse cannot satisfy this.
                RgbImage changed=new RgbImage(768,355,pixels);long start=System.nanoTime();Observation raw=recognizer.inspect(changed);ShopViewportAdapter.Result got=adapter.inspect(changed,raw);timings[frame]=elapsed(start);
                check(raw.screen==Observation.Screen.RECOVERY&&got.observation.screen==Observation.Screen.SHOP&&got.observation.products.isEmpty()&&got.offsetX==69,"changed real after-buy pane "+(pane+1)+" preserves exact empty shop evidence");
            }
            double[] sorted=timings.clone();Arrays.sort(sorted);fast&=sorted[1]<650;
            System.out.println("changed_real_roi pane"+(pane+1)+" full_pipeline_ms="+Arrays.toString(timings)+" median="+sorted[1]+"; every frame differs, host replay only");
        }
        check(fast,"changing actual item ROI must avoid prior exhaustive multi-second cost: median full-pipeline host budget 650ms per pane");
    }
    static void actualPipeline()throws Exception{
        boolean withinBudget=true;
        for(int pane=0;pane<2;pane++){
            ShopViewportAdapter adapter=new ShopViewportAdapter(templates);adapter.warmup(768,355);Recognizer recognizer=new Recognizer(templates);
            long start=System.nanoTime();Observation raw=recognizer.inspect(real[pane]);ShopViewportAdapter.Result cold=adapter.inspect(real[pane],raw);double coldMs=elapsed(start);
            check(raw.screen==Observation.Screen.RECOVERY&&cold.observation.screen==Observation.Screen.SHOP,"real pane "+(pane+1)+" retains original raw RECOVERY and adapted SHOP");
            check(cold.offsetX==69&&cold.observation.products.isEmpty(),"real pane "+(pane+1)+" excludes its visibly SOLD OUT ticket and retains original offset");
            String expected="";
            check(products(cold.observation).equals(expected),"real pane "+(pane+1)+" cannot expose SOLD OUT ticket as a selectable product");
            double best=Double.POSITIVE_INFINITY;
            for(int i=0;i<2;i++){
                start=System.nanoTime();Observation freshRaw=recognizer.inspect(new RgbImage(768,355,real[pane].pixels.clone()));ShopViewportAdapter.Result fresh=adapter.inspect(real[pane],freshRaw);best=Math.min(best,elapsed(start));
                check(fresh.observation!=cold.observation,"repeat pane "+(pane+1)+" uses a newly recognized observation");
                check(fresh.observation.screen==Observation.Screen.SHOP&&products(fresh.observation).equals(expected)&&fresh.offsetX==69,"repeat pane "+(pane+1)+" preserves current recognition behavior");
            }
            System.out.printf("real pane%d cold_ms=%.3f best_fresh_same_roi_ms=%.3f (host replay, not device deadline proof)%n",pane+1,coldMs,best);
            withinBudget&=best<300;
        }
        check(withinBudget,"fresh identical shop ROI must avoid repeated exhaustive search and finish under generous 300ms host budget");
    }
    static ShopItemMatcher.Detection sole(ShopItemMatcher matcher){List<ShopItemMatcher.Detection> found=matcher.detections();check(found.size()==1&&found.get(0).type.equals("ticket"),"real second-pane matcher evidence is exactly one ticket word");return found.get(0);}
    static void freshMergeAndInvalidation()throws Exception{
        ShopItemMatcher matcher=new ShopItemMatcher(templates);matcher.warmup(768,355);RgbImage image=shift(real[1]);
        Observation first=shop();matcher.refine(image,first);ShopItemMatcher.Detection initial=sole(matcher);check(first.products.size()==1,"real retained word supplies product evidence without a preexisting product");
        Observation current=shop().at("sentinel",17,29).flag("fresh").signature(1234567);int[] rail={7,11,13};current.railPixels=rail;
        current.products.add(new Observation.Product("key",691,138.5f));
        check(matcher.refine(new RgbImage(768,355,image.pixels.clone()),current)==current,"cache hit merges into the current Observation object");
        check(current.products.size()==1&&current.products.get(0).type.equals("key"),"fresh trusted conflicting product suppresses cached supplemental evidence");
        check(current.p("sentinel").x==17&&current.has("fresh")&&current.railPixels==rail&&current.railSignature==1234567,"cache hit preserves current anchors, flags, rail pixels and signature");
        check(sole(matcher)==initial,"exact same ROI reuses immutable detection evidence");
        List<ShopItemMatcher.Detection> exposed=matcher.detections();exposed.clear();check(sole(matcher)==initial,"caller mutation of detection snapshot cannot poison cache");

        image.pixels[0]^=0x00010101;Observation outside=shop().at("sentinel",31,47).signature(7654321);int[] newRail={19,23};outside.railPixels=newRail;
        matcher.refine(image,outside);check(sole(matcher)==initial,"outside-ROI story/timer mutation preserves exact matching evidence");
        check(outside.products.size()==1&&outside.p("sentinel").x==31&&outside.railSignature==7654321&&outside.railPixels==newRail,"outside-ROI hit retains current fields rather than replaying prior observations");

        int index=79*768+411;image.pixels[index]^=0x00010101;long start=System.nanoTime();matcher.refine(image,shop());double mutatedMs=elapsed(start);ShopItemMatcher.Detection recomputed=sole(matcher);
        check(recomputed!=initial,"a single changed ROI background pixel forces fresh matching even when detections remain equivalent");
        image.pixels[index]^=0x00010101;matcher.refine(image,shop());check(sole(matcher)!=recomputed,"restoring the same mutable source array also invalidates the copied ROI key");
        ShopItemMatcher.Detection restored=sole(matcher);
        for(int y=79;y<177;y++)Arrays.fill(image.pixels,y*768+411,y*768+752,0xff000000);
        Observation erased=shop();matcher.refine(image,erased);check(matcher.detections().isEmpty()&&erased.products.isEmpty(),"erasing matcher ROI cannot reuse prior target evidence");
        image=shift(real[1]);matcher.refine(image,shop());check(sole(matcher)!=restored,"returning real pixels recomputes evidence after the erased ROI");

        ShopItemMatcher.Detection beforeScene=sole(matcher);Observation town=new Observation(Observation.Screen.TOWN).item("sentinel");check(matcher.refine(image,town)==town&&town.itemType.equals("sentinel")&&matcher.detections().isEmpty(),"non-shop scene remains untouched and clears exposed/cache evidence");
        matcher.refine(image,shop());check(sole(matcher)!=beforeScene,"returning from another scene recomputes shop evidence");

        ShopItemMatcher.Detection beforeSize=sole(matcher);int[] black=new int[769*355];Arrays.fill(black,0xff000000);Observation resized=shop();resized.width=769;matcher.refine(new RgbImage(769,355,black),resized);check(matcher.detections().isEmpty()&&resized.products.isEmpty(),"image dimensions isolate ROI cache and template variants");
        matcher.refine(image,shop());check(sole(matcher)!=beforeSize,"returning to original dimensions recomputes evidence");
        System.out.printf("single_roi_pixel_mutation_recompute_ms=%.3f; exact pixels, scene and size invalidations checked%n",mutatedMs);
    }
    static void buyConflictUsesFreshType(){
        ShopItemMatcher matcher=new ShopItemMatcher(templates);matcher.warmup(768,355);int[] pixels=new int[768*355];Arrays.fill(pixels,0xff101010);RgbImage word=templates.get("buy_ticket_word");for(int y=0;y<word.height;y++)System.arraycopy(word.pixels,y*word.width,pixels,(108+y)*768+358,word.width);RgbImage image=new RgbImage(768,355,pixels);
        Observation ticket=new Observation(Observation.Screen.BUY).item("ticket");matcher.refine(image,ticket);check("ticket".equals(ticket.itemType),"synthetic exact original BUY word supplies independent ticket evidence");
        Observation conflict=new Observation(Observation.Screen.BUY).item("key").at("price",501,251);check(matcher.refine(image,conflict)==conflict&&"".equals(conflict.itemType)&&conflict.p("price").x==501,"BUY cache hit applies fresh trusted type conflict and retains fresh price anchor");
        Observation fresh=new Observation(Observation.Screen.BUY);matcher.refine(image,fresh);check("ticket".equals(fresh.itemType),"BUY cache stores detections, not the prior conflicting itemType");
    }
    static void controllerContinuesOnFreshHits()throws Exception{
        // Explicit synthetic available card: the retained real cache photos
        // visibly say SOLD OUT and must never authorize a purchase.
        RgbImage base=read(root.resolve("integration/shop-viewport-tests/fixtures/merchant-bilinear.png")),icon=templates.get("ticket_icon");int[] pixels=base.pixels.clone();
        int left=407-icon.width/2,top=140-icon.height/2;for(int y=0;y<icon.height;y++)System.arraycopy(icon.pixels,y*icon.width,pixels,(top+y)*base.width+left,icon.width);
        RgbImage available=new RgbImage(base.width,base.height,pixels);
        ShopViewportAdapter adapter=new ShopViewportAdapter(templates);adapter.warmup(768,355);Recognizer recognizer=new Recognizer(templates);Observation previous=null;
        for(boolean bought:new boolean[]{false,true}){
            Controller controller=new Controller();controller.start();
            for(int step=0;step<3;step++){
                Observation raw=recognizer.inspect(new RgbImage(768,355,available.pixels.clone()));Observation fresh=adapter.inspect(available,raw).observation;
                check(fresh!=previous,"controller receives a fresh original observation on each identical-ROI cache hit");previous=fresh;
                for(int unavailable=0;unavailable<5;unavailable++)controller.onUnavailable();
                Action action=controller.next(100000+step*1000,fresh);
                check(step<2?action.kind==Action.Kind.SWIPE&&action.x<action.x2:action.kind==Action.Kind.TAP&&"ticket".equals(action.target),"original controller completes left reset and selects the synthetic available ticket");
            }
            long next=103000;
            if(bought){
                // Explicit synthetic BUY observations characterize unchanged
                // original Controller purchase flow; they are not live BUY OCR.
                Observation buy=new Observation(Observation.Screen.BUY).item("ticket").at("price",514,265).at("close",555,77);
                check("price".equals(controller.next(next++,buy).target),"original matching BUY authorizes its original price target");
                check("close".equals(controller.next(next++,buy).target),"original purchased BUY then closes");
            }
            for(int unavailable=0;unavailable<5;unavailable++)controller.onUnavailable();
            Observation fresh=adapter.inspect(available,recognizer.inspect(available)).observation;
            check(fresh!=previous,"post-selection shop uses fresh anchors and rail evidence");previous=fresh;
            Action continued=controller.next(next,fresh);
            check(continued.kind==Action.Kind.SWIPE&&continued.x>continued.x2,"fresh cached evidence lets original ignored/pending flow advance to next goods instead of reset or repeated target tap");
            check(controller.tickets==(bought?1:0)&&controller.keys==0,"fresh cache merge preserves exact original purchase accounting");
        }
    }
    static void noForegroundIsEmpty(){
        int[] pixels=new int[33*29];Arrays.fill(pixels,0xff503020);Map<String,RgbImage> empty=new HashMap<>();empty.put("ticket_icon",new RgbImage(33,29,pixels));
        ShopItemMatcher matcher=new ShopItemMatcher(empty);Observation got=matcher.refine(shift(real[1]),shop());check(got.products.isEmpty()&&matcher.detections().isEmpty(),"all-background template has no searchable variants and remains empty");
    }
    public static void main(String[] args)throws Exception{
        root=Paths.get(args[0]);for(String name:Files.readAllLines(root.resolve("app/assets/templates/catalog.txt"))){name=name.trim();if(!name.isEmpty()&&!name.startsWith("#"))templates.put(name,read(root.resolve("app/assets/templates/"+name+".png")));}
        check(Recognizer.class.getProtectionDomain().getCodeSource().getLocation().toString().endsWith("/v105-core-original.jar"),"runs actual original APK recognizer");
        for(int pane=0;pane<2;pane++)real[pane]=farm(read(root.resolve("integration/shop-cache-tests/fixtures/slot-"+(pane+1)+".png")));
        changedRealFrames();actualPipeline();freshMergeAndInvalidation();buyConflictUsesFreshType();controllerContinuesOnFreshHits();noForegroundIsEmpty();
        System.out.println("PASS ShopCacheTest "+checks+" checks; real retained inputs plus explicit synthetic cache mutations");
    }
}

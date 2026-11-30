package com.cq.popo;

import com.cq.popo.core.*;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.image.BufferedImage;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;
import javax.imageio.ImageIO;

/** Actual unchanged diagnostic plus explicitly synthetic locality/availability controls. */
public final class ShopAvailabilityTest {
    static int checks;static Path root;static final Map<String,RgbImage> templates=new HashMap<>();
    static void check(boolean ok,String message){checks++;if(!ok)throw new AssertionError(message);}
    static RgbImage read(Path file)throws Exception{BufferedImage im=ImageIO.read(file.toFile());return new RgbImage(im.getWidth(),im.getHeight(),im.getRGB(0,0,im.getWidth(),im.getHeight(),null,0,im.getWidth()));}
    static RgbImage farm(RgbImage image,boolean smooth){return resize(image,768,355,smooth);}
    static RgbImage resize(RgbImage image,int width,int height,boolean smooth){BufferedImage in=new BufferedImage(image.width,image.height,BufferedImage.TYPE_INT_RGB);in.setRGB(0,0,image.width,image.height,image.pixels,0,image.width);BufferedImage out=new BufferedImage(width,height,BufferedImage.TYPE_INT_RGB);Graphics2D g=out.createGraphics();g.setRenderingHint(RenderingHints.KEY_INTERPOLATION,smooth?RenderingHints.VALUE_INTERPOLATION_BILINEAR:RenderingHints.VALUE_INTERPOLATION_NEAREST_NEIGHBOR);g.drawImage(in,0,0,width,height,null);g.dispose();return new RgbImage(width,height,out.getRGB(0,0,width,height,null,0,width));}
    static RgbImage translate(RgbImage image,int dx){int[] pixels=new int[image.pixels.length];Arrays.fill(pixels,0xff000000);for(int y=0;y<image.height;y++)for(int x=0;x<image.width;x++){int to=x+dx;if(to>=0&&to<image.width)pixels[y*image.width+to]=image.pixels[y*image.width+x];}return new RgbImage(image.width,image.height,pixels);}
    static RgbImage paint(RgbImage im,int x0,int y0,int x1,int y1,int rgb){int[] pixels=im.pixels.clone();for(int y=y0;y<y1;y++)Arrays.fill(pixels,y*im.width+x0,y*im.width+x1,rgb);return new RgbImage(im.width,im.height,pixels);}
    static RgbImage paste(RgbImage im,RgbImage patch,int centerX,int centerY){int[] pixels=im.pixels.clone();int left=centerX-patch.width/2,top=centerY-patch.height/2;for(int y=0;y<patch.height;y++)System.arraycopy(patch.pixels,y*patch.width,pixels,(top+y)*im.width+left,patch.width);return new RgbImage(im.width,im.height,pixels);}
    static Observation shop(String type,float x,float y){Observation o=new Observation(Observation.Screen.SHOP).at("price",514,265).at("close",738,47).flag("sentinel").signature(12345);o.width=768;o.height=355;o.products.add(new Observation.Product(type,x,y));o.railPixels=new int[]{1,4,8};return o;}
    static Observation filter(RgbImage image,Observation o)throws Exception{try{return (Observation)Class.forName("com.cq.popo.ShopAvailabilityAdapter").getMethod("filter",RgbImage.class,Observation.class).invoke(null,image,o);}catch(ClassNotFoundException missing){return o;}}
    static void actualDiagnostic()throws Exception{
        RgbImage recorded=read(root.resolve("integration/shop-availability-tests/fixtures/20261113-soldout-slot-2.png"));
        for(boolean smooth:new boolean[]{true,false}){
            RgbImage image=farm(recorded,smooth),shifted=translate(image,69);int[] copy=image.pixels.clone();
            Observation raw=new Recognizer(templates).inspect(image);Observation original=new Recognizer(templates).inspect(shifted);
            check(raw.screen==Observation.Screen.RECOVERY,"actual unshifted frame reproduces original RECOVERY");
            check(original.screen==Observation.Screen.SHOP&&original.products.size()==1&&original.products.get(0).type.equals("ticket"),"actual translated original core reproduces SOLD OUT ticket false positive");
            check(original.products.get(0).x==588&&original.products.get(0).y==138.5f,"exact original card/word+47 coordinate contract");
            ShopViewportAdapter.Result got=new ShopViewportAdapter(templates).inspect(image,raw);
            check(got.observation.screen==Observation.Screen.SHOP&&got.offsetX==69,"sold-out exclusion preserves confirmed SHOP and inverse offset");
            check(got.observation.products.isEmpty(),"actual SOLD OUT ticket cannot survive original-core or supplemental product merge (smooth="+smooth+")");
            check(Arrays.equals(copy,image.pixels),"availability recognition cannot mutate shared screenshot");
            check(got.observation.p("close").x==original.p("close").x&&got.observation.railSignature==original.railSignature,"availability exclusion preserves original anchors and rail evidence");
        }
    }
    static void bothProductSources()throws Exception{
        RgbImage shifted=translate(farm(read(root.resolve("integration/shop-availability-tests/fixtures/20261113-soldout-slot-2.png")),true),69);
        Observation trusted=shop("ticket",588,138.5f);int[] rail=trusted.railPixels;
        check(filter(shifted,trusted)==trusted&&trusted.products.isEmpty(),"direct trusted original product is excluded using the same card glyph");
        check(trusted.p("price").x==514&&trusted.p("close").x==738&&trusted.has("sentinel")&&trusted.railPixels==rail&&trusted.railSignature==12345,"filter only removes products, retaining prices, flags and original rail identity");
        // Synthetic: restore the original available title atop this actual sold-out
        // card, retaining its independently photographed SOLD OUT glyph underneath.
        RgbImage supplemented=paste(shifted,templates.get("ticket_word"),588,92);
        Observation empty=new Observation(Observation.Screen.SHOP);empty.width=768;empty.height=355;
        ShopItemMatcher matcher=new ShopItemMatcher(templates);matcher.refine(supplemented,empty);
        check(!empty.products.isEmpty(),"synthetic original title supplies an actual supplemental matcher product before availability filtering");
        filter(supplemented,empty);check(empty.products.isEmpty(),"supplemental fallback products receive the identical SOLD OUT veto");
    }
    static void localityAndAmbiguity()throws Exception{
        RgbImage shifted=translate(farm(read(root.resolve("integration/shop-availability-tests/fixtures/20261113-soldout-slot-2.png")),true),69);
        for(int delta:new int[]{-14,0,14}){Observation o=shop("ticket",588+delta,138.5f);filter(translate(shifted,delta),o);check(o.products.isEmpty(),"same-card SOLD OUT mask follows horizontal goods shift "+delta);}
        Observation neighbors=shop("ticket",588,138.5f);Observation.Product key=new Observation.Product("key",482,138.5f),iron=new Observation.Product("ticket",695,145);neighbors.products.add(key);neighbors.products.add(iron);filter(shifted,neighbors);
        check(neighbors.products.size()==2&&neighbors.products.contains(key)&&neighbors.products.contains(iron),"same row SOLD OUT text cannot suppress adjacent card or legitimate gray iron pixels");
        for(RgbImage uncertain:new RgbImage[]{paint(shifted,550,143,623,161,0xffa79a74),paint(shifted,550,143,586,161,0xffa79a74),paint(shifted,550,150,623,161,0xffa79a74)}){Observation o=shop("ticket",588,138.5f);filter(uncertain,o);check(o.products.size()==1,"erased or partially occluded glyph remains unclassified, not sold out");}
        // Synthetic partly visible card near the viewport edge: the neighboring
        // full label must not be borrowed to classify this partial product.
        Observation clipped=shop("ticket",625,138.5f);filter(shifted,clipped);check(clipped.products.size()==1,"ambiguous clipped neighboring card cannot borrow a visible SOLD OUT label");
        for(int color:new int[]{0xff9b9b9b,0xffa79a74,0xff4d4d4d,0xffdedacb}){Observation o=shop("ticket",588,138.5f);filter(paint(shifted,548,136,625,168,color),o);check(o.products.size()==1,"uniform gray/background color alone cannot mean SOLD OUT");}
        Observation outside=shop("ticket",288,138.5f);filter(translate(shifted,-300),outside);check(outside.products.size()==1,"even exact text outside the confirmed merchant panel cannot veto a product");
        Observation edge=shop("ticket",724,138.5f);filter(translate(shifted,136),edge);check(edge.products.size()==1,"partly clipped right-edge card cannot use a label extending beyond its known merchant region");
        Observation currency=shop("ticket",588,205);filter(shifted,currency);check(currency.products.size()==1,"currency row cannot borrow item overlay evidence");
    }
    static void boundedScaleAndOldSoldOutFrames()throws Exception{
        RgbImage photo=read(root.resolve("integration/shop-availability-tests/fixtures/20261113-soldout-slot-2.png"));
        for(int[] size:new int[][]{{640,296},{960,444},{1170,540}})for(boolean smooth:new boolean[]{true,false}){
            int offset=Math.round(size[0]*105f/1170f);RgbImage scaled=translate(resize(photo,size[0],size[1],smooth),offset);Observation o=shop("ticket",(588-69)*size[0]/768f+offset,138.5f*size[1]/355f);filter(scaled,o);check(o.products.isEmpty(),"positive SOLD OUT label tolerates bounded frame resampling "+size[0]+"x"+size[1]+" smooth="+smooth);
            new ShopViewportAdapter(templates).warmup(size[0],size[1]);Observation warmed=shop("ticket",(588-69)*size[0]/768f+offset,138.5f*size[1]/355f);filter(scaled,warmed);check(warmed.products.isEmpty(),"precomputation and lazy availability results agree across frame scales");
        }
        for(int slot:new int[]{1,2}){
            RgbImage image=farm(read(root.resolve("integration/shop-cache-tests/fixtures/slot-"+slot+".png")),true);Observation original=new Recognizer(templates).inspect(translate(image,69));check(original.products.size()==1,"legacy retained SOLD OUT ticket still reproduces original false positive slot "+slot);Observation got=new ShopViewportAdapter(templates).inspect(image,new Recognizer(templates).inspect(image)).observation;check(got.screen==Observation.Screen.SHOP&&got.products.isEmpty(),"legacy visibly SOLD OUT fixtures must now be excluded slot "+slot);
        }
    }
    static void actualSoldOutKeyLabel()throws Exception{
        RgbImage old=translate(farm(read(root.resolve("integration/shop-cache-tests/fixtures/slot-2.png")),true),69);
        // The retained actual key card visibly has the same SOLD OUT message.
        // A supplied trusted product isolates its availability from key-word OCR.
        Observation key=shop("key",478,138.5f);filter(old,key);check(key.products.isEmpty(),"actual photographed SOLD OUT key label excludes a trusted key on that same card");
    }
    static void availableAndBuyPolicy()throws Exception{
        RgbImage merchant=read(root.resolve("integration/shop-viewport-tests/fixtures/merchant-bilinear.png"));
        for(String type:new String[]{"ticket","key"}){
            RgbImage available=paste(merchant,templates.get(type+"_icon"),407,140);
            ShopViewportAdapter.Result result=new ShopViewportAdapter(templates).inspect(available,new Recognizer(templates).inspect(available));
            check(result.observation.screen==Observation.Screen.SHOP&&result.observation.products.size()==1&&result.observation.products.get(0).type.equals(type),"available original "+type+" icon remains selectable");
            Controller c=new Controller();c.start();check(c.next(100000,result.observation).kind==Action.Kind.SWIPE,"available flow keeps original initial rail reset");check(c.next(101000,result.observation).kind==Action.Kind.SWIPE,"available flow confirms original rail reset");check(type.equals(c.next(102000,result.observation).target),"available "+type+" still selected by original Controller");
            Observation buy=new Observation(Observation.Screen.BUY).item(type).at("price",514,265).at("close",555,77);buy.width=768;buy.height=355;
            check(filter(translate(available,69),buy)==buy&&type.equals(buy.itemType),"BUY cannot receive shop availability suppression");
            check("price".equals(c.next(103000,buy).target)&&"close".equals(c.next(104000,buy).target),"available BUY keeps original price and dismissal sequence");c.next(105000,result.observation);check(c.tickets==(type.equals("ticket")?1:0)&&c.keys==(type.equals("key")?1:0),"available matching return counts exactly one original purchase");
        }
        for(Observation.Screen screen:Observation.Screen.values()){if(screen==Observation.Screen.SHOP)continue;Observation o=new Observation(screen);o.products.add(new Observation.Product("ticket",588,138.5f));check(filter(merchant,o)==o&&o.products.size()==1,"availability scope excludes "+screen);}
    }
    public static void main(String[] args)throws Exception{root=Paths.get(args[0]);for(String name:Files.readAllLines(root.resolve("app/assets/templates/catalog.txt"))){name=name.trim();if(!name.isEmpty()&&!name.startsWith("#"))templates.put(name,read(root.resolve("app/assets/templates/"+name+".png")));}check(Recognizer.class.getProtectionDomain().getCodeSource().getLocation().toString().endsWith("/v105-core-original.jar"),"runtime uses original APK core classes");actualDiagnostic();bothProductSources();localityAndAmbiguity();boundedScaleAndOldSoldOutFrames();actualSoldOutKeyLabel();availableAndBuyPolicy();System.out.println("PASS ShopAvailabilityTest "+checks+" assertions; real SOLD OUT diagnostic + explicit synthetic controls; original APK core");}
}

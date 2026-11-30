package com.cq.popo;

import com.cq.popo.core.*;
import java.awt.image.BufferedImage;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import javax.imageio.ImageIO;

/** Independent synthetic image trials execute production adapter + actual APK core. */
public final class ShopItemIntegrationTest {
    static final Map<String,RgbImage> templates=new HashMap<>();
    static ShopViewportAdapter sharedAdapter;
    static int assertions,failures;
    static final List<String> records=new ArrayList<>(),messages=new ArrayList<>();
    static void check(boolean ok,String why){assertions++;if(!ok)throw new AssertionError(why);}
    static void near(float value,float expected,String why){check(Math.abs(value-expected)<=6,why+" actual="+value+" expected="+expected);}
    static RgbImage read(Path file)throws Exception{BufferedImage im=ImageIO.read(file.toFile());return new RgbImage(im.getWidth(),im.getHeight(),im.getRGB(0,0,im.getWidth(),im.getHeight(),null,0,im.getWidth()));}
    static String q(String value){return "\""+value.replace("\\","\\\\").replace("\"","\\\"").replace("\n","\\n")+"\"";}
    static String describe(Observation o){
        StringBuilder result=new StringBuilder(o.screen.name());
        if(o.screen==Observation.Screen.BUY)return result.append(" item=").append(o.itemType.isEmpty()?"unknown":o.itemType).toString();
        if(o.screen==Observation.Screen.SHOP){result.append(" products=");if(o.products.isEmpty())result.append("none");for(Observation.Product p:o.products)result.append(p.type).append('@').append(Math.round(p.x)).append(',').append(Math.round(p.y)).append(';');}
        return result.toString();
    }
    static RgbImage shifted(RgbImage image){int offset=69;int[] pixels=new int[image.pixels.length];Arrays.fill(pixels,0xff000000);for(int y=0;y<image.height;y++)System.arraycopy(image.pixels,y*image.width,pixels,y*image.width+offset,image.width-offset);return new RgbImage(image.width,image.height,pixels);}
    static Observation baseline(RgbImage image,Observation raw){if(raw.screen==Observation.Screen.BUY)return raw;Observation moved=new Recognizer(templates).inspect(shifted(image));return moved.screen==Observation.Screen.SHOP?moved:raw;}
    static boolean originalPasses(String[] row,Observation o){
        String kind=row[2],type=row[3];
        if(kind.equals("SHOP_POSITIVE"))return o.screen==Observation.Screen.SHOP&&o.products.size()==1&&o.products.get(0).type.equals(type)&&Math.abs(o.products.get(0).x-69-Float.parseFloat(row[4]))<=6&&Math.abs(o.products.get(0).y-Float.parseFloat(row[5]))<=6;
        if(kind.equals("BUY_POSITIVE"))return o.screen==Observation.Screen.BUY&&o.itemType.equals(type);
        if(kind.equals("SHOP_NEGATIVE"))return o.screen==Observation.Screen.SHOP&&o.products.isEmpty();
        if(kind.equals("BUY_NEGATIVE")||kind.equals("BUY_AMBIGUOUS")||kind.equals("TRUSTED_BUY_CONFLICT"))return o.screen==Observation.Screen.BUY&&o.itemType.isEmpty();
        if(kind.equals("TRUSTED_SHOP_CONFLICT")){for(Observation.Product p:o.products)if(Math.abs(p.x-476)<40&&!p.type.equals(type))return false;return o.screen==Observation.Screen.SHOP;}
        if(kind.equals("ARENA_NEGATIVE"))return o.screen==Observation.Screen.RECOVERY;
        return o.screen!=Observation.Screen.SHOP&&o.screen!=Observation.Screen.BUY;
    }
    static String detections(ShopViewportAdapter adapter)throws Exception{
        try{
            java.lang.reflect.Field field=adapter.getClass().getDeclaredField("items");field.setAccessible(true);Object matcher=field.get(adapter);
            List<?> list=(List<?>)matcher.getClass().getMethod("detections").invoke(matcher);List<String> rows=new ArrayList<>();
            for(Object d:list){Class<?> cls=d.getClass();StringBuilder row=new StringBuilder("{");for(String name:new String[]{"template","type","x","y","width","height","score","colorError","correlation"}){
                if(row.length()>1)row.append(',');Object value=cls.getField(name).get(d);row.append(q(name)).append(':').append(value instanceof String?q((String)value):value.toString());
            }rows.add(row.append('}').toString());}
            return "["+String.join(",",rows)+"]";
        }catch(NoSuchFieldException noMatcher){return "[]";}
    }
    static void noPriceForUnverified(Observation buy){
        Observation shop=new Observation(Observation.Screen.SHOP).at("close",738,47);shop.width=768;shop.height=355;shop.railSignature=17;shop.products.add(new Observation.Product("ticket",476,140));
        Controller c=new Controller();c.start();c.next(100000,shop);c.next(102000,shop);
        check(c.next(104000,shop).target.equals("ticket"),"test establishes original pending ticket");
        check(c.next(106000,buy).target.equals("close"),"unknown or ambiguous BUY cannot authorize price action");
        check(c.tickets==0&&c.keys==0,"unverified BUY cannot increment purchase counters");
    }
    static void trial(String[] row,Path cases)throws Exception{
        String id=row[0],kind=row[2],type=row[3];RgbImage image=read(cases.resolve(row[1]));int[] source=image.pixels.clone();
        Observation raw=new Recognizer(templates).inspect(image);
        // Explicit synthetic trusted-state controls exercise contradiction policy;
        // the image still supplies independently rendered opposite foreground.
        if(kind.equals("TRUSTED_BUY_CONFLICT"))raw.item(type);
        long originalStarted=System.nanoTime();Observation originalObservation=baseline(image,raw);String original=describe(originalObservation);boolean originalPassed=originalPasses(row,originalObservation);double originalMillis=(System.nanoTime()-originalStarted)/1000000.0;
        Observation.Point oldClose=raw.p("close"),oldPrice=raw.p("price");
        ShopViewportAdapter adapter=sharedAdapter;long updatedStarted=System.nanoTime();ShopViewportAdapter.Result got=adapter.inspect(image,raw);double updatedMillis=(System.nanoTime()-updatedStarted)/1000000.0;Observation found=got.observation;
        String expected=kind+(!type.isEmpty()?" "+type:"");boolean passed=true;String error="";
        try{
            check(Arrays.equals(source,image.pixels),"adapter never alters the caller's image pixels");
            if(kind.equals("TRUSTED_BUY_CONFLICT")){
                check(found.screen==Observation.Screen.BUY&&got.offsetX==0,"trusted BUY conflict keeps original screen/coordinates");
                check(found.itemType.isEmpty(),"opposite new evidence cannot replace the existing trusted BUY class");noPriceForUnverified(found);
            }else if(kind.equals("TRUSTED_SHOP_CONFLICT")){
                Observation before=baseline(image,new Recognizer(templates).inspect(image));
                check(before.screen==Observation.Screen.SHOP&&before.products.size()==1&&before.products.get(0).type.equals(type),"exact original word establishes the trusted SHOP product");
                check(found.screen==Observation.Screen.SHOP&&got.offsetX==69,"trusted SHOP conflict keeps merchant coordinate system");
                for(Observation.Product p:found.products)if(Math.abs(p.x-476)<40)check(p.type.equals(type),"new opposite evidence cannot append a different class to the same trusted card");
            }else if(kind.startsWith("SHOP_")){
                check(found.screen==Observation.Screen.SHOP,"trusted merchant title remains SHOP");
                check(got.offsetX==69,"SHOP retains request-local inverse translation");
                near(found.p("close").x-got.offsetX,669,"merchant close coordinate retained");
                if(kind.equals("SHOP_POSITIVE")){
                    check(found.products.size()==1,"one visible transformed item produces one unambiguous card, got "+describe(found));
                    Observation.Product product=found.products.get(0);check(product.type.equals(type),"transformed card item type");
                    near(product.x-got.offsetX,Float.parseFloat(row[4]),"transformed card x maps to source");near(product.y,Float.parseFloat(row[5]),"transformed card click y");
                }else check(found.products.isEmpty(),"unrelated goods/background cannot manufacture target products: "+describe(found));
            }else if(kind.startsWith("BUY_")){
                check(raw.screen==Observation.Screen.BUY&&found==raw,"original title gates BUY and retains observation/points");check(got.offsetX==0,"BUY never receives merchant translation");
                check(found.p("close")==oldClose&&found.p("price")==oldPrice,"BUY point objects remain unchanged");
                near(oldClose.x,554,"BUY close x");near(oldClose.y,71,"BUY close y");near(oldPrice.x,514,"BUY price x");near(oldPrice.y,265,"BUY price y");
                if(kind.equals("BUY_POSITIVE"))check(found.itemType.equals(type),"transformed BUY item must be "+type+", got "+found.itemType);
                else {check(found.itemType.isEmpty(),"absent/ambiguous BUY must remain unverified; got "+found.itemType);noPriceForUnverified(found);}
            }else if(kind.equals("ARENA_NEGATIVE"))check(found.screen==Observation.Screen.RECOVERY&&got.offsetX==0,"real arena cannot be adopted as merchant");
            else check(found.screen!=Observation.Screen.SHOP&&found.screen!=Observation.Screen.BUY,"item alone cannot authorize a shop or BUY scene");
        }catch(AssertionError bad){passed=false;error=bad.getMessage();failures++;messages.add(id+": "+error);}
        records.add("{\"id\":"+q(id)+",\"kind\":"+q(kind)+",\"expected\":"+q(expected)+",\"original\":"+q(original)+",\"originalPassed\":"+originalPassed+",\"updated\":"+q(describe(found))+",\"passed\":"+passed+",\"error\":"+q(error)+",\"originalMillis\":"+originalMillis+",\"updatedMillis\":"+updatedMillis+",\"canvasOffsetX\":"+got.offsetX+",\"detections\":"+detections(adapter)+"}");
    }
    static void scope(Path cases)throws Exception{
        RgbImage image=read(cases.resolve("ticket_icon_blue_100.png"));ShopViewportAdapter adapter=new ShopViewportAdapter(templates);
        for(Observation.Screen screen:Observation.Screen.values()){
            if(screen==Observation.Screen.SHOP||screen==Observation.Screen.BUY||screen==Observation.Screen.UNKNOWN||screen==Observation.Screen.RECOVERY)continue;
            Observation untouched=new Observation(screen).at("sentinel",301,123).item("sentinel");untouched.width=768;untouched.height=355;
            ShopViewportAdapter.Result got=adapter.inspect(image,untouched);
            check(got.observation==untouched&&got.offsetX==0,"shop matcher cannot reclassify "+screen);
            check(untouched.itemType.equals("sentinel")&&untouched.products.isEmpty()&&untouched.p("sentinel").x==301,"shop matcher cannot edit "+screen+" evidence");
        }
    }
    public static void main(String[] args)throws Exception{
        Path root=Paths.get(args[0]),manifest=Paths.get(args[1]),result=Paths.get(args[2]);
        for(String name:Files.readAllLines(root.resolve("app/assets/templates/catalog.txt"))){name=name.trim();if(!name.isEmpty()&&!name.startsWith("#"))templates.put(name,read(root.resolve("app/assets/templates/"+name+".png")));}
        sharedAdapter=new ShopViewportAdapter(templates);
        long warming=System.nanoTime();
        try{sharedAdapter.getClass().getMethod("warmup",int.class,int.class).invoke(sharedAdapter,768,355);}catch(NoSuchMethodException oldAdapter){}
        double warmupMillis=(System.nanoTime()-warming)/1000000.0;
        check(Recognizer.class.getProtectionDomain().getCodeSource().getLocation().toString().endsWith("/v105-core-original.jar"),"executes original APK recognizer");
        for(String line:Files.readAllLines(manifest)){if(!line.isEmpty())trial(line.split("\t",-1),manifest.getParent().resolve("cases"));}
        scope(manifest.getParent().resolve("cases"));
        Files.write(result,("{\"imagery\":\"Independent synthetic transformations plus actual merchant/arena resamplings. No live BUY/device result.\",\"warmupMillis\":"+warmupMillis+",\"assertions\":"+assertions+",\"failures\":"+failures+",\"cases\":["+String.join(",",records)+"]}\n").getBytes(StandardCharsets.UTF_8));
        if(failures>0){for(int i=0;i<Math.min(12,messages.size());i++)System.err.println(messages.get(i));throw new AssertionError(failures+" independent image trials failed; results="+result);}
        System.out.println("PASS ShopItemIntegrationTest "+assertions+" assertions / "+records.size()+" independent image trials; production adapter + original APK core");
    }
}

package com.cq.popo;

import com.cq.popo.core.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;

/** Compare all accepted evidence against hash-retained delivered S1 source. */
public final class ShopMatcherEquivalenceTest {
    static int checks,cases,accepted;
    static void check(boolean ok,String why){checks++;if(!ok)throw new AssertionError(why);}
    static final class BaselineLoader extends URLClassLoader {
        BaselineLoader(Path path)throws Exception{super(new URL[]{path.toUri().toURL()},ShopMatcherEquivalenceTest.class.getClassLoader());}
        @Override protected synchronized Class<?> loadClass(String name,boolean resolve)throws ClassNotFoundException{
            if(name.startsWith("com.cq.popo.ShopItemMatcher")||name.startsWith("com.cq.popo.ShopViewportAdapter")){
                Class<?> type=findLoadedClass(name);if(type==null)type=findClass(name);if(resolve)resolveClass(type);return type;
            }
            return super.loadClass(name,resolve);
        }
    }
    static Object matcher(Object adapter)throws Exception{Field f=adapter.getClass().getDeclaredField("items");f.setAccessible(true);return f.get(adapter);}
    static String detections(Object adapter)throws Exception{
        Object matcher=matcher(adapter);List<?> found=(List<?>)matcher.getClass().getMethod("detections").invoke(matcher);StringBuilder text=new StringBuilder();
        for(Object d:found){accepted++;for(String name:new String[]{"template","type","x","y","width","height","score","colorError","correlation"}){Object value=d.getClass().getField(name).get(d);text.append(value instanceof Float?Integer.toHexString(Float.floatToIntBits((Float)value)):value).append('/');}text.append(';');}
        return text.toString();
    }
    static Object inspect(Object adapter,RgbImage image,String trusted)throws Exception{
        Observation raw=new Recognizer(ShopCacheTest.templates).inspect(image);if(!trusted.isEmpty())raw.item(trusted);
        return adapter.getClass().getMethod("inspect",RgbImage.class,Observation.class).invoke(adapter,image,raw);
    }
    static Observation observation(Object result)throws Exception{return (Observation)result.getClass().getField("observation").get(result);}
    static String describe(Object result)throws Exception{
        Observation o=observation(result);return o.screen+"/"+o.itemType+"/"+ShopCacheTest.products(o)+"/"+Float.floatToIntBits(result.getClass().getField("offsetX").getFloat(result));
    }
    static Observation compare(String id,RgbImage image,String trusted,Object baseline,ShopViewportAdapter optimized)throws Exception{
        Object before=inspect(baseline,image,trusted),after=inspect(optimized,image,trusted);
        check(describe(before).equals(describe(after)),id+" retains original accepted screen/type/products/coordinates");
        check(detections(baseline).equals(detections(optimized)),id+" retains every detection and exact score/error/correlation float bit");cases++;return observation(after);
    }
    public static void main(String[] args)throws Exception{
        Path root=Paths.get(args[0]),manifest=Paths.get(args[1]);
        for(String name:Files.readAllLines(root.resolve("app/assets/templates/catalog.txt"))){name=name.trim();if(!name.isEmpty()&&!name.startsWith("#"))ShopCacheTest.templates.put(name,ShopCacheTest.read(root.resolve("app/assets/templates/"+name+".png")));}
        try(BaselineLoader loader=new BaselineLoader(Paths.get(args[2]))){
            Object baseline=loader.loadClass("com.cq.popo.ShopViewportAdapter").getConstructor(Map.class).newInstance(ShopCacheTest.templates);baseline.getClass().getMethod("warmup",int.class,int.class).invoke(baseline,768,355);
            ShopViewportAdapter optimized=new ShopViewportAdapter(ShopCacheTest.templates);optimized.warmup(768,355);
            for(String line:Files.readAllLines(manifest)){if(line.isEmpty())continue;String[] row=line.split("\t",-1);compare(row[0],ShopCacheTest.read(manifest.getParent().resolve("cases").resolve(row[1])),row[2].equals("TRUSTED_BUY_CONFLICT")?row[3]:"",baseline,optimized);}
            check(cases==67,"compares all 67 retained independent image control trials");
            boolean passing=false,rejected=false;RgbImage source=ShopCacheTest.read(manifest.getParent().resolve("cases/ticket_icon_blue_100.png"));
            for(int noise=0;noise<=120;noise+=12){int[] pixels=source.pixels.clone();for(int y=118;y<164;y++)for(int x=385;x<430;x++){int i=y*768+x,rgb=pixels[i],r=Math.min(255,(rgb>>16&255)+noise),g=Math.max(0,(rgb>>8&255)-noise);pixels[i]=0xff000000|r<<16|g<<8|rgb&255;}
                Observation found=compare("synthetic score-boundary color perturbation "+noise,new RgbImage(768,355,pixels),"",baseline,optimized);passing|=!found.products.isEmpty();rejected|=found.products.isEmpty();}
            check(passing&&rejected,"synthetic color perturbations cover both accepted and rejected score sides");
        }
        System.out.println("PASS ShopMatcherEquivalenceTest "+checks+" checks / "+cases+" cases / "+accepted+" accepted evidence records compared; actual original core + retained S1 exhaustive matcher");
    }
}

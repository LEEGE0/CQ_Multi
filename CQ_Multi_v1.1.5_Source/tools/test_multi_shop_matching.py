#!/usr/bin/env python3
"""Test foreground/size tolerant merchant matching against the original APK core.

Fixtures made here are explicitly synthetic transformations of shipped templates.
The genuine merchant/arena captures remain separate negative controls. --baseline
runs exactly the original recognizer's product collection, without the new matcher.
"""
from pathlib import Path
import json, os, shutil, subprocess, sys
from PIL import Image
from collections import deque

ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/shop-matching-tests'
OUT.mkdir(parents=True,exist_ok=True)
FIX=OUT/'fixtures';FIX.mkdir(exist_ok=True)

def subject_mask(name, im):
    # Preserve the actual object including dim key structure. A bright-pixel-only
    # cutout amputates the key shaft/ring and is not a valid whole-item fixture.
    if name.endswith('_word'):
        mask=Image.new('L',im.size)
        mask.putdata([255 if min(p)>=118 and max(p)-min(p)<=75 else 0 for p in im.get_flattened_data()])
        return mask
    w,h=im.size;removed=set();queue=deque()
    def background(x,y):
        r,g,b=im.getpixel((x,y));return r-g>6 and g-b>6 or max(r,g,b)<100
    for y in range(h):
        for x in range(w):
            if (x in (0,w-1) or y in (0,h-1)) and background(x,y):removed.add((x,y));queue.append((x,y))
    while queue:
        x,y=queue.popleft()
        for nx,ny in ((x-1,y),(x+1,y),(x,y-1),(x,y+1)):
            if 0<=nx<w and 0<=ny<h and (nx,ny) not in removed and background(nx,ny):removed.add((nx,ny));queue.append((nx,ny))
    mask=Image.new('L',im.size,255)
    for xy in removed:mask.putpixel(xy,0)
    return mask

cases=[]
def fixture(name,template,sx=1,sy=1,bg=(25,45,80),screen='SHOP',filter='nearest',negative=False,ambiguous=False):
    im=Image.open(ROOT/'app/assets/templates'/f'{template}.png').convert('RGB')
    mask=subject_mask(template,im)
    if negative:
        im=Image.new('RGB',im.size,bg)
    else:
        canvas=Image.new('RGB',im.size,bg);canvas.paste(im,(0,0),mask);im=canvas
    size=(round(im.width*sx),round(im.height*sy))
    im=im.resize(size,Image.Resampling.NEAREST if filter=='nearest' else Image.Resampling.BILINEAR)
    frame=Image.new('RGB',(768,355),(40,30,50))
    cx,cy=(476,145) if screen=='SHOP' else (250,168)
    if '_word' in template:cx,cy=(476,93) if screen=='SHOP' else (390,116)
    left,top=cx-size[0]//2,cy-size[1]//2
    frame.paste(im,(left,top));frame.save(FIX/f'{name}.png')
    cases.append(dict(name=name,template=template,screen=screen,type='key' if 'key' in template else 'ticket',x=left+size[0]/2,y=top+size[1]/2+(47 if screen=='SHOP' and '_word' in template else 0),width=size[0],height=size[1],positive=not negative and not ambiguous))

# Include nominal foreground-only examples and independent-axis boundary cases.
for template in ('ticket_icon','key_icon','ticket_word','key_word','buy_ticket_icon','buy_key_icon','buy_ticket_word','buy_key_word'):
    screen='BUY' if template.startswith('buy_') else 'SHOP'
    for label,sx,sy,bg,f in [('background',1,1,(25,45,80),'nearest'),('light_080',.8,.8,(226,222,210),'bilinear'),('small',.7,.7,(120,40,90),'nearest'),('large',1.5,1.5,(60,85,105),'bilinear'),('wide',1.5,.7,(85,30,20),'bilinear'),('tall',.7,1.5,(45,60,100),'nearest'),('holdout_083_113',.83,1.13,(100,55,95),'bilinear'),('holdout_137_097',1.37,.97,(15,75,110),'nearest')]:
        fixture(template+'-'+label,template,sx,sy,bg,screen,f)
for template,bg in [('ticket_icon',(100,200,45)),('key_icon',(220,220,220)),('ticket_word',(235,235,220)),('buy_key_icon',(220,220,220))]:
    fixture('flat-'+template,template,bg=bg,screen='BUY' if template.startswith('buy_') else 'SHOP',negative=True)
for template in ('ticket_icon','key_icon','buy_ticket_word','buy_key_word'):
    fixture('tiny-'+template,template,.35,.35,(25,45,80),'BUY' if template.startswith('buy_') else 'SHOP',ambiguous=True)
(FIX/'cases.json').write_text(json.dumps(cases,indent=2))

JAVA=r'''
package com.cq.popo;
import com.cq.popo.core.*;
import java.awt.image.BufferedImage;
import java.nio.file.*;
import java.util.*;
import java.lang.reflect.*;
import javax.imageio.ImageIO;
public final class ShopMatchingTest {
 static int checks,failures; static Map<String,RgbImage> templates=new HashMap<>(); static Object matcher;static Path root,out;
 static RgbImage read(Path p)throws Exception{BufferedImage im=ImageIO.read(p.toFile());return new RgbImage(im.getWidth(),im.getHeight(),im.getRGB(0,0,im.getWidth(),im.getHeight(),null,0,im.getWidth()));}
 static void check(boolean ok,String message){checks++;if(!ok){failures++;System.out.println("FAIL "+message);}}
 static Observation refine(RgbImage im,Observation known)throws Exception{
   if(matcher!=null)return (Observation)matcher.getClass().getMethod("refine",RgbImage.class,Observation.class).invoke(matcher,im,known);
   Recognizer r=new Recognizer(templates);Field f=Recognizer.class.getDeclaredField("frame");f.setAccessible(true);f.set(r,im);if(known.screen==Observation.Screen.SHOP){Method m=Recognizer.class.getDeclaredMethod("addProducts",Observation.class,String.class,String.class);m.setAccessible(true);m.invoke(r,known,"ticket_word","ticket");m.invoke(r,known,"key_word","key");}else if(known.screen==Observation.Screen.BUY){Method m=Recognizer.class.getDeclaredMethod("scaled",String.class,float.class,float.class,float.class,float.class,float.class);m.setAccessible(true);for(String n:new String[]{"buy_ticket_word","buy_key_word","buy_ticket_icon","buy_key_icon"}){boolean word=n.endsWith("word");Object hit=m.invoke(r,n,word?.41f:.25f,word?.29f:.37f,word?.62f:.42f,word?.37f:.59f,word?.91f:.94f);if(hit!=null){known.item(n.contains("ticket")?"ticket":"key");break;}}}
   return known;
 }
 static void transformed(String name,String type,Observation.Screen screen,boolean positive,float x,float y)throws Exception{
   RgbImage im=read(out.resolve("fixtures/"+name+".png"));Observation known=new Observation(screen);known.width=768;known.height=355;known.at("price",514,265).at("sentinel",19,27).flag("sentinel");
   long start=System.nanoTime();Observation got=refine(im,known);long elapsed=(System.nanoTime()-start)/1000000;
   check(got==known&&got.screen==screen,name+" keeps confirmed screen identity");check(got.p("price").x==514&&got.p("sentinel").y==27&&got.has("sentinel"),name+" keeps other recognition fields");
   if(screen==Observation.Screen.SHOP){Observation.Product found=null;for(Observation.Product p:got.products)if(type.equals(p.type))found=p;
     check(positive?found!=null:got.products.isEmpty(),name+" "+(positive?"finds transformed foreground":"rejects flat color"));
     if(found!=null&&positive){check(Math.abs(found.x-x)<=4&&Math.abs(found.y-y)<=5,name+" keeps tap center semantics: "+found.x+","+found.y+" expected "+x+","+y);check(found.key().equals(type+":"+Math.round(found.x/18)),name+" retains original product key semantics");}
   }else check(positive?type.equals(got.itemType):(got.itemType==null||got.itemType.isEmpty()),name+" "+(positive?"identifies BUY foreground":"rejects flat BUY color"));
   if(matcher!=null){for(Object d:(List<?>)matcher.getClass().getMethod("detections").invoke(matcher)){Class<?> c=d.getClass();System.out.println("HIT "+name+" "+c.getField("template").get(d)+" xy="+c.getField("x").get(d)+","+c.getField("y").get(d)+" wh="+c.getField("width").get(d)+","+c.getField("height").get(d)+" error="+c.getField("colorError").get(d)+" corr="+c.getField("correlation").get(d));}}
   System.out.println("CASE "+name+" item="+got.itemType+" products="+got.products.size()+" elapsedMs="+elapsed);
 }
 static void realNegatives()throws Exception{for(String scene:new String[]{"merchant","arena"})for(String filter:new String[]{"bilinear","nearest"}){
   RgbImage raw=read(root.resolve("integration/shop-viewport-tests/fixtures/"+scene+"-"+filter+".png"));int[] p=new int[raw.pixels.length];Arrays.fill(p,0xff000000);for(int y=0;y<raw.height;y++)System.arraycopy(raw.pixels,y*raw.width,p,y*raw.width+69,raw.width-69);RgbImage im=new RgbImage(raw.width,raw.height,p);
   Observation got=refine(im,new Observation(Observation.Screen.SHOP));check(got.products.isEmpty(),"real unrelated "+scene+"-"+filter+" goods reject");if(matcher!=null)for(Object d:(List<?>)matcher.getClass().getMethod("detections").invoke(matcher)){Class<?> c=d.getClass();System.out.println("REALHIT "+scene+"-"+filter+" "+c.getField("template").get(d)+" xy="+c.getField("x").get(d)+","+c.getField("y").get(d)+" wh="+c.getField("width").get(d)+","+c.getField("height").get(d)+" error="+c.getField("colorError").get(d)+" corr="+c.getField("correlation").get(d));}
 }}
 static void scope()throws Exception{RgbImage im=read(out.resolve("fixtures/ticket_icon-background.png"));for(Observation.Screen s:Observation.Screen.values()){if(s==Observation.Screen.SHOP||s==Observation.Screen.BUY)continue;Observation old=new Observation(s).item("sentinel");Observation got=refine(im,old);check(got==old&&got.products.isEmpty()&&"sentinel".equals(got.itemType),"scope "+s);}
 Observation wrongBuy=new Observation(Observation.Screen.BUY).item("key");refine(read(out.resolve("fixtures/buy_ticket_icon-background.png")),wrongBuy);check("".equals(wrongBuy.itemType),"trusted BUY key and new ticket disagreement clears item");
 Observation wrongShop=new Observation(Observation.Screen.SHOP);wrongShop.products.add(new Observation.Product("key",476,145));refine(im,wrongShop);check(wrongShop.products.size()==1&&wrongShop.products.get(0).type.equals("key"),"new opposite SHOP type cannot replace or duplicate a trusted card");
 if(matcher!=null){int[] pixels=new int[33*29];java.util.Arrays.fill(pixels,0xff222222);for(int y=3;y<26;y++)for(int x=3;x<30;x++)pixels[y*33+x]=0xff64c82d;
 Map<String,RgbImage> flatTemplates=new HashMap<String,RgbImage>();flatTemplates.put("ticket_icon",new RgbImage(33,29,pixels));Object flatMatcher=Class.forName("com.cq.popo.ShopItemMatcher").getConstructor(Map.class).newInstance(flatTemplates);
 int[] textured=new int[768*355];java.util.Arrays.fill(textured,0xff222222);for(int y=0;y<29;y++)for(int x=0;x<33;x++){int rgb=pixels[y*33+x];if(rgb==0xff64c82d)rgb+=((x+y)%2==0?5:-5)<<8;textured[(131+y)*768+460+x]=rgb;}
 Observation degenerate=(Observation)flatMatcher.getClass().getMethod("refine",RgbImage.class,Observation.class).invoke(flatMatcher,new RgbImage(768,355,textured),new Observation(Observation.Screen.SHOP));check(degenerate.products.isEmpty(),"constant foreground cannot create NaN correlation evidence");}
 Observation prior=new Observation(Observation.Screen.SHOP);prior.products.add(new Observation.Product("ticket",476,145));refine(im,prior);check(prior.products.size()==1&&prior.products.get(0).x==476,"trusted legacy product is retained and deduplicated");
 }
 public static void main(String[] args)throws Exception{root=Paths.get(args[0]);out=Paths.get(args[1]);for(String n:Files.readAllLines(root.resolve("app/assets/templates/catalog.txt"))){n=n.trim();if(!n.isEmpty()&&!n.startsWith("#"))templates.put(n,read(root.resolve("app/assets/templates/"+n+".png")));}
 try{matcher=Class.forName("com.cq.popo.ShopItemMatcher").getConstructor(Map.class).newInstance(templates);}catch(ClassNotFoundException noMatcher){}
 '''
for c in cases:
    JAVA+=f' transformed("{c["name"]}","{c["type"]}",Observation.Screen.{c["screen"]},{str(c["positive"]).lower()},{c["x"]}f,{c["y"]}f);\n'
JAVA+='realNegatives();scope();System.out.println((failures==0?"PASS":"FAIL")+" ShopMatchingTest checks="+checks+" failures="+failures);if(failures>0)System.exit(1);}\n}\n'
source=OUT/'src/com/cq/popo/ShopMatchingTest.java';source.parent.mkdir(parents=True,exist_ok=True);source.write_text(JAVA)
classes=OUT/('baseline' if '--baseline' in sys.argv else 'classes');classes.mkdir(exist_ok=True)
java=str(Path(shutil.which('java')).resolve());jar=ROOT/'integration/shop-viewport-tests/provenance/v105-core-original.jar'
signatures=OUT/'signatures';signatures.mkdir(exist_ok=True)
stubs=[ROOT/'integration/stubs/com/cq/popo/core'/n for n in ('RgbImage.java','Observation.java','Recognizer.java','Controller.java','Action.java')]
stubs+=list((ROOT/'integration/shop-viewport-tests/signatures').rglob('*.java'))
subprocess.run([java,'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-d',str(signatures),*map(str,stubs)],check=True)
sources=[str(source)]
matcher=ROOT/'integration/java/com/cq/popo/ShopItemMatcher.java'
if matcher.exists() and '--baseline' not in sys.argv:sources.append(str(matcher))
subprocess.run([java,'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-cp',str(signatures),'-d',str(classes),*sources],check=True)
subprocess.run([java,'-Xverify:all','-Djava.awt.headless=true','-cp',str(jar)+os.pathsep+str(classes),'com.cq.popo.ShopMatchingTest',str(ROOT),str(OUT)],check=True)

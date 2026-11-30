import com.cq.popo.core.*;
import java.awt.image.BufferedImage;
import java.nio.file.*;
import java.lang.reflect.*;
import java.util.*;
import javax.imageio.ImageIO;

public final class DelegateCoreProbe {
  static int checks;
  static void check(boolean ok,String message){checks++;if(!ok)throw new AssertionError(message);}
  static boolean attempted(Controller c)throws Exception{Field f=Controller.class.getDeclaredField("maximumAttempted");f.setAccessible(true);return f.getBoolean(c);}
  static Observation prepared(boolean withMax,boolean verified){
    Observation o=new Observation(Observation.Screen.DELEGATE).flag("merchantOn").flag("boostOn").at("merchantCheck",292,211.5f).at("boostCheck",312,252).at("start",424,309.5f);o.width=768;o.height=355;
    if(withMax)o.at("max",486,144.5f);if(verified)o.flag("maxOn");return o;
  }
  static void print(String scenario,int step,Controller c,Observation o,Action a)throws Exception{
    System.out.printf(Locale.ROOT,"%s step%d maxOn=%s maximumAttempted=%s kind=%s target='%s' (%.3f,%.3f)->(%.3f,%.3f) duration=%d delay=%d message=%s%n",scenario,step,o.has("maxOn"),attempted(c),a.kind,a.target,a.x,a.y,a.x2,a.y2,a.duration,a.delay,a.message);
  }
  static void sequence(String scenario,boolean cancel,boolean unavailable)throws Exception{
    Controller c=new Controller();c.start();Observation o=prepared(true,false);Action a=c.next(100000,o);print(scenario,1,c,o,a);
    check(a.kind==Action.Kind.SWIPE&&a.target.isEmpty()&&a.duration==520&&a.delay==1400,"actual core proposes the 520ms untargeted maximum swipe");
    check(attempted(c),"proposal marks maximumAttempted before dispatch or completion");
    if(cancel)c.onActionCancelled(a);if(unavailable)c.onUnavailable();
    Action b=c.next(102000,o);print(scenario,2,c,o,b);
    check(b.kind==Action.Kind.TAP&&b.target.equals("start")&&!o.has("maxOn"),"unchanged not-max observation starts anyway");
  }
  static RgbImage read(Path p)throws Exception{BufferedImage im=ImageIO.read(p.toFile());return new RgbImage(im.getWidth(),im.getHeight(),im.getRGB(0,0,im.getWidth(),im.getHeight(),null,0,im.getWidth()));}
  static void paste(int[] p,int w,RgbImage template,int left,int top){for(int y=0;y<template.height;y++)System.arraycopy(template.pixels,y*template.width,p,(top+y)*w+left,template.width);}
  static void green(int[] p,int w,int x,int y,int size){for(int yy=y;yy<y+size;yy++)for(int xx=x;xx<x+size;xx++)p[yy*w+xx]=0xff00ff00;}
  static void syntheticRecognizer(Path root)throws Exception{
    Map<String,RgbImage> t=new HashMap<>();for(String n:Files.readAllLines(root.resolve("app/assets/templates/catalog.txt"))){n=n.trim();if(!n.isEmpty()&&!n.startsWith("#"))t.put(n,read(root.resolve("app/assets/templates/"+n+".png")));}
    int[] pixels=new int[768*355];Arrays.fill(pixels,0xff101010);paste(pixels,768,t.get("delegate_title"),347,45);paste(pixels,768,t.get("merchant_label"),310,205);paste(pixels,768,t.get("boost_label"),330,245);paste(pixels,768,t.get("delegate_start"),405,300);green(pixels,768,288,207,9);green(pixels,768,308,248,9);
    Recognizer r=new Recognizer(t);Observation o=r.inspect(new RgbImage(768,355,pixels));
    System.out.println("synthetic-delegate screen="+o.screen+" flags="+o.flags+" max="+o.p("max").x+","+o.p("max").y+" start="+o.p("start").x+","+o.p("start").y);
    check(o.screen==Observation.Screen.DELEGATE&&o.has("merchantOn")&&o.has("boostOn")&&!o.has("maxOn"),"actual recognizer supplies configured but unverified delegate observation");
    Controller c=new Controller();c.start();Action a=c.next(200000,o);print("recognizer-unverified",1,c,o,a);c.onActionCancelled(a);Action b=c.next(202000,r.inspect(new RgbImage(768,355,pixels)));print("recognizer-unverified",2,c,o,b);check(b.target.equals("start"),"actual recognized unchanged pixels start after refused swipe");
    green(pixels,768,483,141,6);Observation greenMax=r.inspect(new RgbImage(768,355,pixels));
    System.out.println("synthetic-green-max screen="+greenMax.screen+" flags="+greenMax.flags+" (6x6 green patch, no numeric count OCR)");check(greenMax.has("maxOn"),"maxOn is existing local green-color evidence rather than count OCR");
  }
  public static void main(String[] args)throws Exception{
    System.out.println("Controller origin="+Controller.class.getProtectionDomain().getCodeSource().getLocation());
    sequence("completed-or-ineffective",false,false);sequence("cancelled-or-refused",true,false);sequence("source-unavailable",false,true);
    Controller c=new Controller();c.start();Observation o=prepared(false,false);Action a=c.next(300000,o);print("missing-max-point",1,c,o,a);check(a.target.equals("start"),"missing max point also falls through to start");
    c=new Controller();c.start();o=prepared(true,true);a=c.next(300000,o);print("visually-max",1,c,o,a);check(a.target.equals("start"),"already max retains start behavior");
    syntheticRecognizer(Paths.get(args[0]));System.out.println("PASS investigation checks="+checks);
  }
}

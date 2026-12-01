package com.cq.popo;
import com.cq.popo.core.*;
import java.awt.image.BufferedImage;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;
import javax.imageio.ImageIO;
/** Real fixtures are untouched; all changed clocks/pixels and seeded controller latches are synthetic. */
public final class TownMerchantTest {
 static int assertions;static Path root,fixtures;static Map<String,RgbImage> templates=new HashMap<>();
 static void check(boolean v,String msg){assertions++;if(!v)throw new AssertionError(msg);}
 static RgbImage read(Path p)throws Exception{BufferedImage b=ImageIO.read(p.toFile());int w=b.getWidth(),h=b.getHeight();return new RgbImage(w,h,b.getRGB(0,0,w,h,null,0,w));}
 static Object adapter()throws Exception{try{return Class.forName("com.cq.popo.TownMerchantAdapter").getConstructor(Map.class).newInstance(templates);}catch(ClassNotFoundException missing){return null;}}
 static Observation refine(Object a,RgbImage i,Observation o)throws Exception{return a==null?o:(Observation)a.getClass().getMethod("refine",RgbImage.class,Observation.class).invoke(a,i,o);}
 static RgbImage fill(RgbImage i,int x,int y,int w,int h,int color){int[]p=i.pixels.clone();for(int yy=y;yy<y+h;yy++)Arrays.fill(p,yy*i.width+x,yy*i.width+x+w,color);return new RgbImage(i.width,i.height,p);}
 static int timerLeft(String kind){return kind.equals("direct")?517:493;}
 static int timerWidth(String kind){return kind.equals("direct")?44:36;}
 static RgbImage noTimer(RgbImage i,String kind){return fill(i,timerLeft(kind)-3,135,timerWidth(kind)+7,20,0xff88d2e3);}
 static void inside(Action a,String kind,String reason){check(a.kind==Action.Kind.TAP&&"popo".equals(a.target),reason+" popo TAP, got "+a.kind+"/"+a.target);float l=kind.equals("direct")?510:486,r=kind.equals("direct")?572:544;check(a.x>=l&&a.x<=r&&a.y>=190&&a.y<=245,reason+" point must be inside large merchant, got "+a.x+","+a.y);}
 static void actualPhoto()throws Exception{
  for(String kind:new String[]{"direct","fitted"})for(String filter:new String[]{"nearest","bilinear"}){
   RgbImage i=read(fixtures.resolve(kind+"-"+filter+".png"));int[]before=i.pixels.clone();Object a=adapter();Recognizer core=new Recognizer(templates);Observation raw=core.inspect(i),o=refine(a,i,raw);
   check(o.screen==Observation.Screen.TOWN,kind+"/"+filter+" real photo must recover TOWN; got "+o.screen);
   check(o.has("timer")&&o.p("popo")!=null,kind+"/"+filter+" actual12:27 must produce timer and merchant");
   check(Arrays.equals(before,i.pixels),"adapter must not mutate captured pixels");
   Controller c=new Controller();c.start();Action first=c.next(100000,o);check(first.kind==Action.Kind.NONE,"first capture must retain original stable-sample WAIT");
   Observation second=refine(a,i,core.inspect(i));inside(c.next(100500,second),kind,kind+"/"+filter+" second capture");
  }
 }
 static void actualHostFarm()throws Exception{
  for(String kind:new String[]{"wide","fit"})for(String filter:new String[]{"nearest","bilinear"}){
   RgbImage i=read(fixtures.resolve("host-"+kind+"-"+filter+".png"));Object a=adapter();Observation raw=new Recognizer(templates).inspect(i),o=refine(a,i,raw);
   check(o.screen==Observation.Screen.TOWN&&o.has("merchantTimer")&&o.p("popo")!=null,"exact host farm "+kind+"/"+filter+" must supply countdown merchant");Controller c=new Controller();c.start();check(c.next(100000,o).kind==Action.Kind.NONE,"host first capture retains stable-sample WAIT");inside(c.next(100500,refine(a,i,new Recognizer(templates).inspect(i))),kind.equals("wide")?"direct":"fitted","actual host farm "+kind+"/"+filter);
   RgbImage removed=noTimer(i,kind.equals("wide")?"direct":"fitted");Observation absent=refine(a,removed,new Recognizer(templates).inspect(removed));check(absent.screen==Observation.Screen.TOWN&&!absent.has("timer")&&!absent.has("merchantTimer")&&absent.p("popo")==null,"actual host farm EVENT/bakery must fail after timer removal "+kind+"/"+filter);
  }
 }
 static final String[] DIGITS={"111101101101111","010010010010010","111001111100111","111001111001111","101101111001001","111100111001111","111100111101111","111001001001001","111101111101111","111101111001111"};
 /** Explicit synthetic digit strokes, not claims that these times were photographed. */
 static RgbImage clock(RgbImage image,String kind,String digits){int l=timerLeft(kind),w=timerWidth(kind),t=139,h=12;RgbImage i=fill(image,l,t,w,h,0xffeb4130);int[]p=i.pixels.clone();double[][]slots={{.17,.27},{.28,.43},{.50,.64},{.67,.82}};
  for(int n=0;n<4;n++){char ch=digits.charAt(n);if(ch==' ')continue;String s=DIGITS[ch-'0'];int x0=l+(int)Math.floor(w*slots[n][0]),x1=l+(int)Math.floor(w*slots[n][1]);if(n==1)x1=Math.min(x1,l+Math.round(w*.455f)-2);for(int y=3;y<=9;y++)for(int x=x0;x<=x1;x++){int gy=(y-3)*5/7,gx=(x-x0)*3/(x1-x0+1);if(s.charAt(gy*3+gx)=='1')p[(t+y)*i.width+x]=0xfff6eada;}}
  int cx=l+Math.round(w*.455f);p[(t+4)*i.width+cx]=0xfff6eada;p[(t+5)*i.width+cx]=0xfff6eada;p[(t+7)*i.width+cx]=0xfff6eada;return new RgbImage(i.width,i.height,p);
 }
 static void syntheticClockChanges()throws Exception{
  for(String kind:new String[]{"direct","fitted"}){RgbImage real=read(fixtures.resolve(kind+"-bilinear.png"));Object a=adapter();for(String digits:new String[]{"1111","0000","0959","2341","5900"," 959"}){
   RgbImage i=clock(real,kind,digits); // Nearby text is deliberately changed outside the pill.
   i=fill(i,310,180,40,7,0xfff6eada);Observation o=refine(a,i,new Observation(Observation.Screen.TOWN).at("townStart",591,303));
   check(o.has("timer")&&o.p("popo")!=null,"synthetic "+kind+" changing clock "+digits+" must validate");Controller c=new Controller();c.start();c.next(100000,o);inside(c.next(100500,o),kind,"synthetic clock "+digits);
  }}
 }
 static void centeredMss()throws Exception{
  Object a=adapter();for(String kind:new String[]{"direct","fitted"})for(String shape:new String[]{"fixed-center","shrink"}){
   RgbImage i=read(fixtures.resolve("synthetic-"+kind+"-actual-font-2m27s-"+shape+".png"));Observation o=refine(a,i,new Recognizer(templates).inspect(i));
   check(o.has("merchantTimer")&&o.p("popo")!=null,"synthetic centered/shrunken actual-font M:SS countdown "+kind+"/"+shape+" must validate");Controller c=new Controller();c.start();c.next(100000,o);inside(c.next(100500,o),kind,"centered M:SS "+shape);
  }
 }
 static void negativesAndIdentity()throws Exception{
  Object a=adapter();for(String kind:new String[]{"direct","fitted"}){RgbImage i=read(fixtures.resolve(kind+"-nearest.png"));RgbImage removed=noTimer(i,kind);Observation no=refine(a,removed,new Recognizer(templates).inspect(removed));
   check(no.screen==Observation.Screen.TOWN,"timer absence must still recover TOWN for "+kind);check(!no.has("timer")&&no.p("popo")==null,"EVENT and bakery must not supply merchant after timer removal");
   RgbImage flat=fill(removed,timerLeft(kind),139,timerWidth(kind),12,0xffeb4130);Observation blank=new Observation(Observation.Screen.TOWN).at("townStart",591,303);check(refine(a,flat,blank)==blank,"flat red pill must not invent timer");
   RgbImage noColon=clock(removed,kind,"0959");noColon=fill(noColon,timerLeft(kind)+(int)(timerWidth(kind)*.42f),142,(int)(timerWidth(kind)*.50f)-(int)(timerWidth(kind)*.42f)+1,7,0xffeb4130);check(refine(a,noColon,blank)==blank,"four nearby numeric strokes without a colon cannot supply countdown");
   RgbImage bar=fill(flat,timerLeft(kind)+6,142,timerWidth(kind)-12,7,0xfff6eada);check(refine(a,bar,blank)==blank,"a solid pale text bar inside red pill cannot supply countdown");
   // A second exact countdown is ambiguous; do not manufacture a merchant point.
   int[]p=i.pixels.clone();for(int y=0;y<12;y++)System.arraycopy(i.pixels,(139+y)*i.width+timerLeft(kind),p,(139+y)*i.width+350,timerWidth(kind));Observation amb=new Observation(Observation.Screen.TOWN);check(refine(a,new RgbImage(i.width,i.height,p),amb)==amb,"two valid countdowns must preserve raw observation");
  }
  RgbImage i=read(fixtures.resolve("direct-bilinear.png"));for(Observation.Screen s:Observation.Screen.values()){if(s==Observation.Screen.TOWN||s==Observation.Screen.UNKNOWN)continue;Observation raw=new Observation(s).at("sentinel",45,67).flag("sentinel");check(refine(a,i,raw)==raw,"known "+s+" must preserve exact raw identity and popup priority");}
  int[]black=new int[768*355];Observation unknown=new Observation(Observation.Screen.UNKNOWN);check(refine(a,new RgbImage(768,355,black),unknown)==unknown,"flat frame must not become town");
  // Explicit legacy-skin observation: no new countdown evidence must preserve existing behavior exactly.
  Observation old=new Observation(Observation.Screen.TOWN).flag("timer").flag("leftEnd").at("popo",120,200).at("townStart",636,303);check(refine(a,new RgbImage(768,355,black),old)==old,"legacy TOWN flags and point retained when supplement has no countdown");
 }

 /** Explicit synthetic H:MM:SS pill (not photographed): its colons sit off the strict MM:SS slots, so only the changing-clock path can accept it. */
 static RgbImage wideClock(RgbImage image,int l,int t,String digits){int w=60,h=12;RgbImage i=fill(image,l,t,w,h,0xffeb4130);int[]p=i.pixels.clone();int[]x0s={l+5,l+18,l+26,l+39,l+47};
  for(int n=0;n<5;n++){String s=DIGITS[digits.charAt(n)-'0'];for(int y=3;y<=9;y++)for(int x=x0s[n];x<x0s[n]+6;x++){int gy=(y-3)*5/7,gx=(x-x0s[n])/2;if(s.charAt(gy*3+gx)=='1')p[(t+y)*i.width+x]=0xfff6eada;}}
  for(int cx:new int[]{l+14,l+35}){p[(t+4)*i.width+cx]=0xfff6eada;p[(t+5)*i.width+cx]=0xfff6eada;p[(t+7)*i.width+cx]=0xfff6eada;p[(t+8)*i.width+cx]=0xfff6eada;}return new RgbImage(i.width,i.height,p);
 }
 static boolean layout(String method,RgbImage i,int l,int t)throws Exception{java.lang.reflect.Method m=TownMerchantAdapter.class.getDeclaredMethod(method,RgbImage.class,int.class,int.class,int.class,int.class);m.setAccessible(true);return (Boolean)m.invoke(null,i,l,t,60,12);}
 static void changingClock()throws Exception{
  RgbImage base=noTimer(read(fixtures.resolve("direct-bilinear.png")),"direct");int l=300,t=140;
  RgbImage a=wideClock(base,l,t,"10227"),b=wideClock(base,l,t,"10226"),c=wideClock(base,l,t,"10225");
  check(!layout("clockText",a,l,t)&&layout("looseClock",a,l,t),"strict="+layout("clockText",a,l,t)+" loose="+layout("looseClock",a,l,t)+" "+"synthetic wide clock must miss strict layout but keep colon+text");
  Object ad=adapter();Observation town=new Observation(Observation.Screen.TOWN).at("townStart",591,303);
  Observation first=refine(ad,a,town),still=refine(ad,a,town);
  check(first.p("popo")==null&&still.p("popo")==null&&!still.has("timer"),"an unchanged colon pill is not yet a timer");
  Observation moved=refine(ad,b,town);check(moved.has("timer")&&moved.has("merchantTimer")&&moved.p("popo")!=null,"changed digits at the same pill confirm a running timer");
  check(Math.abs(moved.p("popo").x-(l+29.5f))<1.5f&&moved.p("popo").y>t+50,"popo point below the changing timer, got "+moved.p("popo").x+","+moved.p("popo").y);
  check(refine(ad,b,town).p("popo")!=null,"confirmed timer stays confirmed between second ticks");
  Controller ctl=new Controller();ctl.start();ctl.next(100000,refine(ad,c,town));Action tap=ctl.next(100500,refine(ad,c,town));check(tap.kind==Action.Kind.TAP&&"popo".equals(tap.target),"changing timer leads to Popo tap, got "+tap.kind+"/"+tap.target);
  Object fresh=adapter();for(int n=0;n<6;n++)check(refine(fresh,a,town).p("popo")==null,"static colon pill never becomes Popo");
  Object two=adapter();RgbImage a2=wideClock(a,150,140,"00101"),b2=wideClock(b,150,140,"00100");refine(two,a2,town);check(refine(two,b2,town).p("popo")==null,"two changing clocks are ambiguous");
  Object gone=adapter();refine(gone,a,town);refine(gone,b,town);check(refine(gone,base,town).p("popo")==null,"timer gone means no Popo");
 }
 static void waitDisappearance()throws Exception{
  for(String kind:new String[]{"direct","fitted"}){RgbImage image=read(fixtures.resolve(kind+"-bilinear.png")),removed=noTimer(image,kind);Object a=adapter();Controller c=new Controller();c.start();Field wait=Controller.class.getDeclaredField("waitTimer");wait.setAccessible(true);wait.setBoolean(c,true); // Synthetic completed-purchase latch, actual next()/timing behavior.
   Observation visible=refine(a,image,new Recognizer(templates).inspect(image));c.next(100000,visible);check(c.waitingForTimer(),"timer visible retains wait latch");
   Observation absent=refine(a,removed,new Recognizer(templates).inspect(removed));check(absent.screen==Observation.Screen.TOWN&&!absent.has("timer"),"absent countdown yields confirmed town without stale timer");
   c.next(101000,absent);c.next(105999,absent);check(c.waitingForTimer()&&c.cycles==0,"original five second disappearance confirmation remains");c.next(106000,absent);check(!c.waitingForTimer()&&c.cycles==1,"confirmed timer absence releases wait latch once");
  }
 }
 public static void main(String[]args)throws Exception{root=Paths.get(args[0]);fixtures=root.resolve("integration/town-merchant-tests/fixtures");Path dir=root.resolve("app/assets/templates");for(String n:Files.readAllLines(dir.resolve("catalog.txt"))){n=n.trim();if(!n.isEmpty()&&!n.startsWith("#"))templates.put(n,read(dir.resolve(n+".png")));}String jar=Recognizer.class.getProtectionDomain().getCodeSource().getLocation().toString();check(jar.endsWith("v105-core-original.jar"),"real original APK Recognizer executes");check(Controller.class.getProtectionDomain().getCodeSource().getLocation().toString().equals(jar),"real original Controller executes");actualPhoto();actualHostFarm();syntheticClockChanges();centeredMss();negativesAndIdentity();changingClock();waitDisappearance();System.out.println("PASS TownMerchantTest "+assertions+" assertions; exact photo + original APK Recognizer/Controller");}
}

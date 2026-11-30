package com.cq.popo;
import com.cq.popo.core.*;
import java.awt.image.BufferedImage;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;
import javax.imageio.ImageIO;

/** Real screenshots are separate from explicitly synthetic selection/control cases. */
public final class ChallengeStageTest {
 static int assertions;static Path root,out;static Map<String,RgbImage> templates=new HashMap<String,RgbImage>();static Object adapter;
 static void check(boolean b,String s){assertions++;if(!b)throw new AssertionError(s);}
 static void near(float got,float want,float tolerance,String s){check(Math.abs(got-want)<=tolerance,s+": "+got+" expected "+want);}
 static RgbImage read(Path p)throws Exception{BufferedImage i=ImageIO.read(p.toFile());return new RgbImage(i.getWidth(),i.getHeight(),i.getRGB(0,0,i.getWidth(),i.getHeight(),null,0,i.getWidth()));}
 static Observation refine(RgbImage im,Observation raw,int id)throws Exception{return adapter==null?raw:(Observation)adapter.getClass().getMethod("refine",RgbImage.class,Observation.class,int.class).invoke(adapter,im,raw,id);}
 static Action relabel(Action a,Observation o,int id)throws Exception{return adapter==null?a:(Action)adapter.getClass().getMethod("relabel",Action.class,Observation.class,int.class).invoke(adapter,a,o,id);}
 static boolean stageSelection(Observation o)throws Exception{if(adapter==null)return false;try{return (Boolean)adapter.getClass().getMethod("stageSelection",Observation.class).invoke(null,o);}catch(NoSuchMethodException missing){return false;}}
 static RgbImage copy(RgbImage a){return new RgbImage(a.width,a.height,a.pixels.clone());}
 static void fill(RgbImage a,int l,int t,int r,int b,int color){for(int y=t;y<b;y++)Arrays.fill(a.pixels,y*a.width+l,y*a.width+r,color);}
 static void paste(RgbImage a,RgbImage t,int x,int y){for(int j=0;j<t.height;j++)System.arraycopy(t.pixels,j*t.width,a.pixels,(y+j)*a.width+x,t.width);}
 static boolean white(int c){int r=c>>16&255,g=c>>8&255,b=c&255;return r>165&&g>160&&b>130&&Math.max(r,Math.max(g,b))-Math.min(r,Math.min(g,b))<85;}
 static RgbImage selected(RgbImage original,int row){RgbImage im=copy(original);for(int i=0;i<3;i++)for(int y=95+i*49;y<134+i*49;y++)for(int x=150;x<345;x++){int p=y*im.width+x;if(!white(im.pixels[p]))im.pixels[p]=i==row-1?0xffc9ac40:0xff60513c;}return im;}
 static Observation decode(RgbImage im,int id)throws Exception{return refine(im,new Recognizer(templates).inspect(im),id);}
 static Action next(Observation o,int id)throws Exception{Controller c=new Controller();c.setTargetStage(id-3);c.start();return relabel(c.next(100000,o),o,id);}
 static RgbImage hostScale(RgbImage source,boolean filter)throws Exception{
  BufferedImage image=new BufferedImage(source.width,source.height,BufferedImage.TYPE_INT_RGB);image.setRGB(0,0,source.width,source.height,source.pixels,0,source.width);
  BufferedImage scaled=new BufferedImage(768,355,BufferedImage.TYPE_INT_RGB);java.awt.Graphics2D g=scaled.createGraphics();g.setRenderingHint(java.awt.RenderingHints.KEY_INTERPOLATION,filter?java.awt.RenderingHints.VALUE_INTERPOLATION_BILINEAR:java.awt.RenderingHints.VALUE_INTERPOLATION_NEAREST_NEIGHBOR);g.drawImage(image,0,0,768,355,null);g.dispose();
  ImageIO.write(scaled,"png",out.resolve("stage-diagnostic-host-"+(filter?"bilinear":"nearest")+".png").toFile());return new RgbImage(768,355,scaled.getRGB(0,0,768,355,null,0,768));
 }
 /** Catches closing a legitimate east-stage screen after the fixed title misses resampling. */
 static void latestStageDiagnostic()throws Exception{
  RgbImage original=read(root.resolve("integration/challenge-stage-tests/fixtures/20261113-v114-slot-2.png"));
  // Production Bitmap.createScaledBitmap uses filter=true. Nearest is a separate counterfactual probe below.
  for(boolean filter:new boolean[]{true}){
   String tag=filter?"bilinear":"nearest";RgbImage image=hostScale(original,filter);int[] before=image.pixels.clone();Observation raw=new Recognizer(templates).inspect(image);
   for(int id=4;id<=6;id++){
    Observation stage=refine(image,raw,id);check(stage.screen==Observation.Screen.STAGE,"actual 1.1.4 right diagnostic "+tag+" route "+id+" must remain legitimate STAGE instead of closing its X");
    check(stage.has("eastChallengeRoute")&&stageSelection(stage),"latest eastern stage retains setting freshness provenance "+tag);
    check(stage.has("stage1")&&!stage.has("stage2")&&!stage.has("stage3")&&stage.has("boostOn"),"latest actual photo selects first row and boost ON "+tag);
    for(int row=1;row<=3;row++){near(stage.p("stage"+row).x,183,4,"latest verified row "+row+" x");near(stage.p("stage"+row).y,new float[]{114.5f,162.5f,211.5f}[row-1],4,"latest verified row "+row+" y");}
    Action action=next(stage,id);check(action.kind==Action.Kind.TAP&&action.target.equals(new String[]{"prepare","stage2","stage3"}[id-4]),"actual original core chooses prepare/second/third stage from current photo for route "+id+" "+tag);
   }
   check(Arrays.equals(before,image.pixels),"latest stage input stays immutable "+tag);
   RgbImage partial=copy(image);fill(partial,86,8,103,34,0xff101010);check(decode(partial,4).screen!=Observation.Screen.STAGE,"missing entire title glyph cannot authorize stage through bounded fitting "+tag);
   for(int[] glyph:new int[][]{{2,15},{18,30},{35,47},{56,64},{70,82},{90,103},{106,118}}){RgbImage missingGlyph=copy(image);fill(missingGlyph,86+glyph[0]-1,8,86+glyph[1]+1,34,0xff101010);check(decode(missingGlyph,4).screen!=Observation.Screen.STAGE,"missing title glyph "+glyph[0]+" cannot authorize stage while rows/prepare stay valid "+tag);}
   RgbImage reordered=copy(image);for(int y=8;y<34;y++){System.arraycopy(image.pixels,y*768+88,reordered.pixels,y*768+192,12);System.arraycopy(image.pixels,y*768+192,reordered.pixels,y*768+88,12);}check(decode(reordered,4).screen!=Observation.Screen.STAGE,"wrong first/last title glyph order cannot authorize stage despite valid rows/prepare "+tag);

   RgbImage erased=copy(image);fill(erased,80,5,215,38,0xff101010);check(decode(erased,4).screen!=Observation.Screen.STAGE,"three valid rows and prepare cannot replace absent region title "+tag);
   RgbImage wrong=copy(erased);paste(wrong,templates.get("stage_title"),86,12);check(decode(wrong,4).screen!=Observation.Screen.STAGE,"old-region title cannot become east stage despite east row controls "+tag);
   for(int row=0;row<3;row++){RgbImage missing=copy(image);fill(missing,153,103+49*row,212,125+49*row,0xff60513c);check(decode(missing,4).screen!=Observation.Screen.STAGE,"latest title cannot replace missing row "+(row+1)+" "+tag);}
   RgbImage noPrepare=copy(image);fill(noPrepare,590,280,680,324,0xff101010);check(decode(noPrepare,4).screen!=Observation.Screen.STAGE,"latest title and rows cannot invent prepare "+tag);
   RgbImage popup=copy(image);paste(popup,templates.get("close"),600,75);Observation unknown=new Observation(Observation.Screen.UNKNOWN);unknown.width=768;unknown.height=355;Observation held=refine(popup,unknown,4);check(held.screen==Observation.Screen.RECOVERY&&held.p("prepare")==null&&held.p("close")!=null&&held.p("close").y>60,"verified body popup still outranks latest stage evidence "+tag);
   int[] black=new int[768*355];Arrays.fill(black,0xff101010);RgbImage titleOnly=new RgbImage(768,355,black);for(int y=5;y<38;y++)System.arraycopy(image.pixels,y*768+80,titleOnly.pixels,y*768+80,135);check(decode(titleOnly,4).screen!=Observation.Screen.STAGE,"latest title alone cannot invent stage/prepare "+tag);
  }
  RgbImage nearest=hostScale(original,false);Observation counterfactual=decode(nearest,4);
  System.out.println("PROBE latest-stage nearest-neighbor counterfactual="+counterfactual.screen+"; production filter=true is bilinear. This new synthetic derivative exposes pre-existing first-row aliasing; no live-device or positive-stage claim is made for it.");
 }
 static void oldRoutesRemainIdentical()throws Exception{
  RgbImage im=read(out.resolve("stage-wide-bilinear.png"));
  for(int id=1;id<=3;id++)for(Observation.Screen s:Observation.Screen.values()){
   Observation raw=new Observation(s).at("sentinel",17,29).flag("unchanged");
   check(refine(im,raw,id)==raw,"old route "+id+" "+s+" preserves observation reference");
   Action a=Action.swipe(10,20,30,40,"original");check(relabel(a,raw,id)==a,"old route preserves action reference");
  }
 }
 static void realScreens()throws Exception{
  for(String view:new String[]{"wide","fit"})for(String mode:new String[]{"bilinear","nearest"}){
   String tag=view+"/"+mode;RgbImage menu=read(out.resolve("menu-"+view+"-"+mode+".png"));
   int[] pixels=menu.pixels.clone();Observation original=new Recognizer(templates).inspect(menu);
   Observation m=refine(menu,original,4);check(m.screen==Observation.Screen.CHALLENGE,tag+" menu classification");
   check(m.p("judgement")!=null,tag+" identifies east region card");near(m.p("judgement").x,view.equals("wide")?349.5f:355.7f,5,tag+" east card x");near(m.p("judgement").y,235.5f,4,tag+" east card y");
   Action card=next(m,4);check(card.kind==Action.Kind.TAP&&card.target.equals("judgement"),tag+" original core opens card");check(card.message.contains("혼란한 동부 삼국")&&!card.message.contains("최후의 심판"),"new card message matches destination");check(Arrays.equals(pixels,menu.pixels),"menu image remains immutable");
   RgbImage stage=read(out.resolve("stage-"+view+"-"+mode+".png"));Observation s=decode(stage,4);check(s.screen==Observation.Screen.STAGE,tag+" east stage classification");check(s.has("stage1")&&!s.has("stage2")&&!s.has("stage3"),tag+" supplied screen selects stage1 only");check(s.has("boostOn"),tag+" supplied boost ON recognized");
   near(s.p("stage1").y,114.5f,4,"stage1 position");near(s.p("stage2").y,162.5f,4,"stage2 position");near(s.p("stage3").y,211.5f,4,"stage3 position");
   for(int row=1;row<=3;row++)near(s.p("stage"+row).x,view.equals("wide")?183f:219.1f,5,"row x maps to source canvas");near(s.p("boost").x,view.equals("wide")?515.5f:491.9f,5,"boost x maps to source canvas");
   near(s.p("prepare").x,view.equals("wide")?625.5f:582.1f,5,"prepare point maps to source canvas");near(s.p("prepare").y,301,4,"prepare y");
   Action ready=next(s,4);check(ready.kind==Action.Kind.TAP&&ready.target.equals("prepare"),tag+" original core prepares selected new stage");
   Action row=next(s,5);check(row.kind==Action.Kind.TAP&&row.target.equals("stage2"),tag+" original core selects target row2 first");check(row.message.contains("아수라장")&&!row.message.contains("준엄한 정원"),"row message matches new stage");near(row.y,162.5f,4,"row2 action uses verified row");
  }
 }
 static void diagnosticCard()throws Exception{
  String[] variants={"bilinear","nearest","98-bilinear","98-nearest","102-bilinear","102-nearest"};
  for(String variant:variants){
   RgbImage im=read(out.resolve("diagnostic-"+variant+".png"));int[] pixels=im.pixels.clone();
   for(int id=4;id<=6;id++){
    Observation o=decode(im,id);check(o.screen==Observation.Screen.CHALLENGE,"actual diagnostic "+variant+" route "+id+" recognizes carousel");
    check(o.p("judgement")!=null,"actual diagnostic "+variant+" route "+id+" finds second eastern card");
    near(o.p("judgement").x,350,7,"actual diagnostic label center x");near(o.p("judgement").y,236.5f,5,"actual diagnostic label center y");
    Action a=next(o,id);check(a.kind==Action.Kind.TAP&&"judgement".equals(a.target),"actual original core opens diagnostic card instead of repeated search "+variant);
   }
   check(Arrays.equals(pixels,im.pixels),"diagnostic input stays immutable "+variant);
  }
  RgbImage original=read(root.resolve("integration/challenge-stage-tests/fixtures/20261112-slot-2.png"));Observation o=decode(original,4);
  check(o.p("judgement")!=null&&next(o,4).target.equals("judgement"),"unmodified 1170x540 diagnostic passes original-core pipeline");
 }
 static void diagnosticCardControls()throws Exception{
  RgbImage real=read(out.resolve("diagnostic-bilinear.png"));
  RgbImage absent=copy(real);fill(absent,282,226,418,246,0xff60513c);
  check(decode(absent,4).p("judgement")==null,"diagnostic with erased eastern title cannot open card");
  RgbImage partial=copy(real);fill(partial,350,226,418,246,0xff60513c);
  check(decode(partial,4).p("judgement")==null,"partial diagnostic eastern title cannot open card");
  for(int[] glyph:new int[][]{{16,26},{29,39},{41,52},{57,68},{70,80},{87,97},{99,109}}){
   RgbImage missingGlyph=copy(absent);paste(missingGlyph,templates.get("east_region_card"),287,227);fill(missingGlyph,287+glyph[0],227,287+glyph[1],244,0xff60513c);
   check(decode(missingGlyph,4).p("judgement")==null,"otherwise exact label with missing glyph cannot open card "+glyph[0]);
  }
  RgbImage whiteBar=copy(absent);fill(whiteBar,287,227,412,244,0xffffffff);check(decode(whiteBar,4).p("judgement")==null,"white title bar lacks background shape evidence");
  // Other real carousel titles retain real glyphs and card colors.
  for(int[] bounds:new int[][]{{132,228,82,16},{476,228,105,16}}){
   RgbImage wrong=copy(absent);for(int y=0;y<bounds[3];y++)System.arraycopy(real.pixels,(bounds[1]+y)*real.width+bounds[0],wrong.pixels,(228+y)*wrong.width+288,bounds[2]);
   check(decode(wrong,4).p("judgement")==null,"another real card title cannot open eastern card "+bounds[0]);
  }
  RgbImage reordered=copy(absent);for(int y=0;y<17;y++){System.arraycopy(real.pixels,(227+y)*real.width+350,reordered.pixels,(227+y)*real.width+287,62);System.arraycopy(real.pixels,(227+y)*real.width+287,reordered.pixels,(227+y)*real.width+349,63);}
  check(decode(reordered,4).p("judgement")==null,"incorrect eastern glyph order cannot open card");
  for(String mode:new String[]{"bilinear","nearest"}){
   RgbImage popup=read(out.resolve("diagnostic-"+mode+".png"));paste(popup,templates.get("close"),600,75);Observation raw=new Recognizer(templates).inspect(popup),held=refine(popup,raw,4);
   check(held.screen==Observation.Screen.RECOVERY&&held.p("judgement")==null,"verified body X outranks eastern card even when original core prefers legacy card "+mode);
   check(held.p("close")!=null&&held.p("close").y>60&&next(held,4).target.equals("close"),"original core closes verified body popup "+mode);
   if(raw.screen!=Observation.Screen.RECOVERY){check(held.has("eastChallengeRoute")&&stageSelection(held),"new body close retains stage freshness provenance "+mode);}
   for(Observation.Screen s:new Observation.Screen[]{Observation.Screen.CHALLENGE,Observation.Screen.UNKNOWN}){
    Observation injected=new Observation(s);injected.width=popup.width;injected.height=popup.height;Observation verified=refine(popup,injected,4);
    check(verified.screen==Observation.Screen.RECOVERY&&verified.p("judgement")==null&&verified.has("eastChallengeRoute")&&stageSelection(verified),"explicit synthetic raw "+s+" cannot hide verified body close "+mode);
   }
   Observation normal=decode(read(out.resolve("diagnostic-"+mode+".png")),4);check(normal.p("judgement")!=null&&next(normal,4).target.equals("judgement"),"normal top-right X and card illustrations do not block card "+mode);
  }
  RgbImage stagePopup=read(out.resolve("stage-wide-bilinear.png"));paste(stagePopup,templates.get("close"),600,75);Observation injectedStage=new Observation(Observation.Screen.UNKNOWN);injectedStage.width=stagePopup.width;injectedStage.height=stagePopup.height;Observation heldStage=refine(stagePopup,injectedStage,4);
  check(heldStage.screen==Observation.Screen.RECOVERY&&heldStage.p("prepare")==null&&stageSelection(heldStage)&&next(heldStage,4).target.equals("close"),"explicit synthetic UNKNOWN cannot prepare verified east stage under body close");
 }
 static void reportAdapterTiming()throws Exception{
  RgbImage missingRow=read(out.resolve("stage-wide-bilinear.png"));fill(missingRow,153,201,212,223,0xff60513c);
  RgbImage falseCard=read(out.resolve("diagnostic-nearest.png"));fill(falseCard,303,227,313,244,0xff60513c);
  RgbImage noCard=read(out.resolve("diagnostic-bilinear.png"));fill(noCard,282,226,418,246,0xff60513c);
  RgbImage normalCard=read(out.resolve("diagnostic-nearest.png")),normalStage=read(out.resolve("stage-wide-bilinear.png"));
  RgbImage[] images={missingRow,falseCard,noCard,normalCard,normalStage};String[] tags={"stage-missing-row","partial-card-fit","carousel-no-card","normal-card-body-close-scan","normal-stage-body-close-scan"};
  for(int caseIndex=0;caseIndex<images.length;caseIndex++){
   Observation raw=new Observation(Observation.Screen.UNKNOWN);raw.width=768;raw.height=355;
   for(int i=0;i<4;i++)refine(images[caseIndex],raw,4);
   long total=0,max=0;for(int i=0;i<8;i++){long start=System.nanoTime();refine(images[caseIndex],raw,4);long elapsed=System.nanoTime()-start;total+=elapsed;max=Math.max(max,elapsed);}
   System.out.printf(java.util.Locale.ROOT,"TIMING ChallengeStageAdapter %s warmed-host n=8 mean=%.2fms max=%.2fms (not device timing)%n",tags[caseIndex],total/8e6,max/1e6);
  }
 }
 static void syntheticStates()throws Exception{
  RgbImage real=read(out.resolve("stage-wide-bilinear.png"));
  for(int row=1;row<=3;row++){
   RgbImage im=selected(real,row);Observation o=decode(im,row+3);check(o.screen==Observation.Screen.STAGE,"synthetic selected row "+row+" remains identified");for(int j=1;j<=3;j++)check(o.has("stage"+j)==(j==row),"exact synthetic selected flag "+j);
   check(next(o,row+3).target.equals("prepare"),"synthetic selected target proceeds to prepare");
  }
  Observation none=decode(selected(real,0),5);check(none.screen==Observation.Screen.STAGE&&!none.has("stage1")&&!none.has("stage2")&&!none.has("stage3"),"synthetic zero-yellow has no selected target");check(next(none,5).target.equals("stage2"),"zero-yellow selects target before preparing");
  RgbImage conflict=selected(real,1);for(int y=144;y<183;y++)for(int x=150;x<345;x++){int at=y*768+x;if(!white(conflict.pixels[at]))conflict.pixels[at]=0xffc9ac40;}Observation multiple=decode(conflict,5);check(multiple.screen==Observation.Screen.UNKNOWN&&next(multiple,5).kind!=Action.Kind.TAP,"conflicting yellow rows hold without preparing");
  RgbImage off=selected(real,2);fill(off,508,294,534,309,0xff8c331e);Observation o=decode(off,5);check(o.screen==Observation.Screen.STAGE&&!o.has("boostOn"),"synthetic boost OFF recognized");check(next(o,5).target.equals("boost"),"original core enables boost before preparing");
 }
 static void foreignStageRecovery()throws Exception{
  RgbImage foreign=read(out.resolve("stage-wide-bilinear.png"));fill(foreign,10,5,145,35,0xff101010);paste(foreign,templates.get("stage_title"),20,12);Observation old=new Recognizer(templates).inspect(foreign);check(old.screen==Observation.Screen.STAGE,"synthetic old title exercises actual core STAGE");Observation held=refine(foreign,old,4);check(held.screen==Observation.Screen.RECOVERY,"verified old-stage close permits returning to region menu");check(next(held,4).target.equals("close"),"actual core closes wrong region rather than preparing it");check(held.has("eastChallengeRoute")&&stageSelection(held),"wrong-region close retains stage selection provenance");check(!stageSelection(new Observation(Observation.Screen.RECOVERY)),"ordinary recovery remains unrelated to stage selection");
  paste(foreign,templates.get("east_region_card"),490,227);Observation misleading=refine(foreign,old,4);check(misleading.screen==Observation.Screen.RECOVERY&&next(misleading,4).target.equals("close"),"card-like text cannot promote a foreign STAGE to a tappable card");
  fill(foreign,720,0,764,42,0xff101010);Observation noClose=refine(foreign,old,4);check(noClose.screen==Observation.Screen.UNKNOWN&&next(noClose,4).kind!=Action.Kind.TAP,"missing close in wrong region holds safely");
 }
 static void safetyAndControls()throws Exception{
  RgbImage stage=read(out.resolve("stage-wide-bilinear.png")),menu=read(out.resolve("menu-wide-bilinear.png"));
  RgbImage popup=copy(stage);paste(popup,templates.get("close"),600,75);Observation popupRaw=new Recognizer(templates).inspect(popup);check(popupRaw.screen==Observation.Screen.RECOVERY&&popupRaw.p("close").y>60,"synthetic moved gold close exercises popup recovery");check(refine(popup,popupRaw,4)==popupRaw,"popup recovery retains priority over visible stage evidence");
  for(Observation.Screen s:new Observation.Screen[]{Observation.Screen.SHOP,Observation.Screen.BUY,Observation.Screen.COMBAT,Observation.Screen.RESULT,Observation.Screen.TEAM,Observation.Screen.TOWN}){Observation raw=new Observation(s).at("sentinel",7,8);check(refine(stage,raw,4)==raw,"known "+s+" remains exact");}
  for(String scene:new String[]{"merchant","arena"})for(String mode:new String[]{"bilinear","nearest"}){RgbImage im=read(root.resolve("integration/shop-viewport-tests/fixtures/"+scene+"-"+mode+".png"));Observation raw=new Recognizer(templates).inspect(im);check(refine(im,raw,4)==raw,scene+" "+mode+" does not become challenge/stage");}
  for(String mode:new String[]{"bilinear","nearest"}){RgbImage im=read(out.resolve("battle-"+mode+".png"));Observation raw=new Recognizer(templates).inspect(im);check(refine(im,raw,4)==raw,"actual running battle "+mode+" does not become challenge/stage");}
  for(int color:new int[]{0xff000000,0xffffffff,0xffc9ac40,0xff60513c}){int[] px=new int[768*355];Arrays.fill(px,color);RgbImage im=new RgbImage(768,355,px);Observation raw=new Observation(Observation.Screen.UNKNOWN);check(refine(im,raw,4)==raw,"flat color cannot create route");}
  RgbImage noTitle=copy(stage);fill(noTitle,10,5,145,35,0xff101010);check(decode(noTitle,4).screen!=Observation.Screen.STAGE,"missing region title cannot prepare");
  for(int row=0;row<3;row++){RgbImage noRows=copy(stage);fill(noRows,153,103+49*row,212,125+49*row,0xff60513c);check(decode(noRows,4).screen!=Observation.Screen.STAGE,"missing row "+(row+1)+" cannot prepare");}
  RgbImage noPrepare=copy(stage);fill(noPrepare,550,280,682,324,0xff101010);check(decode(noPrepare,4).screen!=Observation.Screen.STAGE,"missing prepare cannot invent an action");
  RgbImage absent=copy(menu);fill(absent,282,223,417,249,0xff60513c);Observation search=decode(absent,4);check(search.screen==Observation.Screen.CHALLENGE&&search.p("judgement")==null,"absent east card suppresses old judgement point");check(next(search,4).kind==Action.Kind.SWIPE,"original core searches carousel when east card absent");
  RgbImage moved=copy(absent);paste(moved,templates.get("east_region_card"),490,227);Observation relocated=decode(moved,4);near(relocated.p("judgement").x,552.5f,3,"east card can move horizontally in carousel");
 }
 public static void main(String[] args)throws Exception{
  root=Paths.get(args[0]);out=Paths.get(args[1]);Path d=root.resolve("app/assets/templates");for(String n:Files.readAllLines(d.resolve("catalog.txt"))){n=n.trim();if(!n.isEmpty()&&!n.startsWith("#"))templates.put(n,read(d.resolve(n+".png")));}
  d=root.resolve("app/assets/challenge-stages");for(String n:new String[]{"east_region_card","east_stage_title","east_stage1_name","east_stage2_name","east_stage3_name"})templates.put(n,read(d.resolve(n+".png")));
  check(Recognizer.class.getProtectionDomain().getCodeSource().getLocation().toString().endsWith("/v105-core-original.jar"),"actual unchanged APK Recognizer executes");check(Controller.class.getProtectionDomain().getCodeSource().getLocation().equals(Recognizer.class.getProtectionDomain().getCodeSource().getLocation()),"actual unchanged Controller executes");
  try{adapter=Class.forName("com.cq.popo.ChallengeStageAdapter").getConstructor(Map.class).newInstance(templates);}catch(ClassNotFoundException missing){adapter=null;}
  latestStageDiagnostic();oldRoutesRemainIdentical();foreignStageRecovery();realScreens();syntheticStates();safetyAndControls();diagnosticCardControls();diagnosticCard();reportAdapterTiming();System.out.println("PASS ChallengeStageTest "+assertions+" assertions; supplied screenshots + actual original APK core");
 }
}

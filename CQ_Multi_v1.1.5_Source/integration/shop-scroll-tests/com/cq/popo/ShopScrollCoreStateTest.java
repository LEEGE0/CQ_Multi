package com.cq.popo;
import com.cq.popo.core.*;import java.util.*;
/** Explicit synthetic interface controls; natural unchanged original-core purchases. */
public class ShopScrollCoreStateTest {
 static long now=100000;static int checks;static void check(boolean b,String s){checks++;if(!b)throw new AssertionError(s);}
 static int[] world=new int[400*ShopScrollGuard.Sample.ROWS];static{Random r=new Random(725);for(int i=0;i<world.length;i++)world[i]=r.nextInt(256);}
 static ShopScrollGuard.Sample sample(int pos){int[] g=new int[160*48];for(int y=0;y<48;y++)for(int x=0;x<160;x++)g[y*160+x]=world[y*400+x+pos];return new ShopScrollGuard.Sample(g,768,355,69);}
 static Observation shop(ShopScrollGuard.Sample s,String type){Observation o=new Observation(Observation.Screen.SHOP).at("close",738,47);o.width=768;o.height=355;o.railSignature=Arrays.hashCode(s.gray);o.railPixels=new int[s.gray.length];for(int i=0;i<s.gray.length;i++){int g=s.gray[i];o.railPixels[i]=g;}if(type!=null)o.products.add(new Observation.Product(type,500,150));return o;}
 static void del(ShopScrollGuard g,Action a,Observation o,ShopScrollGuard.Sample s,long at){ShopScrollGuard.Drag drag=g.plan(a,o,s,768,355);g.delivered(a,s,at,drag);}
 static Action next(Controller c,Observation o){now+=5000;return c.next(now,o);}
 static Action ownedScanAfterPurchase(Controller c,Observation a,String type){
  c.start();check(next(c,a).kind==Action.Kind.SWIPE,"initial reset1");check(next(c,a).kind==Action.Kind.SWIPE,"initial reset2");check(next(c,a).target.equals(type),"initial desired card");
  Observation buy=new Observation(Observation.Screen.BUY).at("close",669,47).at("price",550,300).item(type);buy.width=768;buy.height=355;
  check(next(c,buy).target.equals("price"),"matching price");check(next(c,buy).target.equals("close"),"matching close");Action scan=next(c,a);check(scan.kind==Action.Kind.SWIPE,"purchased card ignored and scan issued");check(type.equals("ticket")?c.tickets==1:c.keys==1,"initial purchase once");return scan;
 }
 static void overshotReturn(String type){
  Controller c=new Controller();ShopScrollGuard g=new ShopScrollGuard();ShopScrollGuard.Sample a=sample(60),b=sample(40),off=sample(80);Observation oa=shop(a,type);Action scan=ownedScanAfterPurchase(c,oa,type);
  del(g,scan,oa,a,100);g.beforeNext(c,oa,a,200,200);Action reverse=g.override();check(reverse!=null&&reverse.x2>reverse.x,"right endpoint starts reverse probe");del(g,reverse,oa,a,200);
  g.beforeNext(c,shop(b,null),b,300,300);Action ret=g.override();check(ret!=null&&ret.x2<ret.x,"reverse translation starts forward return");del(g,ret,shop(b,null),b,300);
  g.beforeNext(c,shop(off,type),off,400,400);check(g.override()==null,"off-candidate return resumes core scan");Action product=next(c,shop(off,type));check(product.target.equals(type),"off-candidate same-x new "+type+" must not remain ignored");check(type.equals("ticket")?c.tickets==1:c.keys==1,"selection alone cannot duplicate counter");
 }
 static void resetOffCandidate(String type,boolean buy){
  Controller c=new Controller();ShopScrollGuard g=new ShopScrollGuard();ShopScrollGuard.Sample a=sample(60),b=sample(40);Observation oa=shop(a,type);Action scan=ownedScanAfterPurchase(c,oa,type);
  del(g,scan,oa,a,100);g.beforeNext(c,oa,a,200,200);Action reverse=g.override();del(g,reverse,oa,a,200);g.beforeNext(c,shop(b,null),b,300,300);check(g.override()!=null,"off-candidate probe owns return before reset");
  if(buy){Observation dialog=new Observation(Observation.Screen.BUY).at("close",669,47).item(type);dialog.width=768;dialog.height=355;g.beforeNext(c,dialog,null,400,400);next(c,dialog);}else g.interrupt();
  Observation current=shop(b,type);g.beforeNext(c,current,b,500,500);Action product=next(c,current);check(product.target.equals(type),(buy?"BUY exit":"reset exit")+" must retain same-x new "+type);
  check(type.equals("ticket")?c.tickets==1:c.keys==1,"exit selection alone cannot duplicate counter");
 }
 static void cancelledOffCandidate(String type){
  Controller c=new Controller();ShopScrollGuard g=new ShopScrollGuard();ShopScrollGuard.Sample a=sample(60),b=sample(40);Observation oa=shop(a,type);Action scan=ownedScanAfterPurchase(c,oa,type);
  del(g,scan,oa,a,100);g.beforeNext(c,oa,a,200,200);Action reverse=g.override();del(g,reverse,oa,a,200);g.beforeNext(c,shop(b,null),b,300,300);Action ret=g.override();ShopScrollGuard.Drag drag=g.plan(ret,shop(b,null),b,768,355);check(g.helper(drag),"return is helper-owned");
  if(!g.helper(drag)){c.onActionCancelled(ret);g.cancelled(ret);} // actual production callback policy
  g.beforeNext(c,shop(b,type),b,400,400);Action product=next(c,shop(b,type));check(product.target.equals(type),"cancelled helper return must retain off-candidate same-x new "+type);
 }
 static void confirmChangedCore(String type){
  Controller c=new Controller();ShopScrollGuard g=new ShopScrollGuard();ShopScrollGuard.Sample a=sample(60),b=sample(40);Observation oa=shop(a,type);Action scan=ownedScanAfterPurchase(c,oa,type);
  del(g,scan,oa,a,100);g.beforeNext(c,oa,a,200,200);Action reverse=g.override();del(g,reverse,oa,a,200);g.beforeNext(c,shop(b,null),b,300,300);Action ret=g.override();del(g,ret,shop(b,null),b,300);g.beforeNext(c,oa,a,400,400);Action confirm=g.override();check(confirm!=null,"matched return queues confirm");del(g,confirm,oa,a,400);
  // Explicit interface control: coarse sampled card pixels are unchanged,
  // while original title-rail grayscale pixels change outside that sample.
  Observation changed=shop(a,type);for(int i=0;i<400;i++)changed.railPixels[i]=(changed.railPixels[i]+128)%256;
  g.beforeNext(c,changed,a,500,500);check(g.override()==null,"confirmed endpoint returns original control");Action product=next(c,changed);check(product.target.equals(type),"coarse matched confirm must preserve changed original rail invalidation for "+type);
 }
 static void progressiveShortReturn(String type,boolean finish){
  Controller c=new Controller();ShopScrollGuard g=new ShopScrollGuard();ShopScrollGuard.Sample a=sample(60),b=sample(40),near=sample(58);Observation oa=shop(a,type);Action scan=ownedScanAfterPurchase(c,oa,type);
  del(g,scan,oa,a,100);g.beforeNext(c,oa,a,200,200);Action reverse=g.override();del(g,reverse,oa,a,200);g.beforeNext(c,shop(b,null),b,300,300);Action ret=g.override();del(g,ret,shop(b,null),b,300);
  g.beforeNext(c,shop(near,type),near,400,400);Action correction=g.override();check(correction!=null&&correction.x2<correction.x,"coherent return stopping just short of candidate gets a bounded correction");del(g,correction,shop(near,type),near,400);
  ShopScrollGuard.Sample after=finish?a:near;String evidence=g.beforeNext(c,shop(after,type),after,500,500);
  if(finish){Action confirm=g.override();check(confirm!=null,"small corrective translation back to exact candidate requires outward confirmation");del(g,confirm,oa,a,500);evidence=g.beforeNext(c,oa,a,600,600);check(evidence.startsWith("evidence=verified-endpoint"),"coherent corrective return can verify original endpoint");}
  else {check(g.override()==null,"stalled correction must release helper rather than retry indefinitely");check(next(c,shop(near,type)).target.equals(type),"failed correction keeps original changed-rail ignored-product invalidation");}
  check(type.equals("ticket")?c.tickets==1:c.keys==1,"corrective return never duplicates purchase counters");
 }
 static void correctionsAreBounded(){
  Controller c=new Controller();ShopScrollGuard g=new ShopScrollGuard();ShopScrollGuard.Sample a=sample(60),b=sample(40);Observation oa=shop(a,"ticket");Action scan=ownedScanAfterPurchase(c,oa,"ticket");
  del(g,scan,oa,a,100);g.beforeNext(c,oa,a,200,200);del(g,g.override(),oa,a,200);g.beforeNext(c,shop(b,null),b,300,300);del(g,g.override(),shop(b,null),b,300);
  int at=400;for(int pos:new int[]{50,54,58}){ShopScrollGuard.Sample s=sample(pos);g.beforeNext(c,shop(s,"ticket"),s,at,at);if(pos<58){check(g.override()!=null,"progressing correction keeps bounded transaction");del(g,g.override(),shop(s,"ticket"),s,at);}else {check(g.override()==null,"third short return exhausts two-correction budget");check(next(c,shop(s,"ticket")).target.equals("ticket"),"budget exhaustion retains original changed-rail invalidation");}at+=100;}
 }
 public static void main(String[]args){progressiveShortReturn("ticket",true);progressiveShortReturn("key",true);progressiveShortReturn("ticket",false);progressiveShortReturn("key",false);correctionsAreBounded();confirmChangedCore("ticket");confirmChangedCore("key");if(args.length>0&&args[0].equals("confirm")){confirmChangedCore("ticket");confirmChangedCore("key");System.out.println("PASS confirm original-rail change "+checks);return;}overshotReturn("ticket");overshotReturn("key");resetOffCandidate("ticket",false);resetOffCandidate("key",false);resetOffCandidate("ticket",true);resetOffCandidate("key",true);cancelledOffCandidate("ticket");cancelledOffCandidate("key");System.out.println("PASS ShopScrollCoreStateTest "+checks+" checks: off-candidate same-x ticket+key");}
}

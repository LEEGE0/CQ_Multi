package com.cq.popo;
import android.accessibilityservice.*;import android.graphics.*;import android.os.*;
import java.io.*;import java.nio.charset.StandardCharsets;import java.util.zip.*;
public final class BrokerDiagnosticsTest {
 static void check(boolean b,String s){if(!b)throw new AssertionError(s);}
 static final class Fixture {Handler h;MultiService host;MultiGestureBroker broker;PopoService a,b;Fixture(){Handler.reset();h=new Handler();host=new MultiService();broker=new MultiGestureBroker(host,h);a=new PopoService(new PaneGeometry(new Rect(0,112,1080,1147)),1);b=new PopoService(new PaneGeometry(new Rect(0,1170,1080,2205)),2);}}
 static GestureDescription tap(){Path p=new Path();p.moveTo(300,300);return new GestureDescription.Builder().addStroke(new GestureDescription.StrokeDescription(p,0,20)).build();}
 static String report()throws Exception{ByteArrayOutputStream bytes=new ByteArrayOutputStream();MultiDiagnostics.INSTANCE.snapshot("broker tracing").writeZip(bytes,(f,o)->{});ZipInputStream zip=new ZipInputStream(new ByteArrayInputStream(bytes.toByteArray()));zip.getNextEntry();ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] data=new byte[1024];for(int n;(n=zip.read(data))!=-1;)out.write(data,0,n);zip.close();return new String(out.toByteArray(),StandardCharsets.UTF_8);}
 static void tracesSourcesWithoutRepeatingGuards()throws Exception{
  Fixture f=new Fixture();int[] guard={0,0};
  f.broker.submit(f.a,tap(),null,f.h,null,()->{guard[0]++;return true;},false);
  f.broker.submit(f.b,tap(),null,f.h,null,()->{guard[1]++;return true;},false);
  Handler.runUntil(8);check(f.host.sent.size()==1&&f.host.sent.get(0).getStrokeCount()==2,"merged physical dispatch preserved");
  check(guard[0]==3&&guard[1]==3,"logging must not evaluate either source guard again");f.host.complete(0);Handler.runUntil(8);
  String r=report();check(r.contains("source=1 slot=1 queued")&&r.contains("source=2 slot=2 queued"),"source IDs and pane ownership retained");
  check(r.contains("source=1 slot=1 accepted")&&r.contains("source=2 slot=2 accepted"),"physical acceptance retained separately");
  check(r.contains("source=1 slot=1 completed")&&r.contains("source=2 slot=2 completed"),"terminal source results retained");
  check(r.contains("sources=1/1,2/2")&&r.contains("strokes=2"),"merged physical batch maps IDs to slots");
 }
 static void tracesExactFirstRejectionReason()throws Exception{
  Fixture f=new Fixture();int[] calls={0};f.broker.submit(f.a,tap(),null,f.h,null,()->{calls[0]++;return false;},false);f.a.generation++;Handler.runUntil(8);
  check(calls[0]==0&&report().contains("source=3 slot=1 cancelled reason=generation"),"generation short-circuits source guard and logs its first reason");
  f.broker.submit(f.a,tap(),null,f.h,null,()->{calls[0]++;return true;},false);f.a.allowed=false;Handler.runUntil(16);
  check(calls[0]==0&&report().contains("source=4 slot=1 cancelled reason=physical"),"physical guard short-circuits source guard");
  f.a.allowed=true;f.broker.submit(f.a,tap(),null,f.h,null,()->{calls[0]++;return false;},false);Handler.runUntil(24);
  check(calls[0]==1&&report().contains("source=5 slot=1 cancelled reason=sourceguard"),"source guard evaluated once on rejection");
  f.broker.submit(f.a,tap(),null,f.h,null,()->{calls[0]++;return true;},false);f.a.safe=false;Handler.runUntil(32);
  check(calls[0]==2&&report().contains("source=6 slot=1 cancelled reason=pathblocked"),"path failure follows source guard exactly once");
  f.a.safe=true;f.broker.submit(f.a,tap(),null,f.h,null,()->true,false);f.a.geometry=new PaneGeometry(new Rect(0,113,1080,1148));Handler.runUntil(40);
  check(report().contains("source=7 slot=1 cancelled reason=geometry"),"mapping invalidation explained");
 }
 static void tracesStopRejectAndWatchdog()throws Exception{
  Fixture stopped=new Fixture();stopped.broker.submit(stopped.a,tap(),null,stopped.h,null,()->true,false);stopped.broker.stopAll();Handler.runUntil(8);check(report().contains("source=8 slot=1 cancelled reason=stopped"),"stop has explicit terminal reason");
  Fixture rejected=new Fixture();rejected.host.accept=false;rejected.broker.submit(rejected.a,tap(),null,rejected.h,null,()->true,false);Handler.runUntil(8);check(report().contains("source=9 slot=1 cancelled reason=physical-rejected"),"physical rejection retained");
  Fixture timeout=new Fixture();timeout.broker.submit(timeout.a,tap(),null,timeout.h,null,()->true,false);Handler.runUntil(1028);check(report().contains("source=10 slot=1 cancelled reason=watchdog"),"callback watchdog identified");
  Fixture queued=new Fixture();for(int i=0;i<33;i++)queued.broker.submit(queued.a,tap(),null,queued.h,null,()->true,false);check(report().contains("source=43 slot=1 rejected reason=queue-full"),"queue rejection gets a source ID and reason");
 }
 static void tracesCleanupSourceOwnership()throws Exception{
  Fixture f=new Fixture();Path p=new Path();p.moveTo(200,300);p.lineTo(800,300);GestureDescription town=new GestureDescription.Builder().addStroke(new GestureDescription.StrokeDescription(p,0,1200)).build();
  f.broker.submit(f.a,town,null,f.h,null,()->true,false);Handler.runUntil(8);f.broker.stopAll();f.host.complete(0);Handler.runUntil(8);
  check(f.host.sent.size()==2&&report().contains("cleanup=true strokes=1 sources=44/1"),"cleanup batch retains ownership of its held source");
  f.host.complete(1);Handler.runUntil(8);check(f.host.held.isEmpty(),"cleanup telemetry does not change pointer release");
 }
 public static void main(String[]args)throws Exception{tracesSourcesWithoutRepeatingGuards();tracesExactFirstRejectionReason();tracesStopRejectAndWatchdog();tracesCleanupSourceOwnership();System.out.println("PASS BrokerDiagnosticsTest 4 scenarios");}
}

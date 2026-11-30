package com.cq.popo;

import com.cq.popo.core.*;
import java.lang.reflect.*;

/** Executes immutable original APK actions and controller, never signature stubs. */
public final class DelegateCountDragTest {
    static int checks;
    static final String MESSAGE="위임 횟수 늘리기 · 드래그 완료 확인";
    static void check(boolean value,String why){checks++;if(!value)throw new AssertionError(why);}
    static void near(float value,float expected,String why){check(Math.abs(value-expected)<.001f,why+" actual="+value+" expected="+expected);}
    static final class Driver {
        final Controller core=new Controller();final Object helper;
        Driver()throws Exception{core.start();Object value;try{value=Class.forName("com.cq.popo.DelegateCountDrag").getConstructor().newInstance();}catch(ClassNotFoundException old){value=null;}helper=value;}
        Action next(Observation ob)throws Exception{return helper==null?core.next(100000,ob):(Action)helper.getClass().getMethod("next",Controller.class,long.class,Observation.class).invoke(helper,core,100000L,ob);}
        void finish(Action a,boolean delivered)throws Exception{if(helper!=null)helper.getClass().getMethod("onFinished",Action.class,boolean.class).invoke(helper,a,delivered);if(!delivered)core.onActionCancelled(a);}
        void reset()throws Exception{if(helper!=null)helper.getClass().getMethod("reset").invoke(helper);}
    }
    static Observation configured(){Observation ob=new Observation(Observation.Screen.DELEGATE).flag("merchantOn").flag("boostOn").at("max",486,144.5f).at("merchantCheck",292,211.5f).at("boostCheck",312,252).at("start",424,309.5f);ob.width=768;ob.height=355;return ob;}
    static void isDrag(Action a,String why){check(a.kind==Action.Kind.SWIPE,why+" must drag instead of START");near(a.x,247.92f,why+" original start x");near(a.x2,486,why+" original endpoint x");near(a.y,144.5f,why+" original row");near(a.y2,144.5f,why+" original end row");check(a.duration==520&&a.delay==1400,why+" original timing");}
    static void cancelledRetry()throws Exception{
        Driver d=new Driver();Observation ob=configured();Action first=d.next(ob);isDrag(first,"initial attempt");d.finish(first,false);
        Action retry=d.next(ob);isDrag(retry,"cancelled or refused attempt");check(retry!=first,"retry owns a new completion identity");
        for(int i=0;i<100;i++){d.finish(retry,false);retry=d.next(ob);isDrag(retry,"retry "+i);}
        check(d.core.tickets==0&&d.core.keys==0&&d.core.cycles==0,"count retries cannot alter business counters");
        d.finish(retry,true);Action start=d.next(ob);check(start.kind==Action.Kind.TAP&&start.target.equals("start")&&!ob.has("maxOn"),"one completed partial drag permits START without requiring maximum");
    }
    static void completionIdentity()throws Exception{
        Driver d=new Driver();Observation ob=configured();Action old=d.next(ob);d.finish(old,false);Action current=d.next(ob);d.finish(old,true);
        Action notDone=d.next(ob);isDrag(notDone,"old callback cannot complete current attempt");
        d.finish(current,true);isDrag(d.next(ob),"superseded callback cannot complete replacement");
        Action beforeReset=d.next(ob);d.reset();d.finish(beforeReset,true);isDrag(d.next(ob),"late callback after explicit reset");
        Action beforeScene=d.next(ob);Observation unknown=new Observation(Observation.Screen.UNKNOWN);Action wait=d.next(unknown);check(wait.kind==Action.Kind.NONE,"non-DELEGATE delegates unchanged unknown wait");d.finish(beforeScene,true);isDrag(d.next(ob),"late callback after leaving DELEGATE");
        Driver other=new Driver();Action separate=other.next(ob);d.finish(separate,true);isDrag(d.next(ob),"other pane's action identity cannot complete this pane");
    }
    static void originalOrderAndPassThrough()throws Exception{
        Driver d=new Driver();Observation ob=configured();ob.flags.remove("merchantOn");ob.flags.remove("boostOn");check(d.next(ob).target.equals("merchantCheck"),"merchant checkbox stays first");
        ob.flag("merchantOn");check(d.next(ob).target.equals("boostCheck"),"boost checkbox stays second");ob.flag("boostOn");isDrag(d.next(ob),"configured delegate");
        d=new Driver();ob=configured().flag("maxOn");check(d.next(ob).target.equals("start"),"already maximum uses original START without a drag");
        for(Observation.Screen screen:Observation.Screen.values()){
            if(screen==Observation.Screen.DELEGATE)continue;Driver actual=new Driver();Controller expected=new Controller();expected.start();Observation sample=new Observation(screen);sample.width=768;sample.height=355;
            Action a=actual.next(sample),b=expected.next(100000,sample);check(a.kind==b.kind&&a.target.equals(b.target)&&a.message.equals(b.message),screen+" original action stays unchanged");
        }
        d=new Driver();d.core.stop();check(d.next(configured()).kind==Action.Kind.NONE,"stopped original controller cannot authorize a managed drag");
    }
    static void invalidLocationsWait()throws Exception{
        for(String why:new String[]{"missing","width-zero","height-zero","width-nan","height-infinite","x-nan","y-infinite","start-left-padding","end-right-padding","negative-y","bottom-edge"}){
            Driver d=new Driver();Observation ob=configured();
            if(why.equals("missing"))ob.points.remove("max");if(why.equals("width-zero"))ob.width=0;if(why.equals("height-zero"))ob.height=0;if(why.equals("width-nan"))ob.width=Float.NaN;if(why.equals("height-infinite"))ob.height=Float.POSITIVE_INFINITY;
            if(why.equals("x-nan"))ob.at("max",Float.NaN,144);if(why.equals("y-infinite"))ob.at("max",486,Float.POSITIVE_INFINITY);
            if(why.equals("start-left-padding"))ob.at("max",300,144);if(why.equals("end-right-padding"))ob.at("max",705,144);if(why.equals("negative-y"))ob.at("max",486,-1);if(why.equals("bottom-edge"))ob.at("max",486,355);
            check(d.next(ob).kind==Action.Kind.NONE,why+" must wait without emitting START or unsafe input");check(d.next(ob).kind==Action.Kind.NONE,why+" wait cannot burn a one-shot opportunity");
            Observation repaired=configured();isDrag(d.next(repaired),why+" can recover from fresh valid coordinates");
        }
    }
    static void immutableMarker()throws Exception{
        check(Modifier.isFinal(Action.class.getField("target").getModifiers()),"runtime executes actual immutable Action target");
        Class<?> cls=Class.forName("com.cq.popo.DelegateCountDrag");check(cls.getField("MESSAGE").get(null).equals(MESSAGE),"public managed-drag semantic marker");
        Method control=cls.getMethod("isControlDrag",Action.class);Driver d=new Driver();Action managed=d.next(configured());check((Boolean)control.invoke(null,managed),"managed original swipe is recognized by message");
        check(managed.target.isEmpty(),"original immutable empty swipe target is retained");
        Action ordinary=Action.swipe(247.92f,144.5f,486,144.5f,"ordinary");check(!(Boolean)control.invoke(null,ordinary),"ordinary swipes keep original host treatment");
        check(!(Boolean)control.invoke(null,new Object[]{null}),"null is not a managed control drag");
    }
    public static void main(String[] args)throws Exception{
        check(Controller.class.getProtectionDomain().getCodeSource().getLocation().toString().endsWith("/v105-core-original.jar"),"executes actual original controller");
        cancelledRetry();completionIdentity();originalOrderAndPassThrough();invalidLocationsWait();immutableMarker();
        System.out.println("PASS DelegateCountDragTest "+checks+" checks; actual original APK controller and immutable actions");
    }
}

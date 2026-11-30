#!/usr/bin/env python3
"""Execute production panel methods against narrow Android view/window boundaries.

The doubles store Android view properties and deliver touch/click events; pane
start/stop counters deliberately expose cross-pane mutation and double toggles.
No alternate production layout, state formatter or toggle is implemented here.
"""
from pathlib import Path
import os
import re
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]
source = (ROOT / 'integration/java/com/cq/popo/MultiService.java').read_text()


def method(name, optional=False):
    match = re.search(r'(?:public|private|protected)?\s*(?:void|Button|GradientDrawable)\s+' + name + r'\([^)]*\)\s*\{', source)
    if not match:
        if optional:
            return ''
        raise AssertionError('Missing production method: ' + name)
    start = source.index('{', match.start())
    depth, end = 1, start + 1
    while depth:
        depth += (source[end] == '{') - (source[end] == '}')
        end += 1
    return source[match.start():end]


methods = '\n'.join(method(name, name == 'togglePane') for name in (
    'button', 'buttonShape', 'addPanelButton', 'openPanel', 'closePanel',
    'showPanel', 'setCollapsed', 'clampPanel', 'refreshPanel', 'togglePane'))
constants = '\n'.join(re.findall(
    r'(?:private\s+)?static\s+final\s+int\s+(?:PANEL_WIDTH_DP|EXPAND_BUTTON_WIDTH_DP|CLOSE_BUTTON_WIDTH_DP|HANDLE_WIDTH_DP)\s*=\s*[^;]+;', source))
out = ROOT / 'build/multi-panel-controls-tests'
out.mkdir(parents=True, exist_ok=True)
harness = r'''
import java.util.*;
public final class PanelControlsTest {
    static int checks;
    static void check(boolean ok,String message){checks++;if(!ok)throw new AssertionError(message);}
    static final int VISIBLE=0,GONE=8;
    // PRODUCTION_CONSTANTS
    static class Color { static final int WHITE=-1; }
    static class Gravity { static final int CENTER=17,CENTER_VERTICAL=16,TOP=48,LEFT=3; }
    static class PixelFormat { static final int TRANSLUCENT=-3; }
    static class TextUtils { static class TruncateAt { static final Object END=new Object(); } }
    static class SystemClock { static long uptimeMillis(){return 1000;} }
    static class Looper {
        static final Looper MAIN=new Looper();
        static Looper myLooper(){return MAIN;} static Looper getMainLooper(){return MAIN;}
    }
    static class Handler { void post(Runnable r){r.run();} }
    static class Point { int x,y; }
    static class Rect { boolean empty=true; }
    static class GradientDrawable { int color;float radius;void setColor(int v){color=v;}void setCornerRadius(float v){radius=v;} }
    static class StateListDrawable { void addState(int[] states,GradientDrawable drawable){} }
    static class MotionEvent {
        static final int ACTION_DOWN=0,ACTION_UP=1,ACTION_MOVE=2,ACTION_CANCEL=3;
        final int action;final float x,y;
        MotionEvent(int a,float px,float py){action=a;x=px;y=py;}
        int getAction(){return action;}float getRawX(){return x;}float getRawY(){return y;}
    }
    static class View {
        static final int VISIBLE=0,GONE=8;
        interface OnTouchListener { boolean onTouch(View v,MotionEvent e); }
        interface OnClickListener { void onClick(View v); }
        int visibility=VISIBLE,minWidth,minHeight,padLeft,padTop,padRight,padBottom;
        Object params;boolean attached;OnTouchListener touch;OnClickListener click;
        String description="";
        void setVisibility(int v){visibility=v;}int getVisibility(){return visibility;}
        void setPadding(int a,int b,int c,int d){padLeft=a;padTop=b;padRight=c;padBottom=d;}
        void setBackground(Object value){}void setBackgroundColor(int value){}
        void setMinWidth(int v){minWidth=v;}void setMinimumWidth(int v){minWidth=v;}
        void setMinHeight(int v){minHeight=v;}void setMinimumHeight(int v){minHeight=v;}
        void setContentDescription(String v){description=v;}
        void setOnTouchListener(OnTouchListener v){touch=v;}
        void setOnClickListener(OnClickListener v){click=v;}
        void setLayoutParams(Object p){params=p;}Object getLayoutParams(){return params;}
        boolean isAttachedToWindow(){return attached;}
        void post(Runnable r){r.run();}
        int getHeight(){return Math.max(minHeight,28+padTop+padBottom);}
        void performClick(){if(click!=null)click.onClick(this);}
        void press(){
            boolean consumed=touch!=null&&touch.onTouch(this,new MotionEvent(MotionEvent.ACTION_DOWN,0,0));
            if(touch!=null)touch.onTouch(this,new MotionEvent(MotionEvent.ACTION_UP,0,0));
            if(!consumed)performClick();
        }
        void drag(int sx,int sy,int ex,int ey){
            check(touch!=null,"drag target has a touch handler");
            touch.onTouch(this,new MotionEvent(MotionEvent.ACTION_DOWN,sx,sy));
            touch.onTouch(this,new MotionEvent(MotionEvent.ACTION_MOVE,ex,ey));
            touch.onTouch(this,new MotionEvent(MotionEvent.ACTION_UP,ex,ey));
        }
    }
    static class TextView extends View {
        String text="";TextView(Object context){}
        void setText(String v){text=v;}void setTextSize(float v){}void setTextColor(int v){}
        void setSingleLine(boolean v){}void setEllipsize(Object v){}void setMaxLines(int v){}
        void setGravity(int v){}
    }
    static class Button extends TextView { Button(Object context){super(context);}void setAllCaps(boolean v){} }
    static class LinearLayout extends View {
        static final int VERTICAL=1;final List<View> children=new ArrayList<View>();
        LinearLayout(Object context){}void setOrientation(int v){}void setGravity(int v){}
        void addView(View v){children.add(v);}void addView(View v,Object p){v.params=p;children.add(v);}
        static class LayoutParams {
            int width,height,leftMargin;float weight;
            LayoutParams(int w,int h){this(w,h,0);}LayoutParams(int w,int h,float v){width=w;height=h;weight=v;}
        }
    }
    static class WindowManager {
        int adds,removes,updates;final Point size=new Point();
        WindowManager(){size.x=709;size.y=1536;}
        static class LayoutParams {
            static final int WRAP_CONTENT=-2,TYPE_ACCESSIBILITY_OVERLAY=2032,FLAG_NOT_FOCUSABLE=8,FLAG_LAYOUT_IN_SCREEN=256;
            int width,height,x,y,gravity;
            LayoutParams(int w,int h,int type,int flags,int format){width=w;height=h;}
        }
        WindowManager getDefaultDisplay(){return this;}
        void getRealSize(Point p){p.x=size.x;p.y=size.y;}
        void addView(View v,LayoutParams p){adds++;v.attached=true;}
        void removeView(View v){removes++;v.attached=false;}
        void updateViewLayout(View v,LayoutParams p){updates++;}
    }
    static class Dialog {void dismiss(){}}
    static class GameWindowPolicy {
        static class Candidate {}
        static Candidate selected(List<Candidate> c,String pkg,int id){return null;}
        static String position(Candidate c,List<Candidate> all){return "위쪽";}
        static int clampPanelAxis(int p,int edge,int size){return Math.max(0,Math.min(p,Math.max(0,edge-size)));}
    }
    static class DuelSettings {static boolean enabled(PopoService p){return p.duel;}}
    static class PopoService {
        boolean running,duel,rejectStart;int starts,stops,statusCallbacks;Runnable onStatus;
        final android.content.SharedPreferences prefs=new android.content.SharedPreferences();
        boolean running(){return running;}
        void status(){if(onStatus!=null){statusCallbacks++;onStatus.run();}}
        void startRun(){starts++;running=!rejectStart;status();}
        void stopRun(){stops++;running=false;status();}
        android.content.SharedPreferences getSharedPreferences(String key,int mode){return prefs;}
        String selectedPackage(){return "game";}int windowId(){return 1;}
        int cycles(){return 0;}int tickets(){return 0;}int keys(){return 0;}
        String statusText(){return "test status";}
    }
    WindowManager wm=new WindowManager();LinearLayout panel,expandedContent;
    TextView panelHandle;Button collapseButton;Button[] compactRunButtons,runButtons,duelButtons;
    TextView[] labels;WindowManager.LayoutParams panelParams;
    boolean collapsed,wasAnyRunning,destroyed,bindingDialogOpen;Dialog bindingDialog;
    long inputBlockedUntil;int panelWindowId=-1;Rect overlaySnapshot=new Rect();
    final PopoService[] panes={new PopoService(),new PopoService()};final Handler main=new Handler();
    final android.content.SharedPreferences prefs=new android.content.SharedPreferences();
    int dp(int v){return v;}
    PopoService pane(int slot){return slot<1||slot>2?null:panes[slot-1];}
    android.content.SharedPreferences getSharedPreferences(String key,int mode){return prefs;}
    List<GameWindowPolicy.Candidate> gameCandidates(){return Collections.emptyList();}
    Rect overlayBounds(){return overlaySnapshot;}void showBinding(int slot){}
    void stopAll(){for(PopoService p:panes)p.stopRun();}
    // PRODUCTION_METHODS
    LinearLayout header(){return (LinearLayout)panel.children.get(0);}
    Button closeButton(){return (Button)header().children.get(header().children.size()-1);}
    void labels(String one,String two){
        check(compactRunButtons!=null&&compactRunButtons.length==2,"compact pane controls exist");
        check(compactRunButtons[0].text.equals(one),"pane1 state label expected "+one+" got "+compactRunButtons[0].text);
        check(compactRunButtons[1].text.equals(two),"pane2 state label expected "+two+" got "+compactRunButtons[1].text);
    }
    void state(boolean one,boolean two){panes[0].running=one;panes[1].running=two;refreshPanel();}
    static void noStop(View view){
        if(view instanceof TextView)check(!((TextView)view).text.equals("STOP"),"no English STOP button in either UI state");
        if(view instanceof LinearLayout)for(View child:((LinearLayout)view).children)noStop(child);
    }
    void dimensions(){
        check(panelParams.width==220,"panel must start at agreed 220dp, got "+panelParams.width);
        check(panelParams.height==WindowManager.LayoutParams.WRAP_CONTENT,"panel retains content-based height");
        check(collapseButton.minWidth==48,"expand/collapse button is twice original24dp");
        check(closeButton().minWidth==24,"close button remains original24dp");
        check(((LinearLayout.LayoutParams)collapseButton.params).width==48,"expand/collapse layout uses exact48dp width");
        check(((LinearLayout.LayoutParams)closeButton().params).width==24,"close layout uses exact24dp width");
        check(collapseButton.minHeight==28&&closeButton().minHeight==28,"header button height unchanged");
        check(panel.padTop==3&&panel.padBottom==3,"panel vertical padding unchanged");
        LinearLayout.LayoutParams a=(LinearLayout.LayoutParams)compactRunButtons[0].params;
        LinearLayout.LayoutParams b=(LinearLayout.LayoutParams)compactRunButtons[1].params;
        check(a.width==b.width&&a.weight==b.weight&&a.weight>0,"compact pane buttons equally share available space");
        check(compactRunButtons[0].minHeight==28&&compactRunButtons[1].minHeight==28,"number buttons share existing header height");
        noStop(panel);
    }
    static PanelControlsTest fresh(){PanelControlsTest t=new PanelControlsTest();t.showPanel();return t;}
    public static void main(String[] args) throws Exception {
        PanelControlsTest t=fresh();
        // This first behavior fails against v1.0.6, before any new controls exist.
        check(t.panelParams.width==220,"panel must start at agreed 220dp, got "+t.panelParams.width);
        t.dimensions();t.labels("1 ■","2 ■");
        check(t.expandedContent.visibility==GONE,"starts collapsed");
        check(t.panelHandle.text.equals("☷"),"collapsed grip is separate from two pane buttons");
        check(((LinearLayout.LayoutParams)t.panelHandle.params).width==16,"collapsed grip keeps compact fixed width");
        check(t.compactRunButtons[0].visibility==VISIBLE&&t.compactRunButtons[1].visibility==VISIBLE,"compact buttons shown when collapsed");
        t.state(true,false);t.labels("1 ▶","2 ■");
        t.state(false,true);t.labels("1 ■","2 ▶");
        t.state(true,true);t.labels("1 ▶","2 ▶");
        t.state(false,false);t.labels("1 ■","2 ■");
        int firstStarts=t.panes[0].starts,firstStops=t.panes[0].stops,secondStarts=t.panes[1].starts,secondStops=t.panes[1].stops;
        t.compactRunButtons[0].press();t.labels("1 ▶","2 ■");
        check(t.panes[0].starts==firstStarts+1&&t.panes[0].stops==firstStops,"one physical pane1 press starts exactly once");
        check(t.panes[1].starts==secondStarts&&t.panes[1].stops==secondStops,"pane1 start does not touch pane2");
        t.compactRunButtons[1].press();t.labels("1 ▶","2 ▶");
        check(t.panes[1].starts==secondStarts+1&&t.panes[1].stops==secondStops,"one physical pane2 press starts exactly once");
        t.compactRunButtons[0].press();t.labels("1 ■","2 ▶");
        check(t.panes[0].stops==firstStops+1&&t.panes[1].stops==secondStops,"pane1 stop preserves running pane2");
        t.collapseButton.press();t.labels("1 ■","2 ▶");
        check(!t.collapsed&&t.expandedContent.visibility==VISIBLE,"plus expands pane controls");
        check(t.panelParams.width==220&&t.collapseButton.minWidth==48,"expanded width and minus stay correct");
        check(t.collapseButton.text.equals("−"),"expanded button displays minus");
        check(t.compactRunButtons[0].visibility==GONE&&t.compactRunButtons[1].visibility==GONE,"large UI hides compact pane buttons");
        check(((LinearLayout.LayoutParams)t.panelHandle.params).width==0&&((LinearLayout.LayoutParams)t.panelHandle.params).weight==1,"expanded title uses available header space");
        check(t.runButtons[0].text.equals("시작")&&t.runButtons[1].text.equals("정지"),"large UI reflects mixed current pane state");
        t.runButtons[0].press();t.labels("1 ▶","2 ▶");
        check(t.panes[0].starts==firstStarts+2&&t.panes[1].starts==secondStarts+1,"large pane1 button shares independent toggle");
        t.runButtons[1].press();t.labels("1 ▶","2 ■");
        check(t.panes[1].stops==secondStops+1&&t.panes[0].stops==firstStops+1,"large pane2 stop preserves running pane1");
        t.collapseButton.press();t.labels("1 ▶","2 ■");
        check(t.collapsed&&t.collapseButton.text.equals("＋"),"minus returns to compact plus");
        t.compactRunButtons[1].performClick();t.labels("1 ▶","2 ▶");
        check(t.panes[1].starts==secondStarts+2,"accessibility click operates pane2 exactly once");
        int x=t.panelParams.x,y=t.panelParams.y;
        firstStarts=t.panes[0].starts;secondStarts=t.panes[1].starts;
        t.panelHandle.drag(100,100,145,160);
        check(t.panelParams.x==x+45&&t.panelParams.y==y+60,"grip moves panel without toggling a pane");
        check(t.panes[0].starts==firstStarts&&t.panes[1].starts==secondStarts,"drag does not start panes");
        check(t.prefs.getInt("x",-1)==t.panelParams.x&&t.prefs.getInt("y",-1)==t.panelParams.y,"drag persists final position");
        int savedX=t.panelParams.x,savedY=t.panelParams.y;
        Button detached=t.compactRunButtons[0];t.closeButton().press();
        check(t.panel==null&&t.compactRunButtons==null,"close releases compact control references");
        check(!t.panes[0].running&&!t.panes[1].running,"close preserves existing stop-both behavior");
        check(t.wm.removes==1,"close removes the window once");
        t.refreshPanel();t.openPanel();t.labels("1 ■","2 ■");
        check(t.wm.adds==2&&t.panelParams.x==savedX&&t.panelParams.y==savedY,"reopen recreates controls at last position");
        check(detached!=t.compactRunButtons[0],"reopen does not reuse detached buttons");
        t.wm.size.x=180;t.clampPanel();check(t.panelParams.width==180&&t.panelParams.x==0,"narrow display clamps compact width to screen");
        t.setCollapsed(false);check(t.panelParams.width==180&&t.panelParams.x==0,"narrow display clamps expanded width equally");
        t.wm.size.x=709;t.setCollapsed(true);check(t.panelParams.width==220,"normal display restores compact width");
        PanelControlsTest edge=new PanelControlsTest();edge.prefs.edit().putInt("x",600).putInt("y",100).apply();edge.showPanel();
        check(edge.panelParams.width==220&&edge.panelParams.x==489,"restored collapsed position clamps using final220dp width");
        PanelControlsTest auto=fresh();auto.setCollapsed(false);auto.runButtons[1].press();auto.labels("1 ■","2 ▶");
        check(auto.collapsed&&auto.expandedContent.visibility==GONE,"starting first active pane from expanded UI retains existing auto-collapse");
        check(auto.runButtons[0].text.equals("시작")&&auto.runButtons[1].text.equals("정지"),"auto-collapse still refreshes hidden large controls");
        auto.compactRunButtons[1].press();auto.labels("1 ■","2 ■");
        check(auto.panes[0].starts==0&&auto.panes[0].stops==0&&auto.panes[1].starts==1&&auto.panes[1].stops==1,"compact pane2 stops independently without touching stopped pane1");
        java.lang.reflect.Method toggle=PanelControlsTest.class.getDeclaredMethod("togglePane",int.class);toggle.setAccessible(true);
        toggle.invoke(auto,0);toggle.invoke(auto,3);
        check(auto.panes[0].starts==0&&auto.panes[1].starts==1,"invalid slot callbacks cannot toggle either pane");
        auto.destroyed=true;auto.compactRunButtons[0].press();
        check(auto.panes[0].starts==0&&auto.panes[1].starts==1,"destroyed service callbacks cannot restart a pane");
        // Actual pane start/stop may synchronously status()->host.refreshPanel()
        // before togglePane reaches its final refresh. Exercise this boundary
        // rather than assuming state notification only happens after return.
        PanelControlsTest sync=fresh();
        for(PopoService p:sync.panes)p.onStatus=sync::refreshPanel;
        sync.setCollapsed(false);sync.runButtons[0].press();sync.labels("1 ▶","2 ■");
        check(sync.collapsed&&sync.expandedContent.visibility==GONE,"synchronous start notification auto-collapses safely");
        check(sync.runButtons[0].text.equals("정지")&&sync.runButtons[1].text.equals("시작"),"reentrant start refreshes large controls with final state");
        check(sync.panes[0].statusCallbacks==1&&sync.panes[1].statusCallbacks==0,"reentrant pane1 start only notifies its pane");
        sync.compactRunButtons[1].press();sync.labels("1 ▶","2 ▶");
        sync.compactRunButtons[0].press();sync.labels("1 ■","2 ▶");
        check(sync.panes[0].starts==1&&sync.panes[0].stops==1&&sync.panes[1].starts==1&&sync.panes[1].stops==0,"reentrant compact stop preserves peer run and counts");
        sync.setCollapsed(false);sync.runButtons[1].press();sync.labels("1 ■","2 ■");
        check(!sync.collapsed&&sync.expandedContent.visibility==VISIBLE,"synchronous stop keeps expanded controls available");
        check(sync.runButtons[0].text.equals("시작")&&sync.runButtons[1].text.equals("시작"),"reentrant stop updates both large labels");
        check(sync.panes[0].statusCallbacks==2&&sync.panes[1].statusCallbacks==2,"all synchronous start and stop notifications exercised");
        // Refused starts are attempts, never an optimistic UI state change.
        PanelControlsTest refused=fresh();
        for(PopoService p:refused.panes)p.onStatus=refused::refreshPanel;
        refused.panes[0].rejectStart=true;refused.compactRunButtons[0].press();refused.labels("1 ■","2 ■");
        check(refused.panes[0].starts==1&&!refused.panes[0].running&&refused.panes[0].statusCallbacks==1,"refused compact start retains actual stopped state");
        check(refused.panes[1].starts==0&&refused.panes[1].stops==0,"refused compact start leaves peer untouched");
        check(refused.runButtons[0].text.equals("시작")&&refused.runButtons[1].text.equals("시작"),"large labels remain stopped after compact refusal");
        refused.setCollapsed(false);refused.runButtons[0].press();refused.labels("1 ■","2 ■");
        check(!refused.collapsed&&refused.expandedContent.visibility==VISIBLE,"refused expanded start does not auto-collapse");
        check(refused.panes[0].starts==2&&!refused.panes[0].running&&refused.runButtons[0].text.equals("시작"),"refused expanded start retains stopped labels");
        refused.panes[1].rejectStart=true;refused.runButtons[1].press();refused.labels("1 ■","2 ■");
        check(refused.panes[0].starts==2&&refused.panes[0].stops==0&&refused.panes[1].starts==1&&refused.panes[1].stops==0,"pane2 refused expanded start does not retry or mutate peer");
        refused.panes[0].rejectStart=false;refused.runButtons[0].press();refused.labels("1 ▶","2 ■");
        refused.compactRunButtons[1].press();refused.labels("1 ▶","2 ■");
        check(refused.panes[0].running&&refused.panes[0].starts==3&&refused.panes[0].stops==0,"pane2 refused compact start preserves running peer");
        check(refused.panes[1].starts==2&&refused.panes[1].statusCallbacks==2&&!refused.panes[1].running,"pane2 refusal notifies without optimistic triangle");
        System.out.println("PanelControlsTest PASS "+checks+" checks");
    }
}
'''.replace('// PRODUCTION_METHODS', methods).replace('// PRODUCTION_CONSTANTS', constants)
(out / 'PanelControlsTest.java').write_text(harness)
(out / 'android/content').mkdir(parents=True, exist_ok=True)
(out / 'android/content/SharedPreferences.java').write_text('''package android.content;
public final class SharedPreferences {
 private final java.util.Map<String,Integer> values=new java.util.HashMap<String,Integer>();
 public int getInt(String key,int fallback){return values.containsKey(key)?values.get(key):fallback;}
 public Editor edit(){return new Editor();}
 public final class Editor {
  public Editor putInt(String key,int value){values.put(key,value);return this;}
  public Editor putBoolean(String key,boolean value){return this;} public void apply(){}
 }
}
''')
(out / 'android/R.java').write_text('package android; public final class R {public static final class attr {public static final int state_pressed=1;}}\n')
java = Path(shutil.which('java')).resolve()
env = dict(os.environ)
lib = java.parent.parent / 'lib'
env['LD_LIBRARY_PATH'] = os.pathsep.join((str(lib), str(lib / 'server'), env.get('LD_LIBRARY_PATH', '')))
subprocess.run([str(java), '-m', 'jdk.compiler/com.sun.tools.javac.Main', '--release', '8', '-encoding', 'UTF-8', '-d', str(out), str(out/'PanelControlsTest.java'), str(out/'android/content/SharedPreferences.java'), str(out/'android/R.java')], check=True, env=env)
subprocess.run([str(java), '-cp', str(out), 'PanelControlsTest'], check=True, env=env)

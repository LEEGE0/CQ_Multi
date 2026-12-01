package com.cq.popo;
import android.content.*;import android.graphics.*;import android.os.*;import android.accessibilityservice.*;import com.cq.duel.TouchController;import java.util.*;
/** Native context, dispatch and geometry evidence are deliberately observable boundaries. */
final class MultiService extends Context {
 final Handler main=new Handler();final Broker broker=new Broker();final Map<String,MemoryPrefs> saved=new HashMap<>();final List<String> traces=new ArrayList<>(),ownerCalls=new ArrayList<>();
 boolean allowed=true,safePath=true,maskCurrent=true,quizOwns,quizWaits,duelOwns,duelEnabled;DuelSnapshot capture;int wakes;
 Handler mainHandler(){return main;}Broker broker(){return broker;}void refreshPanel(){}void wakeCapture(){wakes++;}void wakeCaptureAt(long due){wakes++;}
 void trace(String channel,String message){traces.add(channel+" "+message);}boolean slotAllowed(PopoService pane){return allowed;}
 Rect overlayBounds(){return new Rect();}boolean pathAvoidsOverlay(Path path){return true;}boolean pathAvoidsOcclusion(PopoService pane,Path path){return safePath;}
 boolean frameMaskCurrent(PopoService pane,PaneOcclusion coverage){return maskCurrent;}
 @Override public SharedPreferences getSharedPreferences(String name,int mode){MemoryPrefs prefs=saved.get(name);if(prefs==null){prefs=new MemoryPrefs();saved.put(name,prefs);}return prefs;}
 static final class MemoryPrefs implements SharedPreferences {
  final Map<String,Object> values=new HashMap<>();public String getString(String key,String fallback){return values.containsKey(key)?(String)values.get(key):fallback;}public int getInt(String key,int fallback){return values.containsKey(key)?(Integer)values.get(key):fallback;}
  public Editor edit(){return new Editor(){public Editor putString(String key,String value){values.put(key,value);return this;}public Editor putInt(String key,int value){values.put(key,value);return this;}public void apply(){}};}
 }
 static final class Submission {
  final PopoService pane;final GestureDescription gesture;final AccessibilityService.GestureResultCallback callback;final TouchController.Guard guard;final Runnable accepted;boolean started;
  Submission(PopoService pane,GestureDescription gesture,AccessibilityService.GestureResultCallback callback,TouchController.Guard guard,Runnable accepted){this.pane=pane;this.gesture=gesture;this.callback=callback;this.guard=guard;this.accepted=accepted;}
 }
 final class Broker {
  final List<Submission> queued=new ArrayList<>(),physical=new ArrayList<>();boolean ready(){return true;}boolean reset(){return true;}void cancel(PopoService pane){}
  boolean submit(PopoService pane,GestureDescription gesture,AccessibilityService.GestureResultCallback callback,Handler callbackHandler,Runnable accepted,TouchController.Guard guard,boolean repeat){queued.add(new Submission(pane,gesture,callback,guard,accepted));return true;}
  boolean accept(int index){Submission item=queued.get(index);if(!item.guard.allowed())return false;if(!item.started){item.started=true;physical.add(item);if(item.accepted!=null)item.accepted.run();}return true;}
  boolean deliver(int index){Submission item=queued.get(index);if(!accept(index))return false;item.callback.onCompleted(item.gesture);return true;}
 }
}

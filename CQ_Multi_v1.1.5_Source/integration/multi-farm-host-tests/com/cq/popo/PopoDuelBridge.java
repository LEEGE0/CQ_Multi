package com.cq.popo;
import android.graphics.Rect;import android.view.accessibility.AccessibilityEvent;import com.cq.popo.core.Observation;
/** Ownership boundary: full bridge/vision is exercised by test_multi_duel_menu_protection.py. */
final class PopoDuelBridge {
 private final PopoService pane;PopoDuelBridge(PopoService pane){this.pane=pane;}void reset(){}void close(){}void onUnavailable(){}void onGeometryChanged(){}void pauseForQuiz(){}void onAccessibilityEvent(AccessibilityEvent event){}
 boolean active(){return pane.host.duelOwns;}boolean acceptsHost(int session,String target){return false;}
 boolean onFrame(int session,Observation observation,Rect bounds){pane.host.ownerCalls.add("duel"+pane.slot);return pane.host.duelOwns;}
}

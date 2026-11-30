package com.cq.popo;
import android.graphics.Rect;import com.cq.popo.core.Observation;
final class PopoQuizBridge {
 private final PopoService pane;PopoQuizBridge(PopoService pane){this.pane=pane;}void reset(){}void suspend(){}
 boolean onFrame(int session,Observation observation,Rect bounds){pane.host.ownerCalls.add("quiz"+pane.slot);return pane.host.quizOwns||pane.host.quizWaits;}
 boolean ownsInput(){return pane.host.quizOwns;}
}

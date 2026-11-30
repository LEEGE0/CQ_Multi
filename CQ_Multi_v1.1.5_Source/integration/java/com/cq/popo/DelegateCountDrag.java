package com.cq.popo;

import com.cq.popo.core.Action;
import com.cq.popo.core.Controller;
import com.cq.popo.core.Observation;

/** One completed repeat-count drag is enough; reaching maximum is optional. */
public final class DelegateCountDrag {
    public static final String MESSAGE="위임 횟수 늘리기 · 드래그 완료 확인";
    private boolean armed,completed;
    private Action active;

    public Action next(Controller core,long now,Observation observation){
        if(observation==null||observation.screen!=Observation.Screen.DELEGATE||!core.isRunning()){
            reset();return core.next(now,observation);
        }
        if(!observation.has("merchantOn")||!observation.has("boostOn")||observation.has("maxOn")||completed){
            active=null;return core.next(now,observation);
        }
        Observation.Point endpoint=observation.p("max");
        float width=observation.width,height=observation.height;
        if(endpoint==null||!finite(width)||!finite(height)||width<=0||height<=0||!finite(endpoint.x)||!finite(endpoint.y))
            return waitForLocation();
        float from=endpoint.x-width*.31f;
        // Source frames include the same 105-pixel margins as the 1170-wide
        // canonical canvas. Both ends must stay inside its visible game.
        double left=width*(105.0/1170.0),right=width*(1065.0/1170.0);
        if(!finite(from)||from<left||endpoint.x>=right||endpoint.y<0||endpoint.y>=height)
            return waitForLocation();
        if(!armed){
            // Advance only the original one-shot state. A proposed START here
            // is held until a managed drag actually completes.
            core.next(now,observation);armed=true;
        }
        active=Action.swipe(from,endpoint.y,endpoint.x,endpoint.y,MESSAGE);
        return active;
    }

    private Action waitForLocation(){active=null;return Action.waitFor("위임 횟수 위치 재확인 중");}
    private static boolean finite(float value){return !Float.isNaN(value)&&!Float.isInfinite(value);}

    public void onFinished(Action action,boolean delivered){
        if(active!=action||action==null)return;
        active=null;if(delivered)completed=true;
    }
    public void reset(){armed=false;completed=false;active=null;}
    public static boolean isControlDrag(Action action){return action!=null&&action.kind==Action.Kind.SWIPE&&MESSAGE.equals(action.message);}
}

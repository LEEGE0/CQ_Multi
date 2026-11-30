package com.cq.popo;

import android.view.MotionEvent;
import android.view.View;
import android.widget.Button;

/** Stop before another combat packet can cancel the user's button-up event. */
public final class DuelControlBindings {
    private DuelControlBindings(){}
    public static void bind(Button button,final PopoService service,final boolean hide){
        button.setOnTouchListener(new View.OnTouchListener(){
            private boolean consumed;
            @Override public boolean onTouch(View view,MotionEvent event){
                int action=event.getActionMasked();
                if(action==MotionEvent.ACTION_DOWN){
                    consumed=service.duelIsActive();
                    if(consumed){if(hide)service.stopAndHidePanel();else service.stopRun();}
                }
                boolean handled=consumed;
                if(action==MotionEvent.ACTION_UP||action==MotionEvent.ACTION_CANCEL)consumed=false;
                return handled;
            }
        });
    }
}

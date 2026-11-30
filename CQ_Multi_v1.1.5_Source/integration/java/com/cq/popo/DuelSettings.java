package com.cq.popo;

import android.content.Context;
import android.graphics.Color;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;

/** One persisted opt-in; the existing Popo settings and launcher remain in charge. */
public final class DuelSettings {
    private static final String KEY="duel_during_timer";
    private DuelSettings(){}
    public static boolean enabled(Context context){return context.getSharedPreferences("state",0).getBoolean(KEY,false);}
    public static void attach(final Context context,LinearLayout content){
        Switch toggle=new Switch(context);
        toggle.setText("포포 타이머 대기 중 결투장 사용");
        toggle.setTextColor(Color.WHITE);toggle.setTextSize(16);
        toggle.setPadding(0,16,0,12);toggle.setChecked(enabled(context));
        toggle.setOnCheckedChangeListener((button,checked)->context.getSharedPreferences("state",0).edit().putBoolean(KEY,checked).apply());
        content.addView(toggle,new LinearLayout.LayoutParams(-1,-2));
        TextView note=new TextView(context);
        note.setText("ON: 포포 대기 중 티켓이 남아 있으면 결투를 계속하고, 티켓이 0개일 때만 마을로 돌아와 타이머를 확인합니다. OFF: 기존 포포작으로 진행합니다. 이미 입장한 결투는 마친 뒤 돌아옵니다.");
        note.setTextColor(0xffc5b8cb);note.setTextSize(13);note.setPadding(0,0,0,16);
        content.addView(note,new LinearLayout.LayoutParams(-1,-2));
    }
}

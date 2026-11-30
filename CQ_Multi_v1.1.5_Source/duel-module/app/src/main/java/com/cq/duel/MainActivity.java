package com.cq.duel;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.pm.ResolveInfo;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.os.Handler;
import android.provider.Settings;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.widget.*;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;

public final class MainActivity extends Activity {
    private Config config;
    private TextView state,game;
    private EditText ax,ay,bx,by,interval;
    private final Handler handler=new Handler();
    private final Runnable refresh=new Runnable(){public void run(){if(state!=null)state.setText(DuelService.status+("\n마지막 확인: "+DuelService.lastTicketState.label));handler.postDelayed(this,700);}};
    private int dp(float x){return Math.round(x*getResources().getDisplayMetrics().density);}
    private GradientDrawable bg(int color,int radius){GradientDrawable b=new GradientDrawable();b.setColor(color);b.setCornerRadius(dp(radius));return b;}
    private TextView text(String value,int size,int color){TextView t=new TextView(this);t.setText(value);t.setTextSize(size);t.setTextColor(color);t.setPadding(0,dp(4),0,dp(4));return t;}
    private LinearLayout card(LinearLayout root,String title){LinearLayout c=new LinearLayout(this);c.setOrientation(1);c.setPadding(dp(18),dp(14),dp(18),dp(16));c.setBackground(bg(Color.WHITE,18));LinearLayout.LayoutParams p=new LinearLayout.LayoutParams(-1,-2);p.setMargins(0,dp(12),0,0);root.addView(c,p);TextView h=text(title,18,Color.rgb(50,40,49));h.setTypeface(null,Typeface.BOLD);c.addView(h);return c;}
    private Button button(String label,int color){Button b=new Button(this);b.setText(label);b.setTextColor(Color.WHITE);b.setTextSize(15);b.setAllCaps(false);b.setBackground(bg(color,12));LinearLayout.LayoutParams p=new LinearLayout.LayoutParams(-1,dp(49));p.setMargins(0,dp(8),0,0);b.setLayoutParams(p);return b;}
    private EditText field(LinearLayout row,String label,int value){LinearLayout c=new LinearLayout(this);c.setOrientation(1);row.addView(c,new LinearLayout.LayoutParams(0,-2,1));c.addView(text(label,12,Color.DKGRAY));EditText e=new EditText(this);e.setText(String.valueOf(value));e.setTextSize(18);e.setInputType(InputType.TYPE_CLASS_NUMBER);e.setSingleLine();c.addView(e);return e;}
    @Override public void onCreate(Bundle b){super.onCreate(b);config=Config.load(this);
        ScrollView scroll=new ScrollView(this);scroll.setFillViewport(true);scroll.setBackgroundColor(Color.rgb(246,242,238));
        LinearLayout root=new LinearLayout(this);root.setOrientation(1);root.setPadding(dp(22),dp(22),dp(22),dp(32));scroll.addView(root);setContentView(scroll);
        scroll.setOnApplyWindowInsetsListener((v,insets)->{v.setPadding(insets.getSystemWindowInsetLeft(),insets.getSystemWindowInsetTop(),insets.getSystemWindowInsetRight(),insets.getSystemWindowInsetBottom());return insets;});
        LinearLayout hero=new LinearLayout(this);hero.setGravity(Gravity.CENTER_VERTICAL);ImageView icon=new ImageView(this);icon.setImageResource(R.drawable.icon_swords);hero.addView(icon,new LinearLayout.LayoutParams(dp(76),dp(76)));LinearLayout titles=new LinearLayout(this);titles.setOrientation(1);titles.setPadding(dp(14),0,0,0);TextView title=text("크퀘 결투장",27,Color.rgb(41,30,40));title.setTypeface(null,Typeface.BOLD);titles.addView(title);titles.addView(text("v0.1.9 · 결투장 반복 진행",13,Color.GRAY));hero.addView(titles);root.addView(hero);
        LinearLayout current=card(root,"진행 상태");state=text(DuelService.status,15,Color.rgb(122,38,50));current.addView(state);current.addView(text("입장 전 티켓 확인 → 준비 → 로딩부터 두 지점 터치 → 다음 경기",13,Color.DKGRAY));
        LinearLayout setup=card(root,"시작 준비");game=text(config.gameLabel,16,Color.rgb(41,30,40));setup.addView(game);
        Button choose=button("게임 선택",Color.rgb(71,65,76));setup.addView(choose);choose.setOnClickListener(v->chooseGame());
        Button permission=button("접근성 서비스 설정",Color.rgb(71,65,76));setup.addView(permission);permission.setOnClickListener(v->startActivity(new Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS)));
        LinearLayout actions=new LinearLayout(this);actions.setOrientation(0);setup.addView(actions);Button start=button("시작",Color.rgb(158,44,56)),stop=button("중지",Color.rgb(80,83,88));LinearLayout.LayoutParams p=new LinearLayout.LayoutParams(0,dp(52),1);p.setMargins(0,dp(12),dp(5),0);actions.addView(start,p);LinearLayout.LayoutParams q=new LinearLayout.LayoutParams(0,dp(52),1);q.setMargins(dp(5),dp(12),0,0);actions.addView(stop,q);start.setOnClickListener(v->startRun());stop.setOnClickListener(v->{if(DuelService.instance!=null)DuelService.instance.stop();});
        LinearLayout coords=card(root,"두 지점 터치");coords.addView(text("2340 × 1080 영상 기준 · 왼쪽 위가 (0, 0)\nA: 여신 게이지 / B: 블록 줄 오른쪽",13,Color.DKGRAY));LinearLayout rowA=new LinearLayout(this),rowB=new LinearLayout(this),rowI=new LinearLayout(this);coords.addView(rowA);coords.addView(rowB);coords.addView(rowI);ax=field(rowA,"A 가로 X",config.ax);ay=field(rowA,"A 세로 Y",config.ay);bx=field(rowB,"B 가로 X",config.bx);by=field(rowB,"B 세로 Y",config.by);interval=field(rowI,"반복 간격 (ms, 80~2000)",config.intervalMs);Button save=button("터치 설정 저장",Color.rgb(71,65,76));coords.addView(save);save.setOnClickListener(v->{if(saveConfig())Toast.makeText(this,"저장했습니다. 다음 시작부터 적용됩니다.",Toast.LENGTH_SHORT).show();});
        LinearLayout rules=card(root,"진행 조건");rules.addView(text("티켓 1개 이상: 결투 입장\n티켓 0개: 다른 분기 소스 연결 대기\n수량을 읽지 못하면 다시 확인\n마지막 티켓으로 입장한 경기는 계속 진행",14,Color.DKGRAY));rules.addView(text("여신은 게임에서 미리 선택해주세요.\n퀴즈와 티켓 0개 동작은 각각 별도 소스 연결 전까지 입력을 보류합니다.",13,Color.rgb(122,38,50)));
        root.addView(text("Android 11 이상 · 화면 인식은 기기 안에서 처리\n실제 게임에서의 좌표·인식 확인이 필요한 첫 개발본입니다.",12,Color.GRAY));
    }
    private boolean saveConfig(){try{Config next=new Config();next.gamePackage=config.gamePackage;next.gameLabel=config.gameLabel;next.ax=Integer.parseInt(ax.getText().toString());next.ay=Integer.parseInt(ay.getText().toString());next.bx=Integer.parseInt(bx.getText().toString());next.by=Integer.parseInt(by.getText().toString());next.intervalMs=Integer.parseInt(interval.getText().toString());if(next.ax<210||next.ax>=2130||next.bx<210||next.bx>=2130||next.ay<0||next.ay>=1080||next.by<0||next.by>=1080||next.intervalMs<80||next.intervalMs>2000)throw new IllegalArgumentException();config=next;config.save(this);return true;}catch(RuntimeException e){Toast.makeText(this,"좌표 범위: X 210~2129, Y 0~1079 / 간격 80~2000ms",Toast.LENGTH_LONG).show();return false;}}
    private void startRun(){if(!saveConfig())return;if(config.gamePackage.isEmpty()){Toast.makeText(this,"진행할 게임을 먼저 선택해주세요",Toast.LENGTH_SHORT).show();return;}DuelService s=DuelService.instance;if(s==null){Toast.makeText(this,"접근성 서비스에서 크퀘 결투장을 켜주세요",Toast.LENGTH_LONG).show();return;}s.start(config);if(!DuelService.running)return;Intent launch=getPackageManager().getLaunchIntentForPackage(config.gamePackage);if(launch!=null)startActivity(launch);else Toast.makeText(this,"게임을 직접 열어주세요",Toast.LENGTH_SHORT).show();}
    private void chooseGame(){
        Intent intent=new Intent(Intent.ACTION_MAIN);intent.addCategory(Intent.CATEGORY_LAUNCHER);List<ResolveInfo> list=getPackageManager().queryIntentActivities(intent,0);Collections.sort(list,(a,b)->a.loadLabel(getPackageManager()).toString().compareTo(b.loadLabel(getPackageManager()).toString()));List<String> labels=new ArrayList<>(),packages=new ArrayList<>();HashSet<String> seen=new HashSet<>();
        for(ResolveInfo r:list){String pkg=r.activityInfo.packageName;if(pkg.equals(getPackageName())||!seen.add(pkg))continue;labels.add(r.loadLabel(getPackageManager()).toString());packages.add(pkg);}
        if(labels.isEmpty()){Toast.makeText(this,"실행 가능한 게임 목록을 찾지 못했습니다",Toast.LENGTH_LONG).show();return;}
        new AlertDialog.Builder(this).setTitle("진행할 게임 선택").setItems(labels.toArray(new String[0]),(d,which)->{if(DuelService.instance!=null)DuelService.instance.stop();config.gamePackage=packages.get(which);config.gameLabel=labels.get(which);config.save(this);game.setText(config.gameLabel);}).setNegativeButton("닫기",null).show();
    }
    @Override protected void onResume(){super.onResume();handler.removeCallbacks(refresh);handler.post(refresh);}
    @Override protected void onPause(){handler.removeCallbacks(refresh);super.onPause();}
}

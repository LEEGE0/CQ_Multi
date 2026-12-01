package com.cq.popo;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.os.Bundle;
import android.os.Build;
import android.os.SystemClock;
import android.net.Uri;
import android.graphics.Bitmap;
import android.widget.Toast;
import java.io.IOException;
import java.io.OutputStream;
import android.provider.Settings;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Spinner;
import android.widget.Switch;
import android.widget.TextView;
import com.cq.popo.core.Controller;
import java.util.List;

/** Separate app settings; every setting and counter belongs to one stable slot. */
public final class MultiActivity extends Activity {
    private static final int SAVE_DIAGNOSTICS=104;
    private DiagnosticExport pendingDiagnostics;
    private MultiDiagnostics.Snapshot openedGameDiagnostics;
    private GameDiagnosticsArchive.Lease diagnosticLease;
    private boolean preserveOpenedGame;
    private boolean diagnosticsStarted;
    private boolean retainingDiagnosticLease;
    private static volatile boolean exportingDiagnostics;
    protected void onCreate(Bundle state){
        super.onCreate(state);
        Object retained=getLastNonConfigurationInstance();
        if(retained instanceof DiagnosticState){
            DiagnosticState previous=(DiagnosticState)retained;
            pendingDiagnostics=previous.pending;openedGameDiagnostics=previous.game;diagnosticLease=previous.lease;preserveOpenedGame=true;
        }
        render();
    }
    public Object onRetainNonConfigurationInstance(){
        retainingDiagnosticLease=pendingDiagnostics!=null&&diagnosticLease!=null;
        return new DiagnosticState(pendingDiagnostics,openedGameDiagnostics,retainingDiagnosticLease?diagnosticLease:null);
    }
    protected void onStart(){
        super.onStart();
        diagnosticsStarted=true;
        if(diagnosticLease==null){
            diagnosticLease=MultiService.openGameDiagnostics();
            if(!preserveOpenedGame)openedGameDiagnostics=diagnosticLease.game;
        }
        preserveOpenedGame=false;
    }
    protected void onStop(){
        diagnosticsStarted=false;
        preserveOpenedGame=isChangingConfigurations()||pendingDiagnostics!=null;
        // The outstanding picker also owns the checkpoint until its result.
        if(pendingDiagnostics==null)releaseDiagnosticLease();
        super.onStop();
    }
    private void releaseDiagnosticLease(){if(diagnosticLease!=null){diagnosticLease.close(SystemClock.uptimeMillis());diagnosticLease=null;}}
    protected void onDestroy(){
        try{super.onDestroy();}
        finally{if(!isChangingConfigurations()||!retainingDiagnosticLease)releaseDiagnosticLease();}
    }
    protected void onResume(){super.onResume();render();}
    private TextView text(String value,int size){TextView view=new TextView(this);view.setText(value);view.setTextColor(Color.WHITE);view.setTextSize(size);view.setPadding(0,8,0,8);return view;}
    private Button button(String title,View.OnClickListener listener){Button view=new Button(this);view.setText(title);view.setOnClickListener(listener);return view;}
    private void render(){
        ScrollView scroll=new ScrollView(this);scroll.setBackgroundColor(0xff131725);
        LinearLayout content=new LinearLayout(this);content.setOrientation(LinearLayout.VERTICAL);int padding=Math.round(22*getResources().getDisplayMetrics().density);content.setPadding(padding,padding,padding,padding);scroll.addView(content);
        content.addView(text("크퀘 멀티",30));content.addView(text("1.2.2 · "+MultiDiagnostics.BUILD_ID+" · 두 게임 창을 함께 진행",16));
        content.addView(text("1. 접근성에서 ‘크퀘 멀티’를 켜세요.\n2. 크퀘 두 개를 분할 화면으로 여세요.\n3. 작은 패널의 ＋를 눌러 각 창을 연결하고 시작하세요. 손잡이로 패널을 이동할 수 있습니다.\n×를 누르면 두 게임을 정지하고 패널을 닫습니다.",15));
        content.addView(button("접근성 설정 열기",view->startActivity(new Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS))));
        MultiService service=MultiService.instance;
        content.addView(text(service==null?"접근성 연결 대기":"접근성 연결됨 · 게임 위 패널 사용 가능",14));
        content.addView(button("조작 패널 열기",view->{MultiService live=MultiService.instance;if(live!=null){live.openPanel();finish();}else startActivity(new Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS));}));
        content.addView(button("정지하고 조작 패널 닫기",view->{MultiService live=MultiService.instance;if(live!=null)live.closePanel();}));
        content.addView(button("진단 파일 저장",view->saveDiagnostics()));
        content.addView(text("게임에서 문제가 생긴 뒤 여기서 진단 파일을 저장하세요. 최근 창 상태와 슬롯별 판독 화면이 포함됩니다.",14));
        for(int slot=1;slot<=2;slot++){
            final int selectedSlot=slot;
            SharedPreferences prefs=getSharedPreferences("state-slot"+slot,0);
            content.addView(text("슬롯 "+slot,22));
            String[] stages=new String[ChallengeStages.COUNT];for(int i=0;i<stages.length;i++)stages[i]=ChallengeStages.name(i+1);
            content.addView(text("포포작 스테이지",14));
            Spinner spinner=new Spinner(this);ArrayAdapter<String> adapter=new ArrayAdapter<>(this,android.R.layout.simple_spinner_dropdown_item,stages);spinner.setAdapter(adapter);spinner.setSelection(Math.max(0,Math.min(ChallengeStages.COUNT-1,prefs.getInt("target_stage",3)-1)));
            spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener(){
                public void onItemSelected(AdapterView<?> parent,View view,int position,long id){prefs.edit().putInt("target_stage",position+1).apply();MultiService live=MultiService.instance;if(live!=null)live.pane(selectedSlot).setTargetStage(position+1);}
                public void onNothingSelected(AdapterView<?> parent){}
            });content.addView(spinner);
            Switch duel=new Switch(this);duel.setText("포포 타이머 대기 중 결투");duel.setTextColor(Color.WHITE);duel.setChecked(prefs.getBoolean("duel_during_timer",false));duel.setOnCheckedChangeListener((view,checked)->{prefs.edit().putBoolean("duel_during_timer",checked).apply();MultiService live=MultiService.instance;if(live!=null)live.refreshPanel();});content.addView(duel);
            PopoService pane=service==null?null:service.pane(slot);
            int cycles=pane==null?prefs.getInt("cycles",0):pane.cycles(),tickets=pane==null?prefs.getInt("tickets",0):pane.tickets(),keys=pane==null?prefs.getInt("keys",0):pane.keys();
            content.addView(text("완료 "+cycles+"회 · 티켓 "+tickets+" · 열쇠 "+keys,14));
            content.addView(button("게임 창 선택",view->chooseWindow(selectedSlot)));
            content.addView(button("슬롯 "+slot+" 정지",view->{MultiService live=MultiService.instance;if(live!=null)live.pane(selectedSlot).stopRun();}));
            content.addView(button("카운터 초기화",view->{MultiService live=MultiService.instance;if(live!=null)live.pane(selectedSlot).resetCounters();else prefs.edit().putInt("cycles",0).putInt("tickets",0).putInt("keys",0).apply();render();}));
        }
        content.addView(text("결투 ON: 타이머 대기 중 티켓이 남아 있으면 결투를 이어 가며, 티켓이 0개일 때 마을로 돌아옵니다. 이미 시작한 결투는 결과까지 유지합니다. 선택한 팀과 여신을 사용합니다.\n\n창이 사라지거나 다른 앱이 덮으면 해당 슬롯만 입력을 보류합니다. 창 ID가 바뀌면 ‘게임 창 선택’에서 다시 연결하세요.",14));
        content.addView(button("전체 STOP",view->{MultiService live=MultiService.instance;if(live!=null)live.stopAll();}));
        content.addView(button("게임으로 돌아가기",view->finish()));setContentView(scroll);
    }
    static final class DiagnosticState {
        final DiagnosticExport pending;
        final MultiDiagnostics.Snapshot game;
        final GameDiagnosticsArchive.Lease lease;
        DiagnosticState(DiagnosticExport pending,MultiDiagnostics.Snapshot game,GameDiagnosticsArchive.Lease lease){this.pending=pending;this.game=game;this.lease=lease;}
    }
    static final class DiagnosticExport {
        final MultiDiagnostics.Snapshot current,game;
        DiagnosticExport(MultiDiagnostics.Snapshot current,MultiDiagnostics.Snapshot game){this.current=current;this.game=game;}
        void writeTo(OutputStream output,MultiDiagnostics.FrameEncoder encoder)throws IOException{
            try(java.util.zip.ZipOutputStream zip=new java.util.zip.ZipOutputStream(new java.io.FilterOutputStream(output){public void write(byte[] bytes,int offset,int length)throws IOException{out.write(bytes,offset,length);}public void close()throws IOException{flush();}})){
                zip.putNextEntry(new java.util.zip.ZipEntry("current-record.zip"));current.writeZip(zip,encoder);zip.closeEntry();
                if(game!=null){zip.putNextEntry(new java.util.zip.ZipEntry("game-record.zip"));game.writeZip(zip,encoder);zip.closeEntry();}
            }
        }
    }
    static String diagnosticHeader(){return "CQ Multi 1.2.2 diagnostic\nBuild: "+MultiDiagnostics.BUILD_ID+"\nRecorded: "+new java.util.Date()+"\nDevice: "+Build.MANUFACTURER+" "+Build.MODEL+" SDK "+Build.VERSION.SDK_INT+"\nEach frame is the latest sampled recognition input for its slot; frame and event times are uptime milliseconds.\n";}
    private void saveDiagnostics(){
        if(exportingDiagnostics||pendingDiagnostics!=null){Toast.makeText(this,"진단 파일 저장이 진행 중입니다",Toast.LENGTH_SHORT).show();return;}
        // Use game evidence frozen before opening this Activity changed the windows.
        pendingDiagnostics=new DiagnosticExport(MultiDiagnostics.INSTANCE.snapshot(diagnosticHeader()),openedGameDiagnostics);
        Intent intent=new Intent(Intent.ACTION_CREATE_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("application/zip");
        intent.putExtra(Intent.EXTRA_TITLE,"CQ_Multi_v1.2.2_Diagnostics.zip");
        try{startActivityForResult(intent,SAVE_DIAGNOSTICS);}
        catch(RuntimeException error){pendingDiagnostics=null;Toast.makeText(this,"파일 저장 화면을 열 수 없습니다",Toast.LENGTH_LONG).show();}
    }
    protected void onActivityResult(int requestCode,int resultCode,Intent data){
        super.onActivityResult(requestCode,resultCode,data);if(requestCode!=SAVE_DIAGNOSTICS)return;
        DiagnosticExport snapshot=pendingDiagnostics;pendingDiagnostics=null;
        if(!diagnosticsStarted)releaseDiagnosticLease();
        if(resultCode!=RESULT_OK||data==null||data.getData()==null)return;
        if(snapshot==null){Toast.makeText(this,"진단 기록이 없어 다시 저장해야 합니다",Toast.LENGTH_LONG).show();return;}
        Uri destination=data.getData();exportingDiagnostics=true;
        new Thread(()->{
            boolean saved=false;
            try(OutputStream output=getContentResolver().openOutputStream(destination,"w")){
                if(output==null)throw new IOException("empty output");
                snapshot.writeTo(output,(frame,target)->{
                    Bitmap bitmap=Bitmap.createBitmap(frame.pixels(),frame.width,frame.height,Bitmap.Config.ARGB_8888);
                    try{if(!bitmap.compress(Bitmap.CompressFormat.PNG,100,target))throw new IOException("PNG encoding failed");}
                    finally{bitmap.recycle();}
                });saved=true;
            }catch(Exception failure){saved=false;MultiService.trace("export","failed "+failure);}
            finally{exportingDiagnostics=false;}
            final boolean success=saved;
            runOnUiThread(()->Toast.makeText(getApplicationContext(),success?"진단 파일을 저장했습니다":"진단 파일 저장에 실패했습니다 · 다시 저장하세요",Toast.LENGTH_LONG).show());
        },"cq-diagnostic-export").start();
    }
    private void chooseWindow(int slot){
        MultiService service=MultiService.instance;
        if(service==null){new AlertDialog.Builder(this).setMessage("먼저 접근성에서 크퀘 멀티를 켜세요.").setPositiveButton("확인",null).show();return;}
        List<GameWindowPolicy.Candidate> games=service.bindingCandidates();
        if(games.isEmpty()){new AlertDialog.Builder(this).setMessage("게임 두 개를 분할 화면으로 연 뒤 게임 위 패널의 ‘창 연결’을 사용하세요.").setPositiveButton("확인",null).show();return;}
        String[] labels=new String[games.size()];for(int i=0;i<labels.length;i++)labels[i]=GameWindowPolicy.position(games.get(i),games)+" · 창 "+games.get(i).id+" · "+games.get(i).packageName;
        new AlertDialog.Builder(this).setTitle("슬롯 "+slot+" 게임 창 확인 후 선택").setItems(labels,(dialog,index)->service.bind(slot,games.get(index).id)).setNegativeButton("닫기",null).show();
    }
}

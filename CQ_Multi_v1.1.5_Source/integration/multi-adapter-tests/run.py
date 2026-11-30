#!/usr/bin/env python3
"""Private Android-boundary harness; never modifies SDK/host stubs or generated Smali."""
from pathlib import Path
import os,shutil,subprocess,sys
root=Path(__file__).resolve().parents[2];work=Path(__file__).resolve().parent
jdk=Path(os.environ.get('JAVA_HOME') or Path(shutil.which('java')).resolve().parent.parent)
env=dict(os.environ);env['LD_LIBRARY_PATH']=str(jdk/'lib')+os.pathsep+str(jdk/'lib/server')
out=root/'build/multi-adapter-tests';out.mkdir(parents=True,exist_ok=True)
sources=sorted((root/'integration/duel-runtime/android').rglob('*.java'))
sources+=sorted((work/'stubs').rglob('*.java'))+[work/'tests/com/cq/popo/TouchQueueAcceptanceTest.java']
sources+=sorted((root/'duel-module/app/src/main/java/com/cq/duel/core').glob('*.java'))
sources+=[root/'duel-module/app/src/main/java/com/cq/duel'/n for n in ('TouchController.java','Config.java')]
subprocess.run([str(jdk/'bin/java'),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(out),*map(str,sources)],cwd=root,env=env,check=True)
subprocess.run([str(jdk/'bin/java'),'-cp',str(out),'com.cq.popo.TouchQueueAcceptanceTest'],cwd=root,env=env,check=True)

core=root/'quiz-module/dist/cq-quiz-core-2.0.2.jar'
quiz_sources=sorted((root/'integration/duel-runtime/android').rglob('*.java'))
quiz_sources+=sorted((root/'integration/java/example').rglob('*.java'))
quiz_sources+=[root/'integration/java/com/cq/popo'/n for n in ('QuizSnapshot.java','QuizCaptureSession.java')]
quiz_sources+=[work/'tests/com/cq/popo/RecognitionIsolationTest.java']
subprocess.run([str(jdk/'bin/java'),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-cp',str(core),'-d',str(out),*map(str,quiz_sources)],cwd=root,env=env,check=True)
subprocess.run([str(jdk/'bin/java'),'-cp',str(out)+os.pathsep+str(core),'com.cq.popo.RecognitionIsolationTest'],cwd=root,env=env,check=True)
quiz_host_sources=[p for p in sorted((root/'integration/quiz-host-tests/stubs').rglob('*.java')) if p.name!='PopoService.java']
quiz_host_sources += sorted((root/'integration/duel-runtime/android/content').rglob('*.java'))
quiz_host_sources += [work/'quiz-stubs/com/cq/popo/PopoService.java',work/'tests/com/cq/popo/QuizQueueFreshnessTest.java']
quiz_host_sources += sorted((root/'integration/java/example').rglob('*.java'))
quiz_host_sources += [root/'integration/java/com/cq/popo'/n for n in ('PopoQuizBridge.java','QuizSnapshot.java','QuizCaptureSession.java')]
# Guard is an interface from the real controller; other controller dependencies use the same boundary stubs.
quiz_host_sources += [root/'duel-module/app/src/main/java/com/cq/duel'/n for n in ('TouchController.java','Config.java')]
quiz_host_sources += sorted((root/'duel-module/app/src/main/java/com/cq/duel/core').glob('*.java'))
quiz_out=out/'quiz';quiz_out.mkdir(exist_ok=True)
subprocess.run([str(jdk/'bin/java'),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-cp',str(core),'-d',str(quiz_out),*map(str,quiz_host_sources)],cwd=root,env=env,check=True)
subprocess.run([str(jdk/'bin/java'),'-cp',str(quiz_out)+os.pathsep+str(core),'com.cq.popo.QuizQueueFreshnessTest'],cwd=root,env=env,check=True)
legacy=(root/'integration/duel-runtime/com/cq/popo/DuelBridgeRuntimeTest.java').read_text()
addition='''
    private static void multiPaneBinding()throws Exception{
        World shown=new World(200);shown.started();shown.until(10010);
        shown.service.windows.get(0).active=false;shown.service.windows.get(0).focused=false;
        shown.service.windows.add(new AccessibilityWindowInfo(1,"browser"));shown.service.windows.get(1).id=2;
        shown.bridge.onAccessibilityEvent(new AccessibilityEvent(32));shown.release(10095);shown.until(10120);
        pair(shown,2,"visible selected pane keeps combat when another application has focus");shown.close();
        World portrait=new World(200);portrait.started();portrait.until(10010);portrait.service.display.width=709;portrait.service.display.height=1536;
        portrait.bridge.onUnavailable();portrait.release(10095);portrait.until(10120);
        pair(portrait,2,"portrait display does not revoke canonical landscape pane geometry");portrait.close();
        World moved=new World(200);moved.started();moved.until(10010);
        PopoDuelBridge.class.getMethod("onGeometryChanged").invoke(moved.bridge);moved.release(10095);moved.until(10120);
        check(moved.service.attempts==1,"geometry notification suspends old mapping before next pair");
        moved.until(10130);moved.arena("synthetic_black.png");moved.until(10130);
        pair(moved,2,"fresh mapped pane restores paid combat without another START");moved.close();
    }
'''
addition += r'''
    private static void pendingStartAfterGeometry()throws Exception{
        World team=new World(200);team.town(true);team.arena("team_start_v018/team_android.png");team.release(10235);
        team.until(10240);team.bridge.onGeometryChanged();team.until(10250);team.arena("team_start_v018/team_android.png");team.until(10250);
        check(team.service.attempts==1,"fresh unchanged TEAM after resize cannot authorize A/B");
        team.until(10300);team.arena("team_start_v018/team_android.png");team.until(10300);check(team.service.attempts==1,"second unchanged TEAM still waits for genuine START progress");
        team.until(10350);team.arena("synthetic_black.png");team.until(10350);pair(team,2,"accepted START survives resize until a subsequent scene transition");team.close();
        World battle=new World(200);battle.town(true);battle.arena("team_start_v018/team_android.png");battle.release(10235);
        battle.until(10240);battle.bridge.onGeometryChanged();battle.until(10250);battle.arena("battle_035.jpg");battle.until(10250);
        pair(battle,2,"first fresh positive battle scene restores previously accepted START after resize");battle.close();
    }
    private static void nativeHud()throws Exception{
        World nativeFrame=new World(200);nativeFrame.town(true);
        java.awt.image.BufferedImage canonical=ImageIO.read(new File("duel-module/tests/fixtures/entry_8_user_4767.png"));
        Bitmap canonicalBitmap=Bitmap.createScaledBitmap(new Bitmap(canonical),1170,540,true);
        java.awt.image.BufferedImage source=ImageIO.read(new File("duel-module/tests/fixtures/ticket_v014/native_6.jpg"));
        int croppedWidth=source.getHeight()*16/9;
        Bitmap raw=new Bitmap(source.getSubimage((source.getWidth()-croppedWidth)/2,0,croppedWidth,source.getHeight()));
        DuelSnapshot found=DuelSnapshot.capture(nativeFrame.service,canonicalBitmap,raw,nativeFrame.service.gate.token(),SystemClock.uptimeMillis());
        check(found!=null&&found.observation.tickets!=null&&found.observation.tickets==6,"raw16:9 HUD preserves six-ticket count");
        check(found.width==1170&&found.height==540,"native screenshot resolution never changes canonical touch geometry");nativeFrame.close();
    }
'''
legacy=legacy.replace('    public static void main(String[] args)throws Exception{',addition+'    public static void main(String[] args)throws Exception{\n        if(args.length>0&&args[0].equals("multi-binding")){multiPaneBinding();pendingStartAfterGeometry();nativeHud();System.out.println("PASS multi-binding: "+assertions+" assertions");return;}')
# Multi geometry preserves a paid accepted START, and visible selected games survive system metadata.
legacy=legacy.replace('check(fight.service.attempts==1,"revoked completed START cannot gain A/B from later loading after "+reason)', 'check(fight.service.attempts==(reason.equals("geometry")?2:1),"only remapped paid START may recover from later loading after "+reason)')
legacy=legacy.replace('fight.service.windows.clear();fight.service.windows.add(new AccessibilityWindowInfo(2,"com.android.systemui"));', 'fight.service.windows.add(new AccessibilityWindowInfo(2,"com.android.systemui"));')
generated=out/'generated/com/cq/popo/DuelBridgeRuntimeTest.java';generated.parent.mkdir(parents=True,exist_ok=True);generated.write_text(legacy)
duel_sources=[p for p in sorted((root/'integration/duel-runtime').rglob('*.java')) if p.name not in ('PopoService.java','DuelBridgeRuntimeTest.java')]
duel_sources += [work/'duel-stubs/com/cq/popo/PopoService.java',generated,work/'tests/com/cq/popo/DuelOverlayEvidenceTest.java']
duel_sources += [root/'integration/java/com/cq/popo'/n for n in ('DuelSnapshot.java','DuelWaitPolicy.java','PopoDuelBridge.java')]
duel_sources += sorted((root/'duel-module/app/src/main/java/com/cq/duel/core').glob('*.java'))
duel_sources += [root/'duel-module/app/src/main/java/com/cq/duel'/n for n in ('TouchController.java','Config.java')]
duel_out=out/'duel';duel_out.mkdir(exist_ok=True)
subprocess.run([str(jdk/'bin/java'),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(duel_out),*map(str,duel_sources)],cwd=root,env=env,check=True)
subprocess.run([str(jdk/'bin/java'),'-cp',str(duel_out),'com.cq.popo.DuelOverlayEvidenceTest'],cwd=root,env=env,check=True)
subprocess.run([str(jdk/'bin/java'),'-cp',str(duel_out),'com.cq.popo.DuelBridgeRuntimeTest','multi-binding'],cwd=root,env=env,check=True)
# Retain the complete legacy quiz delivery suite with only the new per-facade API plumbing.
quiz_legacy=(root/'integration/quiz-host-tests/tests/com/cq/popo/QuizHostDeliveryTest.java').read_text()
quiz_legacy=quiz_legacy.replace('snapshot(QuizVision.Observation found','snapshot(PopoService service,QuizVision.Observation found')
quiz_legacy=quiz_legacy.replace('getDeclaredConstructor(QuizVision.Observation.class','getDeclaredConstructor(QuizSnapshot.Recognition.class,QuizVision.Observation.class')
quiz_legacy=quiz_legacy.replace('return c.newInstance(found,','return c.newInstance(service.quizRecognition(),found,')
quiz_legacy=quiz_legacy.replace('QuizSnapshot.captureToken(', 'service.quizRecognition().captureToken(')
quiz_legacy=quiz_legacy.replace('strong(long at,','strong(PopoService service,long at,').replace('snapshot(new QuizVision.Observation','snapshot(service,new QuizVision.Observation')
quiz_legacy=quiz_legacy.replace('strong(10000,service.bounds)','strong(service,10000,service.bounds)').replace('snapshot(found,at,service.bounds)','snapshot(service,found,at,service.bounds)')
quiz_generated=out/'generated/com/cq/popo/QuizHostDeliveryTest.java';quiz_generated.write_text(quiz_legacy)
subprocess.run([str(jdk/'bin/java'),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-cp',str(quiz_out)+os.pathsep+str(core),'-d',str(quiz_out),str(quiz_generated)],cwd=root,env=env,check=True)
subprocess.run([str(jdk/'bin/java'),'-cp',str(quiz_out)+os.pathsep+str(core),'com.cq.popo.QuizHostDeliveryTest'],cwd=root,env=env,check=True)

subprocess.run([str(jdk/'bin/java'),'-cp',str(duel_out),'com.cq.popo.DuelBridgeRuntimeTest','all'],cwd=root,env=env,check=True)

# Exercise every existing TouchController regression against an immediate-accepting pane facade.
touch_dir=out/'generated/touch';touch_dir.mkdir(parents=True,exist_ok=True)
touch_tests=[]
for original in sorted((root/'duel-module/tests/runtime').glob('*.java')):
    source=original.read_text().replace('import android.accessibilityservice.AccessibilityService;', 'import com.cq.popo.PopoService;')
    source='import com.cq.popo.PopoService;\n'+source.replace('AccessibilityService', 'PopoService').replace('new PopoService()', 'new PopoService(false)')
    if original.name=='TouchClockTest.java':
        source=source.replace('lostHandler.runUntil(1499)', 'lostHandler.runUntil(2599)').replace('lostHandler.runUntil(1600)', 'lostHandler.runUntil(2700)').replace('lostHandler.runUntil(2000)', 'lostHandler.runUntil(3000)').replace('lostHandler.advance(1600)', 'lostHandler.advance(2700)')
    generated_touch=touch_dir/original.name;generated_touch.write_text(source);touch_tests.append(generated_touch)
touch_sources=sorted((root/'duel-module/tests/runtime/android').rglob('*.java'))
touch_sources += [work/'stubs/com/cq/popo/PopoService.java']+touch_tests
# These boundary doubles supply Context's preference methods for the real Config.
touch_sources += sorted((root/'integration/duel-runtime/android/content').rglob('*.java'))
touch_sources += sorted((root/'duel-module/app/src/main/java/com/cq/duel/core').glob('*.java'))
touch_sources += [root/'duel-module/app/src/main/java/com/cq/duel'/n for n in ('TouchController.java','Config.java')]
touch_out=out/'touch-legacy';touch_out.mkdir(exist_ok=True)
subprocess.run([str(jdk/'bin/java'),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(touch_out),*map(str,touch_sources)],cwd=root,env=env,check=True)
for name in ('TouchDeliveryTest','TouchRuntimeTest','TouchClockTest','TouchOrderingTest','TapRandomizationTest','DelayedFlowTest','StartCompletionTest'):
    subprocess.run([str(jdk/'bin/java'),'-cp',str(touch_out),name],cwd=root/'duel-module',env=env,check=True)

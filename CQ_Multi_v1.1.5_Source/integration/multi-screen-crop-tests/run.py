#!/usr/bin/env python3
"""Compile production geometry/capture adapters against existing Android boundaries."""
from pathlib import Path
import os,shutil,subprocess,sys

root=Path(__file__).resolve().parents[2]
work=Path(__file__).resolve().parent
jdk=Path(os.environ['JAVA_HOME']) if os.environ.get('JAVA_HOME') else Path(shutil.which('java') or 'java').resolve().parent.parent
env=dict(os.environ)
env['LD_LIBRARY_PATH']=os.pathsep.join((str(jdk/'lib'),str(jdk/'lib/server'),env.get('LD_LIBRARY_PATH','')))
out=root/'build/multi-screen-crop-tests'
out.mkdir(parents=True,exist_ok=True)
core=root/'quiz-module/dist/cq-quiz-core-2.0.2.jar'
sources=[p for p in sorted((root/'integration/duel-runtime').rglob('*.java'))
         if p.name not in ('PopoService.java','DuelBridgeRuntimeTest.java','Path.java','Rect.java')]
sources += [root/'integration/multi-adapter-tests/duel-stubs/com/cq/popo/PopoService.java']
sources += [root/'integration/multi-runtime/stubs/android/graphics'/name for name in ('Matrix.java','Path.java','RectF.java')]
sources += sorted((work/'stubs').rglob('*.java'))+sorted((work/'tests').rglob('*.java'))
sources += [root/'integration/java/com/cq/popo'/name for name in
            ('PaneGeometry.java','DisplayClientBounds.java','DuelSnapshot.java','DuelWaitPolicy.java','PopoDuelBridge.java','QuizSnapshot.java','QuizCaptureSession.java')]
sources += sorted((root/'integration/java/example').rglob('*.java'))
sources += sorted((root/'duel-module/app/src/main/java/com/cq/duel/core').glob('*.java'))
sources += [root/'duel-module/app/src/main/java/com/cq/duel'/name for name in ('TouchController.java','Config.java')]
subprocess.run([str(jdk/'bin/java'),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8',
                '-cp',str(core),'-d',str(out),*map(str,sources)],cwd=root,env=env,check=True)
subprocess.run([str(jdk/'bin/java'),'-Djava.awt.headless=true','-cp',str(out)+os.pathsep+str(core),
                'com.cq.popo.ScreenCropRegression',*sys.argv[1:]],cwd=root,env=env,check=True)

subprocess.run([str(jdk/'bin/java'),'-Djava.awt.headless=true','-cp',str(out)+os.pathsep+str(core),
                'com.cq.popo.DisplayViewportRegression'],cwd=root,env=env,check=True)

subprocess.run([str(jdk/'bin/java'),'-Djava.awt.headless=true','-cp',str(out)+os.pathsep+str(core),
                'com.cq.popo.LandscapeSystemBarsRegression',*sys.argv[1:]],cwd=root,env=env,check=True)

#!/usr/bin/env python3
"""Compile the real Popo quiz bridge with a timed Android boundary model."""
from pathlib import Path
import os, subprocess

root=Path(__file__).resolve().parents[2]
work=Path(__file__).resolve().parent
jdk=Path(os.environ.get('JAVA_HOME') or root.parent/'toolchain/jdk/jdk-17')
env=os.environ.copy()
env['LD_LIBRARY_PATH']=str(jdk/'lib')+':'+str(jdk/'lib/server')+(':'+env['LD_LIBRARY_PATH'] if env.get('LD_LIBRARY_PATH') else '')
classes=root/'build/quiz-host-tests';classes.mkdir(parents=True,exist_ok=True)
core=root/'quiz-module/dist/cq-quiz-core-2.0.2.jar'
sources=sorted((work/'stubs').rglob('*.java'))+sorted((work/'tests').rglob('*.java'))
sources+=sorted((root/'integration/java/example').rglob('*.java'))
sources+=[root/'integration/java/com/cq/popo'/name for name in ('PopoQuizBridge.java','QuizSnapshot.java','QuizCaptureSession.java')]
subprocess.run([str(jdk/'bin/javac'),'--release','8','-encoding','UTF-8','-cp',str(core),'-d',str(classes),*map(str,sources)],check=True,env=env,cwd=root)
subprocess.run([str(jdk/'bin/java'),'-cp',str(classes)+os.pathsep+str(core),'com.cq.popo.QuizHostDeliveryTest'],check=True,env=env,cwd=root)

#!/usr/bin/env python3
"""Bounded matcher, moving-question and real-video regressions (JDK17+, offline)."""
from pathlib import Path
import argparse,os,shutil,subprocess
root=Path(__file__).resolve().parent; module=root.parent
p=argparse.ArgumentParser();p.add_argument('--interpreted',action='store_true');p.add_argument('--video',type=Path);p.add_argument('--video-csv',type=Path);a=p.parse_args()
java=Path(shutil.which('java')).resolve();env=dict(os.environ);env['LD_LIBRARY_PATH']=str(java.parent.parent/'lib')+os.pathsep+str(java.parent.parent/'lib/server')
classes=root/('build/classes-xint' if a.interpreted else 'build/classes');classes.mkdir(parents=True,exist_ok=True)
sources=[]
for d in [module/'quiz-core/src/main/java',module/'integration-example/src/main/java',module/'compatibility/src/main/java',root/'tests']:sources+=list(d.rglob('*.java'))
subprocess.run([str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(classes),*map(str,sources)],env=env,check=True)
flags=['-Xint'] if a.interpreted else []
def run(name,*args):subprocess.run([str(java),*flags,'-cp',str(classes),name,*map(str,args)],env=env,check=True)
run('kr.cq.common.quiz.ResumableMatcherRegression',module/'lighting-regression/fixtures/4601.jpg',module/'lighting-regression/fixtures/aura-2.jpeg',module/'lighting-regression/fixtures/4588.jpg')
run('example.quiz.QuizQueuedIdentityTest')
run('example.quiz.QuizElapsedHostTest',module/'lighting-regression/fixtures/4601.jpg')
run('example.quiz.QuizWorkerSessionTest',module/'lighting-regression/fixtures/4601.jpg')
run('kr.cq.common.quiz.QuizResumableVisionTest',module/'lighting-regression/fixtures/4601.jpg',250_000_000 if a.interpreted else 80_000_000)
if not a.interpreted:
    run('kr.cq.common.quiz.QuizVideoRuntimeTest',a.video or root/'fixtures/video',*([a.video_csv] if a.video_csv else []))
    if not a.video:run('kr.cq.common.quiz.QuizVideoRuntimeTest',root/'fixtures/capture1280')

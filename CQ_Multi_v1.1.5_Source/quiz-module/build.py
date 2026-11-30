#!/usr/bin/env python3
"""Offline Java 8 build/tests for the quiz module2.0.2 with bounded moving-question comparisons (JDK17+)."""
import os
from pathlib import Path
import shutil
import subprocess
import zipfile

root=Path(__file__).resolve().parent
java=Path(shutil.which('java') or 'java').resolve(strict=True)
env=dict(os.environ)
libs=[str(p) for p in (java.parent.parent/'lib',java.parent.parent/'lib/server') if p.is_dir()]
if env.get('LD_LIBRARY_PATH'):libs.append(env['LD_LIBRARY_PATH'])
if libs:env['LD_LIBRARY_PATH']=os.pathsep.join(libs)
build=root/'build'
core=build/'core';adapter=build/'integration';tests=build/'tests'
for directory in (core,adapter,tests):
    if directory.exists():shutil.rmtree(directory)
    directory.mkdir(parents=True)
compiler=[str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8']
def compile_dir(source,destination,cp=None):
    sources=sorted(source.rglob('*.java'))
    if not sources:raise RuntimeError('No Java sources: '+str(source))
    cmd=compiler+['-d',str(destination)]
    if cp:cmd+=['-cp',cp]
    subprocess.run(cmd+list(map(str,sources)),cwd=root,env=env,check=True)
compile_dir(root/'quiz-core/src/main/java',core)
compile_dir(root/'integration-example/src/main/java',adapter,str(core))
compile_dir(root/'compatibility/src/main/java',adapter,os.pathsep.join(map(str,(core,adapter))))
cp=os.pathsep.join(map(str,(core,adapter)))
compile_dir(root/'tests',tests,cp)
compile_dir(root/'integration-example/src/test/java',tests,cp)
cp=os.pathsep.join(map(str,(core,adapter,tests)))
for name in ('kr.cq.common.quiz.QuizModuleTest','kr.cq.common.quiz.QuizImprovementTest',
             'kr.cq.common.quiz.QuizDeadlineTest','kr.cq.common.quiz.QuizFrameCacheTest',
             'kr.cq.common.quiz.QuizBudgetTest','kr.cq.common.quiz.QuizRealScreenTest',
             'kr.cq.common.quiz.IntegrationTest','example.quiz.PopoQuizIntegrationTest',
             'example.quiz.QuizConfidenceTest','example.quiz.QuizFreshnessDeadlineTest',
             'example.quiz.QuizRealScreenIntegrationTest'):
    subprocess.run([str(java),'-cp',cp,name],cwd=root,env=env,check=True)
subprocess.run([shutil.which('python3') or 'python3',str(root/'lighting-regression/run.py')],cwd=root,env=env,check=True)
subprocess.run([shutil.which('python3') or 'python3',str(root/'temporal-regression/run.py')],cwd=root,env=env,check=True)
subprocess.run([shutil.which('python3') or 'python3',str(root/'runtime-regression/run.py')],cwd=root,env=env,check=True)
dist=root/'dist';dist.mkdir(exist_ok=True)
for classes,name in [(core,'cq-quiz-core-2.0.2.jar'),(adapter,'cq-quiz-integration-2.0.2.jar')]:
    with zipfile.ZipFile(dist/name,'w',zipfile.ZIP_DEFLATED) as z:
        z.writestr('META-INF/MANIFEST.MF','Manifest-Version: 1.0\r\n\r\n')
        for p in sorted(classes.rglob('*.class')):z.write(p,p.relative_to(classes).as_posix())
    print('Built and tested: '+str(dist/name),flush=True)

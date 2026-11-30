#!/usr/bin/env python3
"""Regenerate quiz/duel adapters and imported duel Smali. Requires Android API 34+ android.jar.

Ordinary APK rebuilds use build.py and do not need this step.
"""
from pathlib import Path
import argparse
import os
import shutil
import sys
import zipfile
from build import ROOT,runtime,run

parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--android-jar',required=True,type=Path)
parser.add_argument('--reuse-quiz-core',action='store_true',help='Reuse the unchanged core JAR after running build.py --tests-only.')
args=parser.parse_args()
java,env=runtime()
android=args.android_jar.resolve(strict=True)
build=ROOT/'build/bridge'
if build.exists():shutil.rmtree(build)
build.mkdir(parents=True)
classes=build/'classes';classes.mkdir()
core=ROOT/'quiz-module/dist/cq-quiz-core-2.0.2.jar'
if not args.reuse_quiz_core:run([sys.executable,ROOT/'quiz-module/build.py'],env)
if not core.is_file():raise SystemExit('Missing verified quiz core JAR; run build.py --tests-only first.')
sources=sorted((ROOT/'integration/java').rglob('*.java'))
sources+=sorted((ROOT/'integration/stubs').rglob('*.java'))
duel=ROOT/'duel-module/app/src/main/java/com/cq/duel'
sources+=sorted((duel/'core').glob('*.java'))
sources+=[duel/'Config.java',duel/'TouchController.java']
run([java,'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8',
     '-cp',os.pathsep.join(map(str,(core,android))),'-d',classes]+sources,env)
stub_names={p.relative_to(ROOT/'integration/stubs').with_suffix('.class').as_posix()
            for p in (ROOT/'integration/stubs').rglob('*.java')}
jar=build/'bridge.jar'
with zipfile.ZipFile(jar,'w',zipfile.ZIP_DEFLATED) as z:
    for p in sorted(classes.rglob('*.class')):
        name=p.relative_to(classes).as_posix()
        if not any(name==stub or name.startswith(stub[:-6]+'$') for stub in stub_names):z.write(p,name)
dexdir=build/'dex';dexdir.mkdir()
run([java,'-cp',ROOT/'tools/d8.jar','com.android.tools.r8.D8','--lib',android,
     '--min-api','30','--output',dexdir,jar,core],env)
dex=dexdir/'classes.dex'
apk=build/'bridge.apk'
with zipfile.ZipFile(ROOT/'inputs/CQ_Popo_v0.1.9.apk') as original,zipfile.ZipFile(apk,'w') as z:
    z.writestr('AndroidManifest.xml',original.read('AndroidManifest.xml'))
    z.write(dex,'classes.dex')
decoded=build/'decoded'
run([java,'-Djava.io.tmpdir='+str(build),'-jar',ROOT/'tools/apktool.jar','d','-r','-f',
     '-p',build/'framework','-o',decoded,apk],env)
# The updated Java core is authoritative; remove obsolete original synthetic classes.
core_smali=ROOT/'app/smali/kr/cq/common/quiz'
if core_smali.exists():shutil.rmtree(core_smali)
# Remove obsolete generated bridge/adapter inner classes before copying current output.
example_smali=ROOT/'app/smali/example/quiz'
if example_smali.exists():shutil.rmtree(example_smali)
for prefix in ('PopoQuizBridge','QuizSnapshot','QuizCaptureSession','PopoDuelBridge','DuelSnapshot','DuelSettings','DuelWaitPolicy','DuelControlBindings','PopoTownGesture','PopoCaptureWatchdog'):
    for old in (ROOT/'app/smali/com/cq/popo').glob(prefix+'*.smali'):old.unlink()
duel_smali=ROOT/'app/smali/com/cq/duel'
if duel_smali.exists():shutil.rmtree(duel_smali)
for p in (decoded/'smali').rglob('*.smali'):
    target=ROOT/'app/smali'/p.relative_to(decoded/'smali')
    target.parent.mkdir(parents=True,exist_ok=True)
    shutil.copy2(p,target)
print('Quiz and duel adapter Smali regenerated; original Popo controller and resources preserved.')

#!/usr/bin/env python3
"""Rebuild the recovered Smali project and sign it with the included new key.

Python 3 + JDK 17 required. No Android SDK or Gradle download is needed.
"""
from pathlib import Path
import argparse
import hashlib
import os
import secrets
import shutil
import subprocess
import sys

ROOT=Path(__file__).resolve().parent


def runtime():
    found=shutil.which('java')
    if not found:raise SystemExit('Install JDK 17+ and put java on PATH.')
    java=Path(found).resolve()
    env=dict(os.environ)
    env['JAVA_HOME']=str(java.parent.parent)
    lib=java.parent.parent/'lib'
    if lib.is_dir():env['LD_LIBRARY_PATH']=str(lib)+os.pathsep+str(lib/'server')+os.pathsep+env.get('LD_LIBRARY_PATH','')
    return str(java),env


def run(command,env):
    subprocess.run(list(map(str,command)),env=env,cwd=ROOT,check=True)


def tests(java,env,build,skip_quiz_module=False):
    if not skip_quiz_module:run([sys.executable,ROOT/'quiz-module/build.py'],env)
    classes=build/'test-classes';classes.mkdir(parents=True,exist_ok=True)
    core=ROOT/'quiz-module/dist/cq-quiz-core-2.0.2.jar'
    sources=sorted((ROOT/'integration/java/example').rglob('*.java'))
    sources+=[ROOT/'integration/java/com/cq/popo/QuizCaptureSession.java']
    sources+=[ROOT/'integration/java/com/cq/popo/DuelWaitPolicy.java']
    sources+=sorted((ROOT/'integration/tests').glob('*.java'))
    sources+=sorted((ROOT/'quiz-module/compatibility/src/main/java').rglob('*.java'))
    sources+=sorted((ROOT/'quiz-module/runtime-regression/tests/example/quiz').glob('*.java'))
    sources+=sorted((ROOT/'quiz-module/integration-example/src/test/java/kr').rglob('*.java'))
    run([java,'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8',
         '-cp',core,'-d',classes]+sources,env)
    cp=os.pathsep.join(map(str,(classes,core)))
    for name in ('example.quiz.PopoQuizIntegrationTest','example.quiz.QuizConfidenceTest','example.quiz.QuizFreshnessDeadlineTest','example.quiz.QuizRealScreenIntegrationTest','kr.cq.common.quiz.IntegrationTest','com.cq.popo.QuizCaptureSessionTest','com.cq.popo.QuizCaptureConcurrencyTest','example.quiz.QuizRecognitionResetTest','example.quiz.QuizQueuedIdentityTest','com.cq.popo.DuelWaitPolicyTest'):
        run([java,'-cp',cp,name],env)
    run([sys.executable,ROOT/'integration/quiz-host-tests/run.py'],env)
    run([sys.executable,ROOT/'tools/test_duel_bridge.py'],env)
    run([sys.executable,ROOT/'tools/test_controls.py'],env)
    run([sys.executable,ROOT/'tools/test_town_gesture.py'],env)
    run([sys.executable,ROOT/'tools/reproduce_town_stall.py','--expect-stall'],env)
    run([sys.executable,ROOT/'tools/test_capture_watchdog.py'],env)
    run([sys.executable,ROOT/'tools/test_capture_smali.py'],env)
    run([sys.executable,ROOT/'tools/test_actualfarm_handoff.py'],env)
    run([sys.executable,ROOT/'tools/reproduce_capture_stall.py','--expect-stall'],env)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path)
    parser.add_argument('--tests-only',action='store_true')
    parser.add_argument('--skip-tests',action='store_true',help='Package after a successful test run of these exact sources.')
    parser.add_argument('--skip-quiz-module-tests',action='store_true',help='Only when these unchanged quiz module sources have already passed their full suite.')
    args=parser.parse_args()
    java,env=runtime()
    build=ROOT/'build';build.mkdir(exist_ok=True)
    tmp=build/'tmp';tmp.mkdir(exist_ok=True)
    if not args.skip_tests:tests(java,env,build,args.skip_quiz_module_tests)
    if args.tests_only:return
    tools=ROOT/'tools'
    for name in ('apktool.jar','apksig.jar'):
        if not (tools/name).is_file():raise SystemExit('Missing bundled build tool: '+name)
    unsigned=build/'CQ_Popo_v2.1.7-unsigned.apk'
    run([java,'-Djava.io.tmpdir='+str(tmp),'-jar',tools/'apktool.jar','b','-f',
         '-p',build/'framework','-o',unsigned,ROOT/'app'],env)
    signing=ROOT/'signing';signing.mkdir(exist_ok=True)
    key=signing/'cq-popo-v2.p12';password=signing/'password.txt'
    if not key.exists():
        password.write_text(secrets.token_urlsafe(24)+'\n')
        password.chmod(0o600)
        run([java,'-m','java.base/sun.security.tools.keytool.Main','-genkeypair',
             '-alias','cq-popo-v2','-keyalg','RSA','-keysize','3072','-validity','36500',
             '-dname','CN=CQ Popo 2.0, OU=Personal App, O=CQ, C=KR',
             '-storetype','PKCS12','-keystore',key,'-storepass:file',password],env)
        key.chmod(0o600)
    if not password.exists():raise SystemExit('Missing signing/password.txt for existing key.')
    signer=build/'signer';signer.mkdir(exist_ok=True)
    run([java,'-m','jdk.compiler/com.sun.tools.javac.Main','-encoding','UTF-8',
         '-cp',tools/'apksig.jar','-d',signer,ROOT/'SignApk.java'],env)
    output=(args.output or ROOT/'dist/CQ_Popo_v2.1.7.apk').resolve()
    output.parent.mkdir(parents=True,exist_ok=True)
    run([java,'-cp',os.pathsep.join(map(str,(signer,tools/'apksig.jar'))),
         'SignApk','sign',key,password,unsigned,output],env)
    digest=hashlib.sha256(output.read_bytes()).hexdigest()
    output.with_suffix('.apk.sha256').write_text(digest+'  '+output.name+'\n')
    print('Built: '+str(output))
    print('SHA-256: '+digest)


if __name__=='__main__':main()

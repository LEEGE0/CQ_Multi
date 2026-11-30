#!/usr/bin/env python3
"""Build the dependency-free Java app with Android SDK build-tools 35 and JDK17.
Usage: python3 tools/build.py --sdk /path/to/sdk --java-home /path/to/jdk17
The Gradle/Android Studio project is also provided as an alternative.
"""
from pathlib import Path
import argparse, os, subprocess, shutil, zipfile

ROOT=Path(__file__).resolve().parents[1]
ap=argparse.ArgumentParser()
ap.add_argument('--sdk',default=os.environ.get('ANDROID_SDK_ROOT') or os.environ.get('ANDROID_HOME') or str(ROOT.parent/'toolchain/sdk'))
ap.add_argument('--output-dir',default=str(ROOT/'build'))
ap.add_argument('--java-home',default=os.environ.get('JAVA_HOME') or str(ROOT.parent/'toolchain/jdk/jdk-17'))
args=ap.parse_args()
sdk=Path(args.sdk).resolve();jdk=Path(args.java_home).resolve()
bt=sdk/'build-tools/35.0.0';android=sdk/'platforms/android-35/android.jar'
for p in [bt/'aapt2',android,jdk/'bin/javac']:
    if not p.exists():raise SystemExit('Missing build prerequisite: '+str(p))
env=os.environ.copy();env['JAVA_HOME']=str(jdk)
env['LD_LIBRARY_PATH']=str(jdk/'lib')+':'+str(jdk/'lib/server')+':'+str(bt/'lib64')+(':'+env['LD_LIBRARY_PATH'] if env.get('LD_LIBRARY_PATH') else '')
b=Path(args.output_dir).resolve();b.mkdir(exist_ok=True,parents=True)
for p in [b/'generated',b/'classes',b/'dex']:
    if p.exists():shutil.rmtree(p)
    p.mkdir()
def run(*cmd):
    cmd=[str(x) for x in cmd];print('+',cmd[0],*cmd[1:4],flush=True)
    subprocess.run(cmd,cwd=ROOT,env=env,check=True)
run(bt/'aapt2','compile','--dir',ROOT/'app/src/main/res','-o',b/'compiled-res.zip')
run(bt/'aapt2','link','-I',android,'--manifest',ROOT/'app/src/main/AndroidManifest.xml','--java',b/'generated','--auto-add-overlay','-A',ROOT/'app/src/main/assets','-o',b/'base.apk',b/'compiled-res.zip')
sources=sorted((ROOT/'app/src/main/java').rglob('*.java'))+sorted((b/'generated').rglob('*.java'))
run(jdk/'bin/javac','--release','8','-encoding','UTF-8','-classpath',android,'-d',b/'classes',*sources)
classes=sorted((b/'classes').rglob('*.class'))
run(jdk/'bin/java','-cp',bt/'lib/d8.jar','com.android.tools.r8.D8','--lib',android,'--min-api','30','--output',b/'dex',*classes)
shutil.copyfile(b/'base.apk',b/'unsigned.apk')
with zipfile.ZipFile(b/'unsigned.apk','a',zipfile.ZIP_DEFLATED) as z:
    for dex in sorted((b/'dex').glob('*.dex')):z.write(dex,dex.name)
run(bt/'zipalign','-f','-p','4',b/'unsigned.apk',b/'aligned.apk')
key=ROOT/'keys/debug.keystore';key.parent.mkdir(exist_ok=True)
if not key.exists():
    run(jdk/'bin/keytool','-genkeypair','-keystore',key,'-storepass','android','-keypass','android','-alias','androiddebugkey','-dname','CN=CQ Duel Debug,O=Personal,C=KR','-keyalg','RSA','-keysize','2048','-validity','10000','-storetype','JKS')
apk=b/'CQ_Duel_v0.1.9.apk'
run(jdk/'bin/java','-jar',bt/'lib/apksigner.jar','sign','--ks',key,'--ks-pass','pass:android','--key-pass','pass:android','--ks-key-alias','androiddebugkey','--out',apk,b/'aligned.apk')
run(jdk/'bin/java','-jar',bt/'lib/apksigner.jar','verify','--verbose','--print-certs',apk)
run(bt/'zipalign','-c','-p','4',apk)
run(bt/'aapt2','dump','badging',apk)
print('BUILT',apk,apk.stat().st_size,'bytes')

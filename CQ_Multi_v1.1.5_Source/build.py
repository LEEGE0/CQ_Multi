#!/usr/bin/env python3
"""Build CQ Multi1.2.1 using Python3/JDK17 and bundled generated Smali.
Use --compile --android-jar PATH after editing Java. No Gradle download.
"""
from pathlib import Path
import argparse,hashlib,json,os,shutil,subprocess,sys
ROOT=Path(__file__).resolve().parent

def runtime():
    found=shutil.which('java')
    if not found:raise SystemExit('JDK17+ required on PATH.')
    java=Path(found).resolve();env=dict(os.environ);env['JAVA_HOME']=str(java.parent.parent);lib=java.parent.parent/'lib'
    env['LD_LIBRARY_PATH']=os.pathsep.join((str(lib),str(lib/'server'),env.get('LD_LIBRARY_PATH','')))
    return str(java),env

def run(command,env):subprocess.run(list(map(str,command)),env=env,cwd=ROOT,check=True)

def tests(java,env):
    scripts=sorted((ROOT/'tools').glob('test_multi*.py'))
    if not scripts:raise SystemExit('Missing multi-window behavioral tests.')
    for script in scripts:
        print('RUN '+script.name,flush=True)
        run([sys.executable,script],env)
        print('PASS '+script.name,flush=True)
    print('Completed '+str(len(scripts))+' multi regression launchers.',flush=True)

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--compile',action='store_true');p.add_argument('--android-jar',type=Path)
    p.add_argument('--aapt',type=Path,help='Explicit aapt2 executable if temporary extraction cannot run.')
    p.add_argument('--tests-only',action='store_true');p.add_argument('--skip-tests',action='store_true');p.add_argument('--output',type=Path);a=p.parse_args()
    java,env=runtime();build=ROOT/'build';build.mkdir(exist_ok=True)
    if a.compile:
        if not a.android_jar:raise SystemExit('--compile requires --android-jar PATH.')
        run([sys.executable,ROOT/'compile_multi.py','--android-jar',a.android_jar],env)
    if not a.skip_tests:tests(java,env)
    if a.tests_only:return
    from compile_multi import fingerprint
    record=ROOT/'docs/multi/generated-sources.json'
    if not record.exists() or json.loads(record.read_text())!=fingerprint():raise SystemExit('Java changed: regenerate with --compile --android-jar PATH before packaging.')
    temp=build/'tmp';temp.mkdir(exist_ok=True);unsigned=build/'CQ_Multi_v1.2.1-unsigned.apk'
    aapt=['--aapt',a.aapt.resolve(strict=True)] if a.aapt else []
    run([java,'-Djava.io.tmpdir='+str(temp),'-jar',ROOT/'tools/apktool.jar','b','-f','-p',build/'framework','-o',unsigned]+aapt+[ROOT/'app'],env)
    signer=build/'signer';signer.mkdir(exist_ok=True)
    run([java,'-m','jdk.compiler/com.sun.tools.javac.Main','-encoding','UTF-8','-cp',ROOT/'tools/apksig.jar','-d',signer,ROOT/'SignApk.java'],env)
    output=(a.output or ROOT/'dist/CQ_Multi_v1.2.1.apk').resolve();output.parent.mkdir(parents=True,exist_ok=True)
    run([java,'-cp',os.pathsep.join(map(str,(signer,ROOT/'tools/apksig.jar'))),'SignApk','sign',ROOT/'signing/cq-popo-v2.p12',ROOT/'signing/password.txt',unsigned,output],env)
    digest=hashlib.sha256(output.read_bytes()).hexdigest();output.with_suffix('.apk.sha256').write_text(digest+'  '+output.name+'\n')
    print('Built: '+str(output));print('SHA-256: '+digest)

if __name__=='__main__':main()

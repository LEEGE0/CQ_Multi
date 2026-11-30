#!/usr/bin/env python3
"""Regenerate the multi-window host/adapters using an Android API30+ SDK."""
from pathlib import Path
import argparse, hashlib, json, os, shutil, tempfile, zipfile
from build import ROOT, runtime, run

def source_files():
    sources = sorted((ROOT/'integration/java').rglob('*.java'))
    sources += [p for p in sorted((ROOT/'integration/stubs').rglob('*.java')) if p.name!='PopoService.java']
    duel=ROOT/'duel-module/app/src/main/java/com/cq/duel'
    return sources+sorted((duel/'core').glob('*.java'))+[duel/'Config.java',duel/'TouchController.java']

def fingerprint():
    return {str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest()
            for p in source_files()+[ROOT/'quiz-module/dist/cq-quiz-core-2.0.2.jar']}

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--android-jar',required=True,type=Path);a=p.parse_args()
    android=a.android_jar.resolve(strict=True);java,env=runtime()
    build=ROOT/'build';build.mkdir(exist_ok=True)
    # Each regeneration owns fresh bytecode outputs; stale or concurrent output
    # directories cannot introduce old classes or collide with D8's destination.
    work=Path(tempfile.mkdtemp(prefix='multi-compile-',dir=build))
    classes=work/'classes';classes.mkdir(parents=True);core=ROOT/'quiz-module/dist/cq-quiz-core-2.0.2.jar'
    run([java,'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8',
         '-cp',os.pathsep.join(map(str,(android,core))),'-d',classes]+source_files(),env)
    stubs={p.relative_to(ROOT/'integration/stubs').with_suffix('.class').as_posix()
           for p in (ROOT/'integration/stubs').rglob('*.java') if p.name!='PopoService.java'}
    jar=work/'multi.jar'
    with zipfile.ZipFile(jar,'w',zipfile.ZIP_DEFLATED) as z:
        for f in sorted(classes.rglob('*.class')):
            name=f.relative_to(classes).as_posix()
            if not any(name==s or name.startswith(s[:-6]+'$') for s in stubs):z.write(f,name)
    dex=work/'dex';dex.mkdir()
    run([java,'-cp',ROOT/'tools/d8.jar','com.android.tools.r8.D8','--lib',android,'--min-api','30','--output',dex,jar,core],env)
    temp=work/'multi.apk'
    with zipfile.ZipFile(ROOT/'inputs/CQ_Popo_v0.1.9.apk') as old,zipfile.ZipFile(temp,'w') as z:
        z.writestr('AndroidManifest.xml',old.read('AndroidManifest.xml'));z.write(dex/'classes.dex','classes.dex')
    decoded=work/'decoded'
    run([java,'-Djava.io.tmpdir='+str(work),'-jar',ROOT/'tools/apktool.jar','d','-r','-f','-p',work/'framework','-o',decoded,temp],env)
    # Retain only the original proven farm core; replace all host/adapter code.
    for f in (ROOT/'app/smali/com/cq/popo').iterdir():
        if f.name!='core':shutil.rmtree(f) if f.is_dir() else f.unlink()
    for folder in ('com/cq/duel','kr/cq/common/quiz','example/quiz'):
        target=ROOT/'app/smali'/folder
        if target.exists():shutil.rmtree(target)
    for f in (decoded/'smali').rglob('*.smali'):
        target=ROOT/'app/smali'/f.relative_to(decoded/'smali');target.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(f,target)
    record=ROOT/'docs/multi/generated-sources.json';record.parent.mkdir(parents=True,exist_ok=True)
    record.write_text(json.dumps(fingerprint(),indent=2)+'\n')
    print('Generated multi-window production Smali; farm core retained.')

if __name__=='__main__':main()

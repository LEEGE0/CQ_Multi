#!/usr/bin/env python3
"""Exercise production per-pane town delivery against a delayed shared-input boundary."""
from pathlib import Path
import argparse,os,shutil,subprocess,tempfile
r=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('--scenario',default='all');p.add_argument('--unguarded-mutation',action='store_true');a=p.parse_args()
java=Path(shutil.which('java') or 'java').resolve();env=dict(os.environ)
lib=java.parent.parent/'lib';env['LD_LIBRARY_PATH']=os.pathsep.join((str(lib),str(lib/'server'),env.get('LD_LIBRARY_PATH','')))
out=r/'build/multi-town-tests';out.mkdir(parents=True,exist_ok=True)
source=r/'integration/java/com/cq/popo/PopoTownGesture.java'
with tempfile.TemporaryDirectory(prefix='town-mutation-',dir=str(out)) as temp:
    if a.unguarded_mutation:
        original=source.read_text();mutated=original.replace('()->current()&&service.physicalAllowed()','()->true')
        if mutated==original:raise SystemExit('Mutation marker not found')
        source=Path(temp)/'PopoTownGesture.java';source.write_text(mutated)
    sources=sorted((r/'integration/multi-town-tests').rglob('*.java'))+[source]
    subprocess.run([str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(out),*map(str,sources)],cwd=r,env=env,check=True)
    subprocess.run([str(java),'-cp',str(out),'com.cq.popo.MultiTownGestureTest',a.scenario],cwd=r,env=env,check=True)

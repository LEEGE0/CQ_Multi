#!/usr/bin/env python3
"""Run real Popo duel bridge/core logic against a deterministic Android boundary model."""
from pathlib import Path
import argparse,hashlib,os,shutil,subprocess
r=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('--bridge-source',type=Path);p.add_argument('--scenario',default='all');a=p.parse_args()
if os.environ.get('JAVA_HOME'):
 jdk=Path(os.environ['JAVA_HOME']).resolve()
else:
 found=shutil.which('java')
 if not found:raise SystemExit('Install JDK17+ or set JAVA_HOME.')
 jdk=Path(found).resolve().parent.parent
java=jdk/'bin/java'
if not java.exists():raise SystemExit('JAVA_HOME must point to an installed JDK.')
env=dict(os.environ);env['LD_LIBRARY_PATH']=str(jdk/'lib')+os.pathsep+str(jdk/'lib/server')+os.pathsep+env.get('LD_LIBRARY_PATH','')
tag='duel-runtime'
if a.bridge_source:tag+='-mutation-'+hashlib.sha256(str(a.bridge_source.resolve()).encode()).hexdigest()[:12]
out=r/'build'/tag;out.mkdir(parents=True,exist_ok=True)
sources=sorted((r/'integration/duel-runtime').rglob('*.java'))
sources += [r/'integration/java/com/cq/popo'/n for n in ('DuelSnapshot.java','DuelWaitPolicy.java')]
sources += [a.bridge_source.resolve() if a.bridge_source else r/'integration/java/com/cq/popo/PopoDuelBridge.java']
sources += sorted((r/'duel-module/app/src/main/java/com/cq/duel/core').glob('*.java'))
sources += [r/'duel-module/app/src/main/java/com/cq/duel'/n for n in ('Config.java','TouchController.java')]
subprocess.run([str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(out),*map(str,sources)],cwd=r,env=env,check=True)
subprocess.run([str(java),'-cp',str(out),'com.cq.popo.DuelBridgeRuntimeTest',a.scenario],cwd=r,env=env,check=True)

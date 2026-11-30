#!/usr/bin/env python3
"""Compile production live-window identity state and delayed-job regressions."""
from pathlib import Path
import os,shutil,subprocess
r=Path(__file__).resolve().parents[1]
production=r/'integration/java/com/cq/popo/WindowIdentityCache.java'
assert production.exists(), 'WindowIdentityCache production contract is missing'
out=r/'build/multi-identity-tests';out.mkdir(parents=True,exist_ok=True)
java=Path(shutil.which('java') or 'java').resolve();lib=java.parent.parent/'lib';env=dict(os.environ)
env['LD_LIBRARY_PATH']=os.pathsep.join((str(lib),str(lib/'server'),env.get('LD_LIBRARY_PATH','')))
sources=[production,*sorted((r/'integration/multi-identity-tests').glob('*.java'))]
subprocess.run([str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(out),*map(str,sources)],env=env,check=True)
subprocess.run([str(java),'-cp',str(out),'com.cq.popo.WindowIdentityCacheTest'],env=env,check=True)

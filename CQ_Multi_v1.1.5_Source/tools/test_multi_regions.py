#!/usr/bin/env python3
"""Portable exact-window-region regression; Python standard library + JDK only."""
from pathlib import Path
import os
import shutil
import subprocess
import sys

ROOT=Path(__file__).resolve().parents[1]
WORK=ROOT/'integration/multi-region-tests'
java=Path(shutil.which('java') or ROOT.parents[1]/'toolchain/jdk/bin/java').resolve()
env=dict(os.environ)
lib=java.parent.parent/'lib'
env['LD_LIBRARY_PATH']=os.pathsep.join((str(lib),str(lib/'server'),env.get('LD_LIBRARY_PATH','')))
out=ROOT/'build/multi-region-tests'
out.mkdir(parents=True,exist_ok=True)
sources=sorted((WORK/'stubs').rglob('*.java'))+sorted((WORK/'tests').rglob('*.java'))
sources += [ROOT/'integration/java/com/cq/popo'/name for name in ('WindowRegionPolicy.java','GameWindowPolicy.java')]
subprocess.run([str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(out),*map(str,sources)],cwd=ROOT,env=env,check=True)
subprocess.run([str(java),'-Djava.awt.headless=true','-cp',str(out),'com.cq.popo.WindowRegionPolicyTest',*sys.argv[1:]],cwd=ROOT,env=env,check=True)

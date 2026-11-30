#!/usr/bin/env python3
"""Exact partial-cover analysis and conservative gesture-path regression."""
from pathlib import Path
import os, shutil, subprocess
ROOT=Path(__file__).resolve().parents[1]
WORK=ROOT/'integration/multi-occlusion-tests'
java=Path(shutil.which('java') or ROOT.parents[1]/'toolchain/jdk/bin/java').resolve()
env=dict(os.environ);lib=java.parent.parent/'lib'
env['LD_LIBRARY_PATH']=os.pathsep.join((str(lib),str(lib/'server'),env.get('LD_LIBRARY_PATH','')))
out=ROOT/'build/multi-occlusion-tests';out.mkdir(parents=True,exist_ok=True)
production=ROOT/'integration/java/com/cq/popo/PaneOcclusion.java'
if not production.exists():
    raise AssertionError('PaneOcclusion missing: real-device partially covered upper pane cannot be admitted safely')
sources=sorted((WORK/'stubs').rglob('*.java'))+sorted((WORK/'tests').rglob('*.java'))+[production]
subprocess.run([str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(out),*map(str,sources)],cwd=ROOT,env=env,check=True)
subprocess.run([str(java),'-Djava.awt.headless=true','-cp',str(out),'com.cq.popo.PaneOcclusionTest'],cwd=ROOT,env=env,check=True)

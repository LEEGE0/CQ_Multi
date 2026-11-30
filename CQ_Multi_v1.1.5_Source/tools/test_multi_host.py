#!/usr/bin/env python3
"""Independent host window-identity and layout-label regression tests."""
from pathlib import Path
import os
import shutil
import subprocess
ROOT=Path(__file__).resolve().parents[1]
java=Path(shutil.which('java') or ROOT.parents[1]/'toolchain/jdk/bin/java').resolve()
env=dict(os.environ)
lib=java.parent.parent/'lib'
env['LD_LIBRARY_PATH']=str(lib)+os.pathsep+str(lib/'server')+os.pathsep+env.get('LD_LIBRARY_PATH','')
out=ROOT/'build/multi-host-tests';out.mkdir(parents=True,exist_ok=True)
sources=[ROOT/'integration/java/com/cq/popo/GameWindowPolicy.java',ROOT/'integration/java/com/cq/popo/PaneActionFence.java']+sorted((ROOT/'integration/multi-host-tests').rglob('*.java'))
subprocess.run([str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(out)]+list(map(str,sources)),env=env,check=True)
for test in ('GameWindowPolicyTest','PaneActionFenceTest'):
    subprocess.run([str(java),'-cp',str(out),'com.cq.popo.'+test],env=env,check=True)

#!/usr/bin/env python3
"""Run production capture deadline and request-identity recovery logic on a timed Handler."""
from pathlib import Path
import os,shutil,subprocess
root=Path(__file__).resolve().parents[1]
java_home=os.environ.get('JAVA_HOME')
jdk=Path(java_home) if java_home else Path(shutil.which('java')).resolve().parent.parent
env=dict(os.environ);env['LD_LIBRARY_PATH']=str(jdk/'lib')+os.pathsep+str(jdk/'lib/server')+os.pathsep+env.get('LD_LIBRARY_PATH','')
out=root/'build/capture-runtime';out.mkdir(parents=True,exist_ok=True)
sources=sorted((root/'integration/capture-runtime').rglob('*.java'))+[root/'integration/java/com/cq/popo/PopoCaptureWatchdog.java']
subprocess.run([str(jdk/'bin/java'),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(out),*map(str,sources)],env=env,cwd=root,check=True)
subprocess.run([str(jdk/'bin/java'),'-cp',str(out),'com.cq.popo.CaptureWatchdogTest'],env=env,cwd=root,check=True)

#!/usr/bin/env python3
"""Exercise the production PackageManager admission boundary with visibility-filtered metadata."""
from pathlib import Path
import os,shutil,subprocess
root=Path(__file__).resolve().parents[1];jdk=Path(os.environ.get('JAVA_HOME') or Path(shutil.which('java')).resolve().parent.parent)
env=dict(os.environ);env['LD_LIBRARY_PATH']=str(jdk/'lib')+os.pathsep+str(jdk/'lib/server')
out=root/'build/multi-visible-package-tests';out.mkdir(parents=True,exist_ok=True)
sources=sorted((root/'integration/multi-visible-package-tests').rglob('*.java'))+[root/'integration/java/com/cq/popo'/name for name in ('GameWindowPolicy.java','VisibleApplicationPolicy.java')]
subprocess.run([str(jdk/'bin/java'),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(out),*map(str,sources)],check=True,env=env)
subprocess.run([str(jdk/'bin/java'),'-cp',str(out),'com.cq.popo.VisibleApplicationPolicyTest'],check=True,env=env)

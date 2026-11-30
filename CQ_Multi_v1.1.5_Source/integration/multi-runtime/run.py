#!/usr/bin/env python3
"""Run the real pane geometry and broker against deterministic Android boundaries."""
from pathlib import Path
import os, shutil, subprocess
root=Path(__file__).resolve().parents[2]
work=Path(__file__).resolve().parent
jdk=Path(os.environ['JAVA_HOME']) if os.environ.get('JAVA_HOME') else Path(shutil.which('java') or 'java').resolve().parent.parent
env=os.environ.copy()
env['LD_LIBRARY_PATH']=os.pathsep.join((str(jdk/'lib'),str(jdk/'lib/server'),env.get('LD_LIBRARY_PATH','')))
classes=root/'build/multi-runtime'; classes.mkdir(parents=True,exist_ok=True)
sources=sorted((work/'stubs').rglob('*.java'))+sorted((work/'tests').rglob('*.java'))
sources += [root/'integration/java/com/cq/popo'/name for name in ('PaneGeometry.java','MultiGestureBroker.java','MultiDiagnostics.java') if (root/'integration/java/com/cq/popo'/name).exists()]
subprocess.run([str(jdk/'bin/java'),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-d',str(classes),*map(str,sources)],check=True,env=env)
subprocess.run([str(jdk/'bin/java'),'-cp',str(classes),'com.cq.popo.BrokerEventTimingTest'],check=True,env=env)

subprocess.run([str(jdk/'bin/java'),'-cp',str(classes),'com.cq.popo.MultiRuntimeTest'],check=True,env=env)

subprocess.run([str(jdk/'bin/java'),'-cp',str(classes),'com.cq.popo.BrokerDiagnosticsTest'],check=True,env=env)

subprocess.run([str(jdk/'bin/java'),'-cp',str(classes),'com.cq.popo.BrokerFairnessTest'],check=True,env=env)

subprocess.run([str(jdk/'bin/java'),'-cp',str(classes),'com.cq.popo.BrokerConcurrencyTest'],check=True,env=env)

subprocess.run([str(jdk/'bin/java'),'-cp',str(classes),'com.cq.popo.BrokerShortInputTest'],check=True,env=env)

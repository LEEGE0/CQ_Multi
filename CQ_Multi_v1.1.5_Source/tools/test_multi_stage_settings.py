#!/usr/bin/env python3
"""Verify old/new configured stage IDs against the original Controller bytecode."""
from pathlib import Path
import os,shutil,subprocess
root=Path(__file__).resolve().parents[1]
out=root/'build/stage-settings-tests';out.mkdir(parents=True,exist_ok=True)
api=root/'build/stage-settings-signatures';api.mkdir(parents=True,exist_ok=True)
java=Path(shutil.which('java')).resolve()
jar=root/'integration/shop-viewport-tests/provenance/v105-core-original.jar'
stubs=list((root/'integration/stubs/com/cq/popo/core').glob('*.java'))+list((root/'integration/shop-viewport-tests/signatures').rglob('*.java'))
subprocess.run([str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(api),*map(str,stubs)],check=True)
sources=list((root/'integration/stage-settings-tests').rglob('*.java'))
choice=root/'integration/java/com/cq/popo/ChallengeStages.java'
if choice.exists():sources.append(choice)
subprocess.run([str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-cp',str(api),'-d',str(out),*map(str,sources)],check=True)
subprocess.run([str(java),'-Xverify:all','-cp',str(jar)+os.pathsep+str(out),'com.cq.popo.StageSettingsTest'],check=True)

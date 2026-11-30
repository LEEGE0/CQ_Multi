#!/usr/bin/env python3
"""Execute the production town dispatcher against deterministic Android boundaries."""
from pathlib import Path
import os,subprocess,sys
r=Path(__file__).resolve().parents[1];sys.path.insert(0,str(r))
from build import runtime
java,env=runtime();out=r/'build/town-runtime';out.mkdir(parents=True,exist_ok=True)
sources=sorted(p for p in (r/'integration/town-runtime').rglob('*.java') if 'legacy' not in p.parts)
sources += [r/'integration/java/com/cq/popo/PopoTownGesture.java']
subprocess.run([java,'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(out),*map(str,sources)],env=env,check=True)
subprocess.run([java,'-cp',str(out),'com.cq.popo.TownGestureRuntimeTest'],env=env,check=True)

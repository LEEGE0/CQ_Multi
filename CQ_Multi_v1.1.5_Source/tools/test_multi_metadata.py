#!/usr/bin/env python3
"""Check the Android-free production window metadata cache and invalidation fences."""
from pathlib import Path
import os,shutil,subprocess
r=Path(__file__).resolve().parents[1]
java=Path(shutil.which('java') or 'java').resolve();env=dict(os.environ);lib=java.parent.parent/'lib'
env['LD_LIBRARY_PATH']=os.pathsep.join((str(lib),str(lib/'server'),env.get('LD_LIBRARY_PATH','')))
out=r/'build/multi-metadata-tests'
if out.exists():shutil.rmtree(out)
out.mkdir(parents=True,exist_ok=True)
sources=sorted((r/'integration/multi-metadata-tests').rglob('*.java'))
production=r/'integration/java/com/cq/popo/WindowMetadataCache.java'
if production.exists():sources.append(production)
subprocess.run([str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(out),*map(str,sources)],cwd=r,env=env,check=True)
subprocess.run([str(java),'-cp',str(out),'com.cq.popo.WindowMetadataCacheTest'],cwd=r,env=env,check=True)

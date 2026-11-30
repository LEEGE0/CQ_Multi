#!/usr/bin/env python3
"""Exercise independent bounded frame workers with real Java threads, without Android."""
from pathlib import Path
import os
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
WORK = ROOT / 'integration/multi-frame-worker-tests'
java = Path(shutil.which('java') or ROOT.parents[1] / 'toolchain/jdk/bin/java').resolve()
env = dict(os.environ)
lib = java.parent.parent / 'lib'
env['LD_LIBRARY_PATH'] = os.pathsep.join((str(lib), str(lib / 'server'), env.get('LD_LIBRARY_PATH', '')))
out = ROOT / 'build/multi-frame-worker-tests'
out.mkdir(parents=True, exist_ok=True)
sources = sorted((WORK / 'tests').rglob('*.java'))
sources.append(ROOT / 'integration/java/com/cq/popo/PaneFrameWorkers.java')
subprocess.run([str(java), '-m', 'jdk.compiler/com.sun.tools.javac.Main', '--release', '8',
                '-encoding', 'UTF-8', '-d', str(out), *map(str, sources)],
               cwd=ROOT, env=env, check=True)
subprocess.run([str(java), '-cp', str(out), 'com.cq.popo.PaneFrameWorkersTest', *sys.argv[1:]],
               cwd=ROOT, env=env, check=True)

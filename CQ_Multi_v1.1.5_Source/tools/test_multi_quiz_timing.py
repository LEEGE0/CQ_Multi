#!/usr/bin/env python3
"""Real PopoQuizBridge answer timing against a timed Android boundary model."""
from pathlib import Path
import os
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]
WORK = ROOT / 'integration/quiz-timing-tests'
java = Path(shutil.which('java') or ROOT.parents[1] / 'toolchain/jdk/bin/java').resolve()
env = dict(os.environ)
lib = java.parent.parent / 'lib'
env['LD_LIBRARY_PATH'] = os.pathsep.join((str(lib), str(lib / 'server'), env.get('LD_LIBRARY_PATH', '')))
out = ROOT / 'build/quiz-timing-tests'
if out.exists():
    shutil.rmtree(out)
out.mkdir(parents=True)
core = ROOT / 'quiz-module/dist/cq-quiz-core-2.0.2.jar'
sources = sorted((WORK / 'stubs').rglob('*.java')) + sorted((WORK / 'tests').rglob('*.java'))
sources += sorted((ROOT / 'integration/java/example').rglob('*.java'))
sources += [ROOT / 'integration/java/com/cq/popo' / name for name in ('PopoQuizBridge.java', 'QuizSnapshot.java', 'QuizCaptureSession.java')]
subprocess.run([str(java), '-m', 'jdk.compiler/com.sun.tools.javac.Main', '--release', '8', '-encoding', 'UTF-8',
                '-cp', str(core), '-d', str(out), *map(str, sources)], cwd=ROOT, env=env, check=True)
subprocess.run([str(java), '-cp', os.pathsep.join((str(out), str(core))), 'com.cq.popo.QuizTimingTest'],
               cwd=ROOT, env=env, check=True)

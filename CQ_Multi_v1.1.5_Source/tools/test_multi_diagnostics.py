#!/usr/bin/env python3
"""Exercise bounded diagnostic snapshots and ZIP exports without Android."""
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from build import runtime

SOURCE = ROOT / 'integration/java/com/cq/popo/MultiDiagnostics.java'
assert SOURCE.is_file(), 'MultiDiagnostics store is missing; behavioral harness cannot run'
java, env = runtime()
out = ROOT / 'build/multi-diagnostics-tests'
out.mkdir(parents=True, exist_ok=True)
sources = sorted((ROOT / 'integration/multi-diagnostics-tests').rglob('*.java'))
subprocess.run([java, '-m', 'jdk.compiler/com.sun.tools.javac.Main', '--release', '8',
                '-encoding', 'UTF-8', '-d', str(out), str(SOURCE), *map(str, sources)],
               cwd=ROOT, env=env, check=True)
subprocess.run([java, '-cp', str(out), 'com.cq.popo.MultiDiagnosticsTest'],
               cwd=ROOT, env=env, check=True)

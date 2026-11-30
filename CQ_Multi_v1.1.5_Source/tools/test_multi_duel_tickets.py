#!/usr/bin/env python3
"""Check empty-admission return, actual paid bouts, and original timer handoff."""
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from build import runtime

java, env = runtime()
out = ROOT / 'build/duel-policy-test'
out.mkdir(parents=True, exist_ok=True)
sources = [ROOT / path for path in (
    'integration/java/com/cq/popo/DuelWaitPolicy.java',
    'integration/tests/DuelWaitPolicyTest.java',
)]
subprocess.run([java, '-m', 'jdk.compiler/com.sun.tools.javac.Main', '--release', '8',
                '-encoding', 'UTF-8', '-d', str(out), *map(str, sources)],
               cwd=ROOT, env=env, check=True)
subprocess.run([java, '-cp', str(out), 'com.cq.popo.DuelWaitPolicyTest'],
               cwd=ROOT, env=env, check=True)
subprocess.run([sys.executable, str(ROOT / 'tools/test_duel_bridge.py'), '--scenario', 'tickets'],
               cwd=ROOT, env=env, check=True)

#!/usr/bin/env python3
"""Run actual host capture bodies at controlled Bitmap/Handler/frame-worker boundaries."""
from pathlib import Path
import os
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
BOUNDARY = ROOT / 'integration/multi-capture-dispatch-tests'
OUT = ROOT / 'build/multi-capture-dispatch-tests'
HOST = (ROOT / 'integration/java/com/cq/popo/MultiService.java').read_text()
TEMPLATE = (BOUNDARY / 'com/cq/popo/CaptureDispatchHostTest.java').read_text()
BASELINE = (BOUNDARY / 'fixtures/processScreenshot-v1.0.2.java.txt').read_text()


def production_body(source, signature):
    start = source.index(signature)
    opening = source.index('{', start)
    depth, end = 1, opening + 1
    while depth:
        depth += (source[end] == '{') - (source[end] == '}')
        end += 1
    return source[start:end]


java = Path(shutil.which('java') or ROOT.parents[1] / 'toolchain/jdk/bin/java').resolve()
env = dict(os.environ)
lib = java.parent.parent / 'lib'
env['LD_LIBRARY_PATH'] = os.pathsep.join((str(lib), str(lib / 'server'), env.get('LD_LIBRARY_PATH', '')))


def run_variant(baseline=False, capture=False):
    variant = 'baseline' if baseline else 'current'
    methods = []
    for signature in ('private void captureIfDue()', 'private void processScreenshot(',
                      'private void analyzeFrame(', 'private void finishCapture(',
                      'private void finishCaptureFailure('):
        methods.append(BASELINE if baseline and signature == 'private void processScreenshot('
                       else production_body(HOST, signature))
    generated = OUT / variant / 'generated/com/cq/popo/CaptureDispatchHostTest.java'
    generated.parent.mkdir(parents=True, exist_ok=True)
    generated.write_text(TEMPLATE.replace('// PRODUCTION_CAPTURE_METHODS', '\n'.join(methods)))
    classes = OUT / variant / 'classes'
    classes.mkdir(parents=True, exist_ok=True)
    subprocess.run([str(java), '-m', 'jdk.compiler/com.sun.tools.javac.Main', '--release', '8',
                    '-encoding', 'UTF-8', '-d', str(classes), str(generated)],
                   cwd=ROOT, env=env, check=True)
    return subprocess.run([str(java), '-cp', str(classes), 'com.cq.popo.CaptureDispatchHostTest'],
                          cwd=ROOT, env=env, capture_output=capture, text=capture)


if '--baseline' in sys.argv[1:]:
    raise SystemExit(run_variant(baseline=True).returncode)

current = run_variant()
current.check_returncode()
control = run_variant(baseline=True, capture=True)
expected = 'queue both pane frames before inspection'
if control.returncode == 0 or expected not in control.stderr:
    sys.stderr.write(control.stdout + control.stderr)
    raise AssertionError('v1.0.2 baseline must fail the no-inline-inspection regression')
print('v1.0.2 baseline rejected: ' + expected)

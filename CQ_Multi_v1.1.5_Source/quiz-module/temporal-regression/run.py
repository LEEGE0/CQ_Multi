#!/usr/bin/env python3
"""Verify real-cadence quiz evidence, input freshness and replay liveness."""
from pathlib import Path
import argparse
import os
import shutil
import subprocess

root=Path(__file__).resolve().parent
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--module',type=Path,default=root.parent)
parser.add_argument('--host-src',type=Path)
parser.add_argument('--controls',action='store_true')
parser.add_argument('--regressions',action='store_true')
args=parser.parse_args()
host_src=args.host_src or args.module/'compatibility/src/main/java'
java=Path(shutil.which('java') or 'java').resolve(strict=True)
env=dict(os.environ)
libs=[str(p) for p in (java.parent.parent/'lib',java.parent.parent/'lib/server') if p.is_dir()]
if env.get('LD_LIBRARY_PATH'): libs.append(env['LD_LIBRARY_PATH'])
env['LD_LIBRARY_PATH']=os.pathsep.join(libs)
classes=root/'build/classes'
if classes.exists(): shutil.rmtree(classes)
classes.mkdir(parents=True)
sources=[]
for directory in (args.module/'quiz-core/src/main/java',
                  args.module/'integration-example/src/main/java',host_src,root/'tests'):
    sources.extend(sorted(directory.rglob('*.java')))
subprocess.run([str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8',
                '-encoding','UTF-8','-d',str(classes)]+list(map(str,sources)),env=env,check=True)
mode='controls' if args.controls else 'regressions' if args.regressions else 'all'
result=subprocess.run([str(java),'-cp',str(classes),'example.quiz.QuizTemporalRegression',mode],env=env)
raise SystemExit(result.returncode)

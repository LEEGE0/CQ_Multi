#!/usr/bin/env python3
"""Run real-photo end-to-end regressions against a chosen quiz source directory."""
from pathlib import Path
import argparse
import os
import shutil
import subprocess

root=Path(__file__).resolve().parent
workspace=root.parent
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--module',type=Path,default=workspace)
parser.add_argument('--host-src',type=Path,default=workspace/'compatibility/src/main/java')
args=parser.parse_args()
java=Path(shutil.which('java') or 'java').resolve(strict=True)
env=dict(os.environ)
paths=[str(p) for p in (java.parent.parent/'lib',java.parent.parent/'lib/server') if p.is_dir()]
if env.get('LD_LIBRARY_PATH'):paths.append(env['LD_LIBRARY_PATH'])
env['LD_LIBRARY_PATH']=os.pathsep.join(paths)
output=root/'build/classes'
if output.exists():shutil.rmtree(output)
output.mkdir(parents=True)
sources=[]
for source in (args.module/'quiz-core/src/main/java',args.module/'integration-example/src/main/java',args.host_src,root/'tests'):
    sources.extend(sorted(source.rglob('*.java')))
subprocess.run([str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(output)]+list(map(str,sources)),env=env,check=True)
subprocess.run([str(java),'-Djava.awt.headless=true','-cp',str(output),'kr.cq.common.quiz.QuizLightingRegression',str(root/'fixtures')],env=env,check=True)

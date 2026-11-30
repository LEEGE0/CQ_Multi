#!/usr/bin/env python3
"""Exercise unchanged duel business/vision logic retained by CQ Multi."""
from pathlib import Path
import os,subprocess,sys
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT))
from build import runtime
java,env=runtime();duel=ROOT/'duel-module';out=ROOT/'build/multi-core';out.mkdir(parents=True,exist_ok=True)
names=['CoreTest','AsyncFrameGateTest','CombatContinuityTest','CombatInputGateTest','InputLeaseTest','VisionTest','TicketReaderRegressionTest','TicketAvailabilityTest','ForegroundPolicyTest','LoadingStartTest','EmptyResultTest','MenuTargetsTest']
sources=sorted((duel/'app/src/main/java/com/cq/duel/core').glob('*.java'))
sources += [duel/'tests'/f'{n}.java' for n in names if (duel/'tests'/f'{n}.java').exists()]
subprocess.run([java,'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(out),*map(str,sources)],env=env,cwd=duel,check=True)
for name in names:
    if (duel/'tests'/f'{name}.java').exists():subprocess.run([java,'-cp',str(out),name],env=env,cwd=duel,check=True)

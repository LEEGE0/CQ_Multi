#!/usr/bin/env python3
from pathlib import Path
import os,subprocess
r=Path(__file__).resolve().parents[1]
jdk=Path(os.environ.get('JAVA_HOME') or r.parent/'toolchain/jdk/jdk-17')
env=os.environ.copy();env['LD_LIBRARY_PATH']=str(jdk/'lib')+':'+str(jdk/'lib/server')+(':'+env['LD_LIBRARY_PATH'] if env.get('LD_LIBRARY_PATH') else '')
out=r/'build/test';out.mkdir(exist_ok=True,parents=True)
sources=list((r/'app/src/main/java/com/cq/duel/core').glob('*.java'))+list((r/'tests').glob('*Test.java'))
subprocess.run([str(jdk/'bin/javac'),'--release','8','-encoding','UTF-8','-d',str(out),*map(str,sources)],cwd=r,env=env,check=True)
for name in ['CoreTest','AsyncFrameGateTest','CombatContinuityTest','CombatInputGateTest','InputLeaseTest','VisionTest','TicketReaderRegressionTest','TicketAvailabilityTest','ForegroundPolicyTest','LoadingStartTest','EmptyResultTest','MenuTargetsTest']:
    if (r/'tests'/f'{name}.java').exists():subprocess.run([str(jdk/'bin/java'),'-cp',str(out),name],cwd=r,env=env,check=True)

subprocess.run([os.environ.get("PYTHON", "python3"),str(r/"tools/test_runtime.py")],cwd=r,env=env,check=True)

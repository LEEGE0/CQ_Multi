from pathlib import Path
import os,subprocess,sys
r=Path(__file__).resolve().parents[1];sys.path.insert(0,str(r))
from build import runtime
java,env=runtime();out=r/'build/control-test';out.mkdir(parents=True,exist_ok=True)
sources=list((r/'integration/control-tests').rglob('*.java'))+[r/'integration/java/com/cq/popo/DuelControlBindings.java']
subprocess.run([java,'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-d',str(out)]+list(map(str,sources)),env=env,check=True)
subprocess.run([java,'-cp',str(out),'TestControls'],env=env,check=True)

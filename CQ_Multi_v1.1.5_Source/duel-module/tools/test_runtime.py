from pathlib import Path
import os,subprocess
r=Path(__file__).resolve().parents[1];jdk=Path(os.environ.get('JAVA_HOME') or r.parent/'toolchain/jdk/jdk-17');sdk=Path(os.environ.get('ANDROID_SDK_ROOT') or os.environ.get('ANDROID_HOME') or r.parent/'toolchain/sdk');android=sdk/'platforms/android-35/android.jar'
env=os.environ.copy();env['LD_LIBRARY_PATH']=str(jdk/'lib')+':'+str(jdk/'lib/server')
out=r/'build/runtime-test';out.mkdir(parents=True,exist_ok=True)
sources=list((r/'tests/runtime').rglob('*.java'))+[r/'app/src/main/java/com/cq/duel/TouchController.java',r/'app/src/main/java/com/cq/duel/Config.java']+list((r/'app/src/main/java/com/cq/duel/core').glob('*.java'))
subprocess.run([str(jdk/'bin/javac'),'--release','8','-cp',str(android),'-d',str(out),*map(str,sources)],check=True,env=env)
for name in ['TouchDeliveryTest','TouchRuntimeTest','TouchClockTest','TouchOrderingTest','TapRandomizationTest','DelayedFlowTest','StartCompletionTest']:
 subprocess.run([str(jdk/'bin/java'),'-cp',str(out)+os.pathsep+str(android),name],check=True,env=env)

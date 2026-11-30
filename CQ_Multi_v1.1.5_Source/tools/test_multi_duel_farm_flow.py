#!/usr/bin/env python3
"""Connect actual original farm Controller with production duel bridge at wait/ownership boundaries."""
from pathlib import Path
import argparse,hashlib,json,shutil,subprocess
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--bridge-source',type=Path)
parser.add_argument('--policy-source',type=Path)
args=parser.parse_args()
root=Path(__file__).resolve().parents[1]
provenance=root/'integration/shop-viewport-tests/provenance'
jar=provenance/'v105-core-original.jar'
assert hashlib.sha256(jar.read_bytes()).hexdigest()==json.loads((provenance/'toolchain-provenance.json').read_text())['original_core_jar_sha256']
out=root/'build/duel-farm-flow-tests';out.mkdir(parents=True,exist_ok=True)
java=Path(shutil.which('java')).resolve()
sources=[p for p in sorted((root/'integration/duel-runtime').rglob('*.java')) if p.name!='DuelBridgeRuntimeTest.java']
sources+=sorted((root/'integration/duel-farm-flow-tests').rglob('*.java'))
sources+=[root/'integration/java/com/cq/popo/DuelSnapshot.java',
          args.policy_source.resolve() if args.policy_source else root/'integration/java/com/cq/popo/DuelWaitPolicy.java',
          args.bridge_source.resolve() if args.bridge_source else root/'integration/java/com/cq/popo/PopoDuelBridge.java']
sources+=sorted((root/'duel-module/app/src/main/java/com/cq/duel/core').glob('*.java'))
sources+=[root/'duel-module/app/src/main/java/com/cq/duel'/name for name in ('Config.java','TouchController.java')]
subprocess.run([str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(out),*map(str,sources)],cwd=root,check=True)
subprocess.run([str(java),'-Xverify:all','-Djava.awt.headless=true','-cp',str(out),'com.cq.popo.DuelFarmFlowTest',str(jar)],cwd=root,check=True)

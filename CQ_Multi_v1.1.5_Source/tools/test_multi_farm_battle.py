#!/usr/bin/env python3
"""Real running-AUTO frame regression against the actual original farm core."""
from pathlib import Path
import hashlib,json,os,shutil,subprocess
root=Path(__file__).resolve().parents[1]
work=root/'integration/farm-battle-tests'
provenance=root/'integration/shop-viewport-tests/provenance'
sha=lambda path:hashlib.sha256(path.read_bytes()).hexdigest()
for name,wanted in json.loads((work/'fixtures/provenance.json').read_text())['files'].items():
    assert sha(work/'fixtures'/name)==wanted,'retained real frame changed: '+name
jar=provenance/'v105-core-original.jar'
assert sha(jar)==json.loads((provenance/'toolchain-provenance.json').read_text())['original_core_jar_sha256']
for entry in json.loads((provenance/'core-provenance.json').read_text()):
    assert sha(root/'app/smali/com/cq/popo/core'/entry['file'])==entry['source_sha256'],'original core changed'
for entry in json.loads((provenance/'template-provenance.json').read_text()):
    assert sha(root/'app/assets/templates'/entry['file'])==entry['sha256'],'original template changed'
out=root/'build/farm-battle-tests'
if out.exists():shutil.rmtree(out)
classes=out/'classes';signatures=out/'signatures'
for path in (classes,signatures):path.mkdir(parents=True)
java=Path(shutil.which('java')).resolve()
javac=[str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8']
stubs=[root/'integration/stubs/com/cq/popo/core'/name for name in ('RgbImage.java','Observation.java','Recognizer.java','Controller.java','Action.java')]
stubs+=list((root/'integration/shop-viewport-tests/signatures').rglob('*.java'))
subprocess.run(javac+['-d',str(signatures),*map(str,stubs)],check=True)
sources=list((work/'tests').rglob('*.java'))+[root/'integration/java/com/cq/popo'/name for name in ('ShopViewportAdapter.java','ShopAvailabilityAdapter.java','ShopItemMatcher.java')]
adapter=root/'integration/java/com/cq/popo/FarmBattleAdapter.java'
if adapter.exists():sources.append(adapter)
subprocess.run(javac+['-cp',str(signatures),'-d',str(classes),*map(str,sources)],check=True)
(out/'compiled-inputs.json').write_text(json.dumps({
    'original_core_jar_sha256':sha(jar),
    'source_sha256':{str(path.relative_to(root)):sha(path) for path in sources},
    'class_sha256':{str(path.relative_to(classes)):sha(path) for path in classes.rglob('*.class')},
    'fixture_sha256':json.loads((work/'fixtures/provenance.json').read_text())['files'],
},indent=2)+'\n')
subprocess.run([str(java),'-Xverify:all','-Djava.awt.headless=true','-cp',str(jar)+os.pathsep+str(classes),'com.cq.popo.FarmBattleTest',str(root)],check=True)

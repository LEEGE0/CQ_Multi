#!/usr/bin/env python3
"""Retained exact town photo and actual original APK Recognizer/Controller regressions."""
from pathlib import Path
import hashlib,json,os,shutil,subprocess,sys
root=Path(__file__).resolve().parents[1]
work=root/'integration/town-merchant-tests'
provenance=root/'integration/shop-viewport-tests/provenance'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
record=json.loads((work/'provenance/fixtures.json').read_text())
for name,wanted in record['files'].items():
    assert sha(work/'fixtures'/name)==wanted,'retained real fixture changed: '+name
jar=provenance/'v105-core-original.jar'
assert sha(jar)==json.loads((provenance/'toolchain-provenance.json').read_text())['original_core_jar_sha256']
for entry in json.loads((provenance/'core-provenance.json').read_text()):
    assert sha(root/'app/smali/com/cq/popo/core'/entry['file'])==entry['source_sha256'],'original core changed'
for entry in json.loads((provenance/'template-provenance.json').read_text()):
    assert sha(root/'app/assets/templates'/entry['file'])==entry['sha256'],'original template changed'
out=root/'build/town-merchant-tests'
if out.exists():shutil.rmtree(out)
classes=out/'classes';signatures=out/'signatures'
for p in (classes,signatures):p.mkdir(parents=True)
java=Path(shutil.which('java')).resolve()
javac=[str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-Xlint:-options','-encoding','UTF-8']
stubs=[root/'integration/stubs/com/cq/popo/core'/n for n in ('RgbImage.java','Observation.java','Recognizer.java','Controller.java','Action.java')]
stubs+=list((root/'integration/shop-viewport-tests/signatures').rglob('*.java'))
subprocess.run(javac+['-d',str(signatures),*map(str,stubs)],check=True)
sources=list((work/'tests').rglob('*.java'))
adapter=root/'integration/java/com/cq/popo/TownMerchantAdapter.java'
if adapter.exists() and '--unadapted' not in sys.argv:sources.append(adapter)
subprocess.run(javac+['-cp',str(signatures),'-d',str(classes),*map(str,sources)],check=True)
(out/'compiled-inputs.json').write_text(json.dumps({'original_core_jar_sha256':sha(jar),'source_sha256':{str(p.relative_to(root)):sha(p) for p in sources},'class_sha256':{str(p.relative_to(classes)):sha(p) for p in classes.rglob('*.class')},'fixture_sha256':record['files']},indent=2)+'\n')
subprocess.run([str(java),'-Xverify:all','-Djava.awt.headless=true','-cp',str(jar)+os.pathsep+str(classes),'com.cq.popo.TownMerchantTest',str(root)],check=True)

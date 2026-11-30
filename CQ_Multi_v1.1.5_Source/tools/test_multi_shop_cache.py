#!/usr/bin/env python3
"""Replay exact real shop inputs through the production cache and original core."""
from pathlib import Path
import hashlib,importlib.util,json,os,shutil,subprocess,sys

root=Path(__file__).resolve().parents[1]
work=root/'integration/shop-cache-tests'
fixtures=work/'fixtures'
provenance=root/'integration/shop-viewport-tests/provenance'
sha=lambda path:hashlib.sha256(path.read_bytes()).hexdigest()
for name,wanted in json.loads((fixtures/'provenance.json').read_text())['files'].items():
    assert sha(fixtures/name)==wanted,'real shop input changed: '+name
jar=provenance/'v105-core-original.jar'
assert sha(jar)==json.loads((provenance/'toolchain-provenance.json').read_text())['original_core_jar_sha256']
for entry in json.loads((provenance/'core-provenance.json').read_text()):
    assert sha(root/'app/smali/com/cq/popo/core'/entry['file'])==entry['source_sha256'],'original core changed'
for entry in json.loads((provenance/'template-provenance.json').read_text()):
    assert sha(root/'app/assets/templates'/entry['file'])==entry['sha256'],'original template changed'
out=root/'build/shop-cache-tests'
if out.exists():shutil.rmtree(out)
classes=out/'classes';signatures=out/'signatures'
for path in (classes,signatures):path.mkdir(parents=True)
java=Path(shutil.which('java')).resolve()
javac=[str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8']
stubs=[root/'integration/stubs/com/cq/popo/core'/name for name in ('RgbImage.java','Observation.java','Recognizer.java','Controller.java','Action.java')]
stubs+=list((root/'integration/shop-viewport-tests/signatures').rglob('*.java'))
subprocess.run(javac+['-d',str(signatures),*map(str,stubs)],check=True)
sources=list((work/'tests').rglob('*.java'))+[root/'integration/java/com/cq/popo'/name for name in ('ShopItemMatcher.java','ShopViewportAdapter.java','ShopAvailabilityAdapter.java')]
subprocess.run(javac+['-cp',str(signatures),'-d',str(classes),*map(str,sources)],check=True)
command=[str(java),'-Xverify:all','-Djava.awt.headless=true','-cp',str(jar)+os.pathsep+str(classes)]
if '--compare-controls' in sys.argv:
    baselineSource=out/'baseline-src/com/cq/popo/ShopItemMatcher.java'
    baselineSource.parent.mkdir(parents=True)
    shutil.copyfile(fixtures/'ShopItemMatcher-S1.java.txt',baselineSource)
    baseline=out/'baseline-classes';baseline.mkdir()
    subprocess.run(javac+['-cp',str(signatures),'-d',str(baseline),str(baselineSource),str(root/'integration/java/com/cq/popo/ShopViewportAdapter.java'),str(root/'integration/java/com/cq/popo/ShopAvailabilityAdapter.java')],check=True)
    generator=root/'integration/shop-item-integration-tests/run.py'
    spec=importlib.util.spec_from_file_location('shop_control_generator',generator)
    module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
    manifest=module.generate()
    subprocess.run(command+['com.cq.popo.ShopMatcherEquivalenceTest',str(root),str(manifest),str(baseline)],check=True)
else:
    subprocess.run(command+['com.cq.popo.ShopCacheTest',str(root)],check=True)

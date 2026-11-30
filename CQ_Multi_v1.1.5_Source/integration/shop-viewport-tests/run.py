#!/usr/bin/env python3
"""Verify provenance, then execute production adapter with actual APK core code."""
from pathlib import Path
import hashlib,json,os,shutil,subprocess,sys

work=Path(__file__).resolve().parent
root=work.parents[1]
provenance=work/'provenance'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
record=json.loads((provenance/'toolchain-provenance.json').read_text())
jar=provenance/'v105-core-original.jar'
assert sha(jar)==record['original_core_jar_sha256'],'converted APK core JAR changed'
for item in json.loads((provenance/'core-provenance.json').read_text()):
    assert sha(root/'app/smali/com/cq/popo/core'/item['file'])==item['source_sha256'],'core Smali changed: '+item['file']
for item in json.loads((provenance/'template-provenance.json').read_text()):
    assert sha(root/'app/assets/templates'/item['file'])==item['sha256'],'core template changed: '+item['file']
for item in json.loads((provenance/'fixture-provenance.json').read_text()):
    assert sha(work/'fixtures'/item['file'])==item['sha256'],'real diagnostic fixture changed: '+item['file']
java=Path(shutil.which('java')).resolve()
unadapted='--unadapted' in sys.argv
mode='unadapted' if unadapted else 'adapted'
out=root/('build/shop-viewport-tests-'+mode)
if out.exists():shutil.rmtree(out)
out.mkdir(parents=True)
signatures=root/('build/shop-viewport-signatures-'+mode)
if signatures.exists():shutil.rmtree(signatures)
signatures.mkdir(parents=True)
stubs=[root/'integration/stubs/com/cq/popo/core'/name for name in ('RgbImage.java','Observation.java','Recognizer.java','Controller.java','Action.java')]
stubs+=list((work/'signatures').rglob('*.java'))
subprocess.run([str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-d',str(signatures),*map(str,stubs)],check=True)
sources=list((work/'tests').rglob('*.java'))
adapter=root/'integration/java/com/cq/popo/ShopViewportAdapter.java'
if adapter.exists() and not unadapted:
    sources.extend([adapter,root/'integration/java/com/cq/popo/ShopAvailabilityAdapter.java'])
    sources.append(root/'integration/java/com/cq/popo/ShopItemMatcher.java')
subprocess.run([str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8','-cp',str(signatures),'-d',str(out),*map(str,sources)],check=True)
subprocess.run([str(java),'-Xverify:all','-Djava.awt.headless=true','-cp',str(jar)+os.pathsep+str(out),'com.cq.popo.ShopViewportTest',str(root)],check=True)

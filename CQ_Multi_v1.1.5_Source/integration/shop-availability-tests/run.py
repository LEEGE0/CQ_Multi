#!/usr/bin/env python3
"""Verify exact screenshot/core/assets, then run production adapter against original APK classes."""
from pathlib import Path
import hashlib,json,os,re,shutil,subprocess,sys
from PIL import Image
ROOT=Path(__file__).resolve().parents[2]
HERE=Path(__file__).resolve().parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
provenance=ROOT/'integration/shop-viewport-tests/provenance'
jar=provenance/'v105-core-original.jar'
assert sha(jar)==json.loads((provenance/'toolchain-provenance.json').read_text())['original_core_jar_sha256']
for item in json.loads((provenance/'core-provenance.json').read_text()):assert sha(ROOT/'app/smali/com/cq/popo/core'/item['file'])==item['source_sha256']
for item in json.loads((provenance/'template-provenance.json').read_text()):assert sha(ROOT/'app/assets/templates'/item['file'])==item['sha256']
record=json.loads((HERE/'fixtures/provenance.json').read_text())
for name,wanted in record['files'].items():assert sha(HERE/'fixtures'/name)==wanted,'actual fixture changed: '+name
# The shipped static mask must remain exactly reproducible from raw photo pixels.
im=Image.open(HERE/'fixtures/20261113-soldout-slot-2.png').convert('RGB').crop(tuple(record['glyph_crop_xyxy']))
expected=[]
for y in range(im.height):
    row=''
    for x in range(im.width):
        r,g,b=im.getpixel((x,y));l=(77*r+150*g+29*b)>>8
        row+='#' if l<105 else '.' if l>140 else ' '
    expected.append(row)
source=ROOT/'integration/java/com/cq/popo/ShopAvailabilityAdapter.java'
if source.exists():
    block=source.read_text().split('private static final String[] GLYPH={',1)[1].split('};',1)[0]
    assert re.findall(r'"([#. ]+)"',block)==expected,'embedded glyph mask differs from the raw photo crop recipe'
java=Path(shutil.which('java')).resolve()
out=ROOT/'build/shop-availability-tests'
if out.exists():shutil.rmtree(out)
classes=out/'classes';signatures=out/'signatures'
classes.mkdir(parents=True);signatures.mkdir()
javac=[str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8']
stubs=list((ROOT/'integration/stubs/com/cq/popo/core').glob('*.java'))+list((ROOT/'integration/shop-viewport-tests/signatures').rglob('*.java'))
subprocess.run(javac+['-d',str(signatures),*map(str,stubs)],check=True)
sources=list((HERE/'tests').rglob('*.java'))+[ROOT/'integration/java/com/cq/popo'/name for name in ('ShopViewportAdapter.java','ShopItemMatcher.java')]
availability=ROOT/'integration/java/com/cq/popo/ShopAvailabilityAdapter.java'
if availability.exists():sources.append(availability)
subprocess.run(javac+['-cp',str(signatures),'-d',str(classes),*map(str,sources)],check=True)
subprocess.run([str(java),'-Xverify:all','-Djava.awt.headless=true','-cp',str(jar)+os.pathsep+str(classes),'com.cq.popo.ShopAvailabilityTest',str(ROOT)],check=True)

if "--cost" in sys.argv:
    subprocess.run([str(java),'-Djava.awt.headless=true','-cp',str(jar)+os.pathsep+str(classes),'com.cq.popo.ShopAvailabilityCostTest',str(ROOT)],check=True)

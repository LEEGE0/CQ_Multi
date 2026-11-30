#!/usr/bin/env python3
"""Image regression using supplied screenshots and the unchanged APK core JAR."""
from pathlib import Path
import hashlib,json,os,shutil,subprocess,sys
from PIL import Image
ROOT=Path(__file__).resolve().parents[1]
WORK=ROOT/'integration/challenge-stage-tests'
OUT=ROOT/'build/challenge-stage-tests'
OUT.mkdir(parents=True,exist_ok=True)
record=json.loads((WORK/'provenance.json').read_text())
provenance=ROOT/'integration/shop-viewport-tests/provenance'
jar=provenance/'v105-core-original.jar'
assert hashlib.sha256(jar.read_bytes()).hexdigest()==json.loads((provenance/'toolchain-provenance.json').read_text())['original_core_jar_sha256'],'original core JAR changed'
for item in json.loads((provenance/'core-provenance.json').read_text()):
    assert hashlib.sha256((ROOT/'app/smali/com/cq/popo/core'/item['file']).read_bytes()).hexdigest()==item['source_sha256'],'original core changed: '+item['file']
for item in record['screenshots']:
    assert hashlib.sha256((WORK/'fixtures'/item['file']).read_bytes()).hexdigest()==item['sha256'],item['file']
for name,digest in record['assets']['sha256'].items():
    assert hashlib.sha256((ROOT/'app/assets/challenge-stages'/name).read_bytes()).hexdigest()==digest,'eastern template changed: '+name
for item in json.loads((ROOT/'integration/shop-viewport-tests/provenance/template-provenance.json').read_text()):
    assert hashlib.sha256((ROOT/'app/assets/templates'/item['file']).read_bytes()).hexdigest()==item['sha256'],'original template changed: '+item['file']
for scene,n in [('menu','01-6529.jpg'),('stage','02-6531.jpg')]:
    source=Image.open(WORK/'fixtures'/n).convert('RGB')
    for mode,filt in [('bilinear',Image.Resampling.BILINEAR),('nearest',Image.Resampling.NEAREST)]:
        frame=source.resize((1170,540),filt).resize((768,355),filt)
        frame.save(OUT/f'{scene}-wide-{mode}.png')
        fitted=Image.new('RGB',(1170,540));fitted.paste(source.resize((960,540),filt),(105,0))
        fitted.resize((768,355),filt).save(OUT/f'{scene}-fit-{mode}.png')
for mode,filt in [('bilinear',Image.Resampling.BILINEAR),('nearest',Image.Resampling.NEAREST)]:
    diagnostic=Image.open(WORK/'fixtures/20261112-slot-2.png').convert('RGB')
    diagnostic.resize((768,355),filt).save(OUT/f'diagnostic-{mode}.png')
    for percent in (98,102):
        # Explicit geometric controls derived from the actual capture, not new captures.
        factor=percent/100
        changed=diagnostic.resize((round(diagnostic.width*factor),round(diagnostic.height*factor)),filt)
        frame=Image.new('RGB',diagnostic.size)
        frame.paste(changed,((diagnostic.width-changed.width)//2,(diagnostic.height-changed.height)//2))
        frame.resize((768,355),filt).save(OUT/f'diagnostic-{percent}-{mode}.png')
    battle=Image.open(ROOT/'integration/farm-battle-tests/fixtures/running-auto-battle.png').convert('RGB')
    battle.resize((768,355),filt).save(OUT/f'battle-{mode}.png')
java=shutil.which('java')
compiler=[java,'-m','jdk.compiler/com.sun.tools.javac.Main','-source','8','-target','8','-Xlint:-options','-encoding','UTF-8']
sig=OUT/'signatures';sig.mkdir(exist_ok=True)
stubs=[ROOT/'integration/stubs/com/cq/popo/core'/n for n in ('RgbImage.java','Observation.java','Recognizer.java','Controller.java','Action.java')]
stubs+=list((ROOT/'integration/shop-viewport-tests/signatures').rglob('*.java'))
subprocess.run(compiler+['-d',str(sig),*map(str,stubs)],check=True)
sources=list((WORK/'tests').rglob('*.java'))
adapter=ROOT/'integration/java/com/cq/popo/ChallengeStageAdapter.java'
if adapter.exists() and '--unadapted' not in sys.argv:sources.append(adapter)
subprocess.run(compiler+['-cp',str(sig),'-d',str(OUT),*map(str,sources)],check=True)
(OUT/'compiled-inputs.json').write_text(json.dumps({'adapter_sha256':hashlib.sha256(adapter.read_bytes()).hexdigest() if adapter.exists() else None,'original_core_jar_sha256':hashlib.sha256(jar.read_bytes()).hexdigest(),'screenshots':record['screenshots'],'diagnostic_derivatives':record['diagnostic_derivatives'],'stage_diagnostic_derivatives':record.get('stage_diagnostic_derivatives'),'diagnostic_derivative_sha256':{p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted(OUT.glob('diagnostic-*.png'))}},ensure_ascii=False,indent=2)+'\n')
subprocess.run([java,'-Xverify:all','-Djava.awt.headless=true','-cp',str(jar)+os.pathsep+str(OUT),'com.cq.popo.ChallengeStageTest',str(ROOT),str(OUT)],check=True)

# Java creates actual-host resize derivatives during the successful run.
compiled_record=OUT/"compiled-inputs.json"
compiled=json.loads(compiled_record.read_text())
compiled["stage_diagnostic_derivative_sha256"]={p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted(OUT.glob("stage-diagnostic-host-*.png"))}
compiled_record.write_text(json.dumps(compiled,ensure_ascii=False,indent=2)+"\n")

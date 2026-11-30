#!/usr/bin/env python3
"""Verify the real left-UNKNOWN diagnostic without synthesizing lost game pixels."""
from pathlib import Path
import hashlib,json,os,shutil,subprocess
root=Path(__file__).resolve().parents[1]
work=root/'integration/left-diagnostic-tests'
fixtures=work/'fixtures'
prov=root/'integration/shop-viewport-tests/provenance'
sha=lambda path:hashlib.sha256(path.read_bytes()).hexdigest()
for name,wanted in json.loads((fixtures/'provenance.json').read_text())['files'].items():assert sha(fixtures/name)==wanted,'retained diagnostic changed: '+name
jar=prov/'v105-core-original.jar'
assert sha(jar)==json.loads((prov/'toolchain-provenance.json').read_text())['original_core_jar_sha256']
for record in json.loads((prov/'core-provenance.json').read_text()):assert sha(root/'app/smali/com/cq/popo/core'/record['file'])==record['source_sha256'],'original farm core changed'
for record in json.loads((prov/'template-provenance.json').read_text()):assert sha(root/'app/assets/templates'/record['file'])==record['sha256'],'original template changed'
out=root/'build/left-diagnostic-tests';sig=root/'build/left-diagnostic-signatures'
for path in (out,sig):
    if path.exists():shutil.rmtree(path)
    path.mkdir(parents=True)
java=Path(shutil.which('java')).resolve();javac=[str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8']
stubs=list((root/'integration/stubs/com/cq/popo/core').glob('*.java'))+list((root/'integration/shop-viewport-tests/signatures').rglob('*.java'))
subprocess.run(javac+['-d',str(sig),*map(str,stubs)],check=True)
sources=list((work/'tests').rglob('*.java'))+[root/'integration/java/com/cq/popo/PaneGeometry.java',root/'integration/multi-farm-host-tests/android/graphics/Rect.java']
sources += [root/'integration/multi-runtime/stubs/android/graphics'/name for name in ('Path.java','RectF.java','Matrix.java')]
subprocess.run(javac+['-cp',str(sig),'-d',str(out),*map(str,sources)],check=True)
subprocess.run([str(java),'-Xverify:all','-Djava.awt.headless=true','-cp',str(jar)+os.pathsep+str(out),'com.cq.popo.LeftDiagnosticTest',str(root),str(out)],check=True)

#!/usr/bin/env python3
"""Run partial-count drag regression with immutable original APK farm bytecode."""
from pathlib import Path
import hashlib,json,os,shutil,subprocess
root=Path(__file__).resolve().parents[1]
work=root/'integration/delegate-count-tests'
out=root/'build/delegate-count-tests'
sig=root/'build/delegate-count-signatures'
prov=root/'integration/shop-viewport-tests/provenance'
jar=prov/'v105-core-original.jar'
record=json.loads((prov/'toolchain-provenance.json').read_text())
assert hashlib.sha256(jar.read_bytes()).hexdigest()==record['original_core_jar_sha256']
for entry in json.loads((prov/'core-provenance.json').read_text()):
    assert hashlib.sha256((root/'app/smali/com/cq/popo/core'/entry['file']).read_bytes()).hexdigest()==entry['source_sha256']
for path in (out,sig):
    if path.exists():shutil.rmtree(path)
    path.mkdir(parents=True)
java=Path(shutil.which('java')).resolve()
javac=[str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8']
stubs=list((root/'integration/stubs/com/cq/popo/core').glob('*.java'))+list((root/'integration/shop-viewport-tests/signatures').rglob('*.java'))
subprocess.run(javac+['-d',str(sig),*map(str,stubs)],check=True)
sources=list((work/'tests').rglob('*.java'))
helper=root/'integration/java/com/cq/popo/DelegateCountDrag.java'
if helper.exists():sources.append(helper)
subprocess.run(javac+['-cp',str(sig),'-d',str(out),*map(str,sources)],check=True)
subprocess.run([str(java),'-Xverify:all','-cp',str(jar)+os.pathsep+str(out),'com.cq.popo.DelegateCountDragTest'],check=True)

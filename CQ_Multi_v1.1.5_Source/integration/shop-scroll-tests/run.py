#!/usr/bin/env python3
"""Execute production pane/frame/pending code with the unchanged original APK core."""
from pathlib import Path
import hashlib, json, os, shutil, subprocess, sys

root = Path(__file__).resolve().parents[2]
work = root / 'integration/multi-farm-host-tests'
provenance = root / 'integration/shop-viewport-tests/provenance'
jar = provenance / 'v105-core-original.jar'
record = json.loads((provenance/'toolchain-provenance.json').read_text())
assert hashlib.sha256(jar.read_bytes()).hexdigest() == record['original_core_jar_sha256'], 'original APK core changed'
for item in json.loads((provenance/'core-provenance.json').read_text()):
    assert hashlib.sha256((root/'app/smali/com/cq/popo/core'/item['file']).read_bytes()).hexdigest() == item['source_sha256'], 'farm business core changed'
java = Path(shutil.which('java')).resolve()
retired = '--retired-guard' in sys.argv
signatures = root/('build/shop-retired-guard-signatures' if retired else 'build/shop-scroll-host-signatures')
out = root/('build/shop-retired-guard-tests' if retired else 'build/shop-scroll-host-tests')
for path in (signatures, out):
    if path.exists(): shutil.rmtree(path)
    path.mkdir(parents=True)
compile_api = sorted((root/'integration/stubs/com/cq/popo/core').glob('*.java'))
compile_api += sorted((root/'integration/shop-viewport-tests/signatures').rglob('*.java'))
subprocess.run([str(java), '-m', 'jdk.compiler/com.sun.tools.javac.Main', '--release', '8', '-d', str(signatures), *map(str,compile_api)], check=True)
if retired:
    sources=[root/'integration/java/com/cq/popo/ShopScrollGuard.java',root/'integration/shop-scroll-tests/com/cq/popo/ShopScrollCoreStateTest.java']
    subprocess.run([str(java), '-m', 'jdk.compiler/com.sun.tools.javac.Main', '--release','8','-encoding','UTF-8','-cp',str(signatures),'-d',str(out),*map(str,sources)],cwd=root,check=True)
    subprocess.run([str(java),'-Xverify:all','-cp',str(jar)+os.pathsep+str(out),'com.cq.popo.ShopScrollCoreStateTest'],cwd=root,check=True)
    print('Retired guard unit policy only; not the released production path')
    sys.exit(0)
sources = sorted(work.rglob('*.java')) + [root/'integration/shop-scroll-tests/com/cq/popo/ShopScrollHostTest.java',root/'integration/shop-scroll-tests/com/cq/popo/ShopScanGuardHostTest.java']
sources += [root/'integration/java/com/cq/popo'/name for name in ('PopoService.java','ShopScanGuard.java','DelegateCountDrag.java','ShopViewportAdapter.java','ShopAvailabilityAdapter.java','ShopItemMatcher.java','FarmBattleAdapter.java','ChallengeStages.java','ChallengeStageAdapter.java','TownMerchantAdapter.java','PaneActionFence.java','PaneGeometry.java','GameWindowPolicy.java','DuelMenuProtection.java')]
sources += [root/'integration/multi-runtime/stubs'/name for name in ('android/os/Handler.java','android/graphics/Path.java','android/graphics/RectF.java','android/graphics/Matrix.java','android/accessibilityservice/GestureDescription.java','android/accessibilityservice/AccessibilityService.java','com/cq/duel/TouchController.java')]
sources += [root/'integration/duel-runtime'/name for name in ('android/content/Context.java','android/content/SharedPreferences.java','android/content/res/AssetManager.java','android/graphics/Bitmap.java','android/view/accessibility/AccessibilityEvent.java','android/widget/LinearLayout.java')]
sources += sorted((root/'duel-module/app/src/main/java/com/cq/duel/core').glob('*.java'))
subprocess.run([str(java), '-m', 'jdk.compiler/com.sun.tools.javac.Main', '--release','8','-encoding','UTF-8','-cp',str(signatures),'-d',str(out),*map(str,sources)],cwd=root,check=True)
subprocess.run([str(java),'-Xverify:all','-Djava.awt.headless=true','-cp',str(jar)+os.pathsep+str(out),'com.cq.popo.ShopScrollHostTest',str(root)],cwd=root,check=True)
subprocess.run([str(java),'-Xverify:all','-Djava.awt.headless=true','-cp',str(jar)+os.pathsep+str(out),'com.cq.popo.ShopScanGuardHostTest',str(root)],cwd=root,check=True)

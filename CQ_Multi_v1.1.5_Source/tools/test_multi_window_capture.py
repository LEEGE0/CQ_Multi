#!/usr/bin/env python3
"""Exercise production window discovery/crop and own-overlay policy at Android boundaries."""
from pathlib import Path
import os
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
BOUNDARY = ROOT / 'integration/multi-window-capture-tests'
OUT = ROOT / 'build/multi-window-capture-tests'
OUT.mkdir(parents=True, exist_ok=True)


def production_body(source, signature):
    start = source.index(signature)
    opening = source.index('{', start)
    depth, end = 1, opening + 1
    while depth:
        depth += (source[end] == '{') - (source[end] == '}')
        end += 1
    return source[start:end]


host = (ROOT / 'integration/java/com/cq/popo/MultiService.java').read_text()
pane = (ROOT / 'integration/java/com/cq/popo/PopoService.java').read_text()
methods = '\n'.join(production_body(host, signature) for signature in (
    'private static final class WindowRecord',
    'private static final class DisplayGeometry',
    'private DisplayGeometry readDisplayGeometry()',
    'private Rect readDisplayClientBounds(WindowMetrics metrics)',
    'private List<Rect> readDisplayCutoutBounds(WindowMetrics metrics)',
    'public void onAccessibilityEvent(',
    'private static final class WindowIdentity',
    'private static final class WindowRefresh',
    'private static final class WindowScan',
    'private WindowScan scanWindows()',
    'private void requestIdentityDiscovery(',
    'private void discoverIdentity(',
    'private void applyWindows(',
    'private boolean unobscured(',
    'private PaneOcclusion occlusion(',
    'private boolean isOurOverlay(',
))
methods += '\n' + production_body(host, 'boolean slotAllowed(').replace('boolean slotAllowed(', 'boolean liveSlotAllowed(', 1)
methods += '\n' + production_body(host, 'private boolean gateDecision(')
template = (BOUNDARY / 'com/cq/popo/WindowCaptureHostTest.java').read_text()
generated = OUT / 'generated/com/cq/popo/WindowCaptureHostTest.java'
generated.parent.mkdir(parents=True, exist_ok=True)
generated.write_text(template.replace('// PRODUCTION_HOST_METHODS', methods).replace(
    '// PRODUCTION_PANE_METHODS', '\n'.join(production_body(pane, signature) for signature in (
        'void bind(', 'void updateWindow(', 'void updateOcclusion(', 'public boolean running()', 'public boolean windowVisible()',
        'public int windowId()', 'String selectedPackage()', 'public PaneGeometry geometry()',
        'boolean wantsCapture(', 'public boolean physicalAllowed()', 'public void startRun()',
    ))))
sources = [generated]
sources += sorted((BOUNDARY / 'android').rglob('*.java'))
sources += [ROOT / 'integration/java/com/cq/popo' / name
            for name in ('GameWindowPolicy.java', 'PaneGeometry.java','DisplayClientBounds.java','WindowIdentityCache.java','WindowMetadataCache.java','WindowRegionPolicy.java','PaneOcclusion.java')]
sources += [ROOT/'integration/multi-region-tests/stubs/android/graphics/Region.java']
sources += [ROOT/'integration/java/com/cq/popo/ChallengeStages.java']
sources += sorted((ROOT/'integration/stubs/com/cq/popo/core').glob('*.java'))
sources += sorted((ROOT/'integration/shop-viewport-tests/signatures').rglob('*.java'))
sources += [ROOT / 'integration/multi-runtime/stubs/android/graphics' / name
            for name in ('Matrix.java', 'Path.java', 'RectF.java')]
java = Path(shutil.which('java') or 'java').resolve()
lib = java.parent.parent / 'lib'
env = dict(os.environ)
env['LD_LIBRARY_PATH'] = os.pathsep.join((str(lib), str(lib / 'server'), env.get('LD_LIBRARY_PATH', '')))
subprocess.run([str(java), '-m', 'jdk.compiler/com.sun.tools.javac.Main', '--release', '8',
                '-encoding', 'UTF-8', '-d', str(OUT / 'classes'), *map(str, sources)], env=env, check=True)
subprocess.run([str(java), '-cp', str(OUT / 'classes'), 'com.cq.popo.WindowCaptureHostTest',
                *sys.argv[1:]], env=env, check=True)

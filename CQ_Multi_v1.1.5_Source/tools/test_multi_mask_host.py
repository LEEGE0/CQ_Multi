#!/usr/bin/env python3
"""Run actual native-mask/inset/live-guard/reset bodies against narrow Android doubles."""
from pathlib import Path
import argparse
import os
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]
BOUNDARY = ROOT / 'integration/multi-mask-host-tests'
OUT = ROOT / 'build/multi-mask-host-tests'


def production_body(source, signature):
    start = source.index(signature)
    opening = source.index('{', start)
    depth, end = 1, opening + 1
    while depth:
        depth += (source[end] == '{') - (source[end] == '}')
        end += 1
    return source[start:end]


def replace_once(text, old, new):
    if text.count(old) != 1:
        raise AssertionError(f'mutation target must occur once: {old!r}')
    return text.replace(old, new)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--mutations', action='store_true', help='also prove representative production regressions fail')
    args = parser.parse_args()
    host = (ROOT / 'integration/java/com/cq/popo/MultiService.java').read_text()
    pane = (ROOT / 'integration/java/com/cq/popo/PopoService.java').read_text()
    methods = '\n'.join(production_body(host, signature) for signature in (
        'private static final class WindowIdentity',
        'private static final class WindowRefresh',
        'private static final class WindowScan',
        'private static final class DisplayGeometry',
        'private DisplayGeometry readDisplayGeometry()',
        'private Rect readDisplayClientBounds(WindowMetrics metrics)',
        'private List<Rect> readDisplayCutoutBounds(WindowMetrics metrics)',
        'private PaneOcclusion liveOcclusion(',
        'boolean frameMaskCurrent(',
        'boolean pathAvoidsOcclusion(',
        'private Bitmap maskForeignPixels(',
    ))
    pane_methods = '\n'.join(production_body(pane, signature) for signature in (
        'public long generation()', 'public PaneGeometry geometry()', 'public boolean windowVisible()',
        'public int windowId()', 'String selectedPackage()', 'public boolean running()',
        'public boolean isSafePath(', 'void updateOcclusion(', 'static final class FrameRequest',
    ))
    template = (BOUNDARY / 'com/cq/popo/MultiMaskHostTest.java').read_text()
    source = template.replace('// PRODUCTION_HOST_METHODS', methods).replace('// PRODUCTION_PANE_METHODS', pane_methods)
    java = Path(shutil.which('java') or ROOT.parents[1] / 'toolchain/jdk/bin/java').resolve()
    lib = java.parent.parent / 'lib'
    env = dict(os.environ)
    env['LD_LIBRARY_PATH'] = os.pathsep.join((str(lib), str(lib / 'server'), env.get('LD_LIBRARY_PATH', '')))

    def run(label, body, expected_failure=False):
        out = OUT / label
        generated = out / 'generated/com/cq/popo/MultiMaskHostTest.java'
        generated.parent.mkdir(parents=True, exist_ok=True)
        generated.write_text(body)
        classes = out / 'classes'
        classes.mkdir(parents=True, exist_ok=True)
        sources = [generated, *sorted((BOUNDARY / 'android').rglob('*.java'))]
        sources += [ROOT / 'integration/java/com/cq/popo' / name for name in (
            'GameWindowPolicy.java', 'PaneGeometry.java', 'PaneOcclusion.java', 'WindowMetadataCache.java', 'WindowIdentityCache.java')]
        compile_result = subprocess.run([str(java), '-m', 'jdk.compiler/com.sun.tools.javac.Main', '--release', '8',
                                         '-encoding', 'UTF-8', '-d', str(classes), *map(str, sources)],
                                        env=env, text=True, capture_output=True)
        if compile_result.returncode:
            raise RuntimeError(f'{label} did not compile:\n{compile_result.stderr}')
        result = subprocess.run([str(java), '-cp', str(classes), 'com.cq.popo.MultiMaskHostTest'],
                                env=env, text=True, capture_output=True)
        (out / 'run.log').write_text(result.stdout + result.stderr)
        if expected_failure:
            if result.returncode == 0 or 'java.lang.AssertionError:' not in result.stderr:
                raise AssertionError(f'{label} did not expose the intended assertion:\n{result.stdout}{result.stderr}')
            assertion = next(line.strip() for line in result.stderr.splitlines() if 'java.lang.AssertionError:' in line)
            print(f'MUTATION KILLED {label}: {assertion}', flush=True)
        elif result.returncode:
            raise RuntimeError(result.stdout + result.stderr)
        else:
            print(result.stdout.strip(), flush=True)

    run('current', source)
    if args.mutations:
        mutations = (
            ('camera-safe-area-used-as-viewport', 'WindowInsets.Type.statusBars()|WindowInsets.Type.navigationBars()', 'WindowInsets.Type.statusBars()|WindowInsets.Type.navigationBars()|WindowInsets.Type.displayCutout()'),
            ('physical-cutout-bounds-aliased', 'bounds.add(new Rect(area))', 'bounds.add(area)'),
            ('display-insets-ignored', 'return client;', 'return full;'),
            ('native-offset-removed', 'piece.offset(-crop.left,-crop.top);', ''),
            ('exact-region-replaced-by-bounds', 'new RegionIterator(mask)', 'new RegionIterator(new Region(mask.getBounds()))'),
            ('failed-mask-bitmap-leaked', 'result.recycle();throw failure;', 'throw failure;'),
            ('metadata-age-ignored', 'windowCache.fresh(SystemClock.uptimeMillis())', 'windowCache.fresh(publishedAt)'),
            ('package-check-removed', '!selected.packageName.equals(pane.selectedPackage())||', ''),
            ('geometry-check-removed', '||!new Rect(selected.left,selected.top,selected.right,selected.bottom).equals(pane.geometry().windowBounds())', ''),
            ('frame-mask-equality-removed', 'live.sameMask(captured)', 'true'),
            ('live-path-mask-removed', 'live.allows(path)', 'true'),
            ('mask-generation-not-advanced', 'cancelFarm(true);shopScroll.interrupt();generation++;host.broker().cancel(this);', 'cancelFarm(true);shopScroll.interrupt();host.broker().cancel(this);'),
            ('mask-broker-cancel-removed', 'host.broker().cancel(this);', ''),
        )
        for label, old, new in mutations:
            run(label, replace_once(source, old, new), expected_failure=True)
        print(f'Mutation checks: {len(mutations)}/{len(mutations)} production regressions rejected', flush=True)


if __name__ == '__main__':
    main()

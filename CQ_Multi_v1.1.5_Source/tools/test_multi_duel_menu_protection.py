#!/usr/bin/env python3
"""Run passive arena protection with the production bridge and vision."""
from pathlib import Path
import argparse, os, shutil, subprocess

root = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser()
parser.add_argument('--arena', type=Path)
parser.add_argument('--merchant', type=Path)
args = parser.parse_args()
java_path = shutil.which('java')
if not java_path:
    raise SystemExit('Install JDK17+ or set JAVA_HOME.')
jdk = Path(os.environ.get('JAVA_HOME', Path(java_path).resolve().parent.parent))
java = jdk / 'bin/java'
env = dict(os.environ)
env['LD_LIBRARY_PATH'] = os.pathsep.join((str(jdk/'lib'), str(jdk/'lib/server'), env.get('LD_LIBRARY_PATH', '')))
out = root / 'build/duel-menu-protection'
out.mkdir(parents=True, exist_ok=True)
sources = [source for source in sorted((root/'integration/duel-runtime').rglob('*.java')) if source.name not in ('PopoService.java', 'DuelBridgeRuntimeTest.java')]
sources += sorted((root/'integration/duel-protection-tests').rglob('*.java'))
sources += [root/'integration/java/com/cq/popo'/name for name in ('DuelSnapshot.java', 'DuelWaitPolicy.java', 'PopoDuelBridge.java')]
helper = root/'integration/java/com/cq/popo/DuelMenuProtection.java'
if helper.exists():
    sources.append(helper)
sources += sorted((root/'duel-module/app/src/main/java/com/cq/duel/core').glob('*.java'))
sources += [root/'duel-module/app/src/main/java/com/cq/duel'/name for name in ('Config.java', 'TouchController.java')]
subprocess.run([str(java), '-m', 'jdk.compiler/com.sun.tools.javac.Main', '--release', '8', '-encoding', 'UTF-8', '-d', str(out), *map(str, sources)], cwd=root, env=env, check=True)
command = [str(java), '-cp', str(out), 'com.cq.popo.DuelMenuProtectionTest']
if args.arena:
    command.append(str(args.arena.resolve()))
if args.merchant:
    if not args.arena:
        parser.error('--merchant requires --arena')
    command.append(str(args.merchant.resolve()))
subprocess.run(command, cwd=root, env=env, check=True)

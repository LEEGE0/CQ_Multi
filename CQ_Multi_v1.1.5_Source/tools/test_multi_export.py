#!/usr/bin/env python3
"""Exercise production Activity export/lifecycle bodies and real ZIP store without Android.

The test substitutes only Android surfaces. Bitmap compression writes sentinel bytes;
actual PNG encoding and document-provider behavior require an Android device.
"""
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from build import runtime

source = (ROOT / 'integration/java/com/cq/popo/MultiActivity.java').read_text()
service = (ROOT / 'integration/java/com/cq/popo/MultiService.java').read_text()

def member(prefix, text=source):
    start = text.index(prefix)
    opened = text.index('{', start)
    depth = 1
    i = opened + 1
    mode = 'code'
    while i < len(text):
        char = text[i]
        following = text[i:i + 2]
        if mode == 'string' or mode == 'char':
            if char == '\\':
                i += 2
                continue
            if char == ('"' if mode == 'string' else "'"):
                mode = 'code'
        elif mode == 'line':
            if char == '\n':
                mode = 'code'
        elif mode == 'block':
            if following == '*/':
                mode = 'code'
                i += 2
                continue
        elif following == '//':
            mode = 'line'
            i += 2
            continue
        elif following == '/*':
            mode = 'block'
            i += 2
            continue
        elif char in ('"', "'"):
            mode = 'string' if char == '"' else 'char'
        elif char == '{':
            depth += 1
        elif char == '}':
            depth -= 1
            if depth == 0:
                return text[start:i + 1]
        i += 1
    raise AssertionError('Unclosed production member: ' + prefix)

fields = []
for field in ('SAVE_DIAGNOSTICS', 'pendingDiagnostics', 'exportingDiagnostics', 'openedGameDiagnostics', 'diagnosticLease', 'preserveOpenedGame', 'diagnosticsStarted', 'retainingDiagnosticLease'):
    found = re.search(r'^\s*private\s+[^\n;]*\b' + field + r'\b[^\n;]*;', source, re.MULTILINE)
    assert found, 'Production export field missing: ' + field
    fields.append(found.group().strip())
members = '\n'.join(member(prefix) for prefix in (
    'static final class DiagnosticExport',
    'static final class DiagnosticState',
    'protected void onCreate(',
    'public Object onRetainNonConfigurationInstance()',
    'protected void onStart(',
    'protected void onStop(',
    'private void releaseDiagnosticLease(',
    'protected void onDestroy(',
    'static String diagnosticHeader()',
    'private void saveDiagnostics()',
    'protected void onActivityResult(',
))
template = (ROOT / 'integration/multi-export-tests/com/cq/popo/MultiExportTest.java.template').read_text()
generated = template.replace('// __PRODUCTION_FIELDS__', '\n'.join(fields)).replace('// __PRODUCTION_MEMBERS__', members)
archive_field = re.search(r'^\s*private static final GameDiagnosticsArchive gameDiagnosticArchive[^\n;]*;', service, re.MULTILINE)
assert archive_field, 'Production archive owner missing'
archive_members = '\n'.join(member(prefix, service) for prefix in (
    'public static MultiDiagnostics.Snapshot gameDiagnostics()',
    'static GameDiagnosticsArchive.Lease openGameDiagnostics()',
    'static void archiveGameDiagnostics(',
))
generated = generated.replace('// __PRODUCTION_ARCHIVE_MEMBERS__', archive_field.group().strip()+'\n'+archive_members)
assert 'if(request.current())archiveGameDiagnostics(request.pane.slot,capturedAt,' in service, 'Sampled game evidence must use the leased archive for its fresh slot'
out = ROOT / 'build/multi-export-tests'
java_source = out / 'generated/com/cq/popo/MultiExportTest.java'
java_source.parent.mkdir(parents=True, exist_ok=True)
java_source.write_text(generated)
classes = out / 'classes'
classes.mkdir(parents=True, exist_ok=True)
java, env = runtime()
subprocess.run([java, '-m', 'jdk.compiler/com.sun.tools.javac.Main', '--release', '8',
                '-encoding', 'UTF-8', '-d', str(classes),
                str(ROOT / 'integration/java/com/cq/popo/MultiDiagnostics.java'),
                str(ROOT / 'integration/java/com/cq/popo/GameDiagnosticsArchive.java'), str(java_source)],
               cwd=ROOT, env=env, check=True)
subprocess.run([java, '-cp', str(classes), 'com.cq.popo.MultiExportTest'],
               cwd=ROOT, env=env, check=True)

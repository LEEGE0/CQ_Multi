#!/usr/bin/env python3
"""Run positive sold-out evidence and guarded production purchase regressions."""
from pathlib import Path
import subprocess,sys
root=Path(__file__).resolve().parents[1]
for runner in ('run.py','run_host.py'):
    subprocess.run([sys.executable,str(root/'integration/shop-availability-tests'/runner)],cwd=root,check=True)

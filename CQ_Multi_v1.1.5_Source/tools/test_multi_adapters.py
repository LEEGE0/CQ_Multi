#!/usr/bin/env python3
"""Run canonical per-pane bridge adapters and retained 2.1.7 behavior regressions."""
from pathlib import Path
import subprocess,sys
root=Path(__file__).resolve().parents[1]
subprocess.run([sys.executable,str(root/'integration/multi-adapter-tests/run.py')],cwd=root,check=True)

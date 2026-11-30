#!/usr/bin/env python3
"""Execute the adapter regression against the unchanged original APK farm bytecode."""
from pathlib import Path
import subprocess,sys
root=Path(__file__).resolve().parents[1]
subprocess.run([sys.executable,root/'integration/shop-viewport-tests/run.py'],cwd=root,check=True)

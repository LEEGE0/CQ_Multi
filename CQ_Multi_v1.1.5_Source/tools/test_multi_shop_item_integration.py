#!/usr/bin/env python3
"""Exercise shop foreground matching through the production adapter and original core."""
from pathlib import Path
import subprocess,sys
root=Path(__file__).resolve().parents[1]
subprocess.run([sys.executable,root/'integration/shop-item-integration-tests/run.py'],cwd=root,check=True)

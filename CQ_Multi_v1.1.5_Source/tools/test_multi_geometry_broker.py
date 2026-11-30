#!/usr/bin/env python3
"""Entry point used by the multi build's shared behavioral verification."""
from pathlib import Path
import runpy
runpy.run_path(str(Path(__file__).resolve().parents[1]/'integration/multi-runtime/run.py'),run_name='__main__')

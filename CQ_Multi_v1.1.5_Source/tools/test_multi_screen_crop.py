#!/usr/bin/env python3
"""Portable real-screenshot crop regression; Python standard library + JDK only."""
from pathlib import Path
import runpy
runpy.run_path(str(Path(__file__).resolve().parents[1]/'integration/multi-screen-crop-tests/run.py'),run_name='__main__')

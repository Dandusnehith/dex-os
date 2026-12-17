"""Render a seamless, eased light sweep into Plymouth's existing frame set."""
from math import cos, pi
from pathlib import Path
import subprocess
import sys

frames = sorted(Path(sys.argv[1]).glob("throbber-*.png"))
if len(frames) < 2:
    raise SystemExit("Missing Plymouth spinner frames")
for index, path in enumerate(frames):
    x = 67 * (1 - cos(2 * pi * index / len(frames)))
    svg = f"""<svg xmlns="http://www.w3.org/2000/svg" width="180" height="4">
    <rect width="180" height="4" rx="2" fill="#293952"/>
    <rect x="{x:.2f}" width="46" height="4" rx="2" fill="#83cff7"/>
    </svg>"""
    subprocess.run(["rsvg-convert", "-o", path], input=svg.encode(), check=True)

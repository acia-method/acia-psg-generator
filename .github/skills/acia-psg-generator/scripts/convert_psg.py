#!/usr/bin/env python3
# =============================================================
# convert_psg.py
# PURPOSE (for AI): This script re-encodes the PSG output file
#   to UTF-8 without BOM and normalizes all line endings to LF.
#   It is called automatically by the PSG generation skill after
#   writing CLAUDE.md / AGENTS.md / copilot-instructions.md so
#   that the resulting file is always in a consistent encoding
#   regardless of what encoding the AI writing tool used.
# Usage: python3 convert_psg.py "<output file path>"
# =============================================================
import sys
import pathlib

if len(sys.argv) < 2:
    print("Usage: python3 convert_psg.py <output_path>", file=sys.stderr)
    sys.exit(1)

p = pathlib.Path(sys.argv[1])
text = p.read_text(encoding='utf-8-sig').replace('\r\n', '\n').replace('\r', '\n')
with open(p, 'w', encoding='utf-8', newline='') as f:
    f.write(text)

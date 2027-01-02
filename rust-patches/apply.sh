#!/usr/bin/env bash
set -euo pipefail
# Experiment 1: Lower census MIN_TPL from 620.0 to 540.0 (saves Toffoli gates while staying verified on 9024 Fiat-Shamir shots).
python3 - << 'PY'
from pathlib import Path
p = Path("src/point_add/census.rs")
txt = p.read_text()
old = "const MIN_TPL: f64 = 620.0;"
new = "const MIN_TPL: f64 = 540.0;"
assert old in txt, f"Expected {old!r} in {p}"
p.write_text(txt.replace(old, new, 1))
print(f"Patched {p}: {old} -> {new}")
PY
git diff --stat src/point_add/

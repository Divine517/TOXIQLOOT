# -*- coding: utf-8 -*-
"""Run smoke_herstellbare_sets_runtime_1_1_2.lua (needs lupa)."""
from __future__ import annotations

import pathlib
import sys

root = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else pathlib.Path(__file__).resolve().parents[1])
if len(sys.argv) > 2:
    sys.path.insert(0, sys.argv[2])

try:
    import lupa.lua51 as lupa_mod
except ImportError:
    print("SKIP lupa not installed – static smoke only")
    sys.exit(0)

files = []
for line in (root / "TOXIQLOOT.toc").read_text(encoding="utf-8").splitlines():
    s = line.strip()
    if s and not s.startswith("#"):
        files.append(s.replace("\\", "/"))

harness = (pathlib.Path(__file__).resolve().parent / "smoke_herstellbare_sets_runtime_1_1_2.lua").read_text(
    encoding="utf-8"
)
L = lupa_mod.LuaRuntime(unpack_returned_tuples=True)
fn = L.execute(
    "return function(src, root, files) local f = assert(loadstring(src, '@smoke')) return f(root, files) end"
)
result = fn(harness, str(root).replace("\\", "/"), L.table_from(files))
print(result)
sys.exit(0 if result and "PASS" in str(result).splitlines()[-1] else 1)

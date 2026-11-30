# -*- coding: utf-8 -*-
"""Run smoke_profession_specs_effects_v2_2026_11_26.lua against both TOCs (needs lupa)."""
from __future__ import annotations

import pathlib
import sys

root = pathlib.Path(__file__).resolve().parents[1]

try:
    import lupa.lua51 as lupa_mod
except ImportError:
    print("SKIP lupa not installed")
    sys.exit(0)

harness = (pathlib.Path(__file__).resolve().parent / "smoke_profession_specs_effects_v2_2026_11_26.lua").read_text(
    encoding="utf-8"
)
rc = 0
for toc in ("TOXIQLOOT.toc", "TOXIQLOOT_Forever.toc"):
    files = []
    for line in (root / toc).read_text(encoding="utf-8").splitlines():
        s = line.strip()
        if s and not s.startswith("#"):
            files.append(s.replace("\\", "/"))
    L = lupa_mod.LuaRuntime(unpack_returned_tuples=True)
    fn = L.execute(
        "return function(src, root, files) local f = assert(loadstring(src, '@smoke')) return f(root, files) end"
    )
    result = str(fn(harness, str(root).replace("\\", "/"), L.table_from(files)))
    print(f"=== {toc}")
    print(result)
    if "PASS" not in result.splitlines()[-1]:
        rc = 1
sys.exit(rc)

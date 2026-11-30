# -*- coding: utf-8 -*-
"""Run smoke_craftablesets_variant_a_2026_11_26.lua against both TOCs (needs lupa).

Optional: --qa <path> writes the per-profession QA JSON (from the Forever TOC run).
"""
from __future__ import annotations

import json
import pathlib
import sys

root = pathlib.Path(__file__).resolve().parents[1]
qa_path = None
if "--qa" in sys.argv:
    qa_path = pathlib.Path(sys.argv[sys.argv.index("--qa") + 1])

try:
    import lupa.lua51 as lupa_mod
except ImportError:
    print("SKIP lupa not installed")
    sys.exit(0)

harness = (pathlib.Path(__file__).resolve().parent / "smoke_craftablesets_variant_a_2026_11_26.lua").read_text(
    encoding="utf-8"
)
rc = 0
qa = {}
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
    lines = result.splitlines()
    passed = bool(lines) and "PASS" in lines[-1]
    if not passed:
        rc = 1
    for ln in lines:
        if ln.startswith("QAJSON "):
            data = json.loads(ln[len("QAJSON "):])
            data["smoke"] = "PASS" if passed else "FAIL"
            qa[toc] = data

if qa_path:
    qa_path.write_text(
        json.dumps(
            {
                "date": "2026-11-26",
                "change": "CraftableSets UX Variante A – Hauptkategorie craftablesets",
                "smoke": "tools/smoke_craftablesets_variant_a_2026_11_26.py",
                "results": qa,
            },
            ensure_ascii=False,
            indent=2,
        )
        + "\n",
        encoding="utf-8",
    )
    print(f"QA written: {qa_path}")
sys.exit(rc)

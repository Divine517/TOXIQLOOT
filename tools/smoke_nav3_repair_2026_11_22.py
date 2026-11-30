"""Run tools/smoke_nav3_repair_2026_11_22.lua against the addon (needs `lupa`).
Usage: py tools/smoke_nav3_repair_2026_11_22.py [addon_root] [lupa_dir]
"""
import pathlib
import sys

root = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else pathlib.Path(__file__).resolve().parents[1])
if len(sys.argv) > 2:
    sys.path.insert(0, sys.argv[2])
import lupa.lua51 as lupa_mod  # noqa: E402

files = []
for line in (root / "TOXIQLOOT.toc").read_text(encoding="utf-8").splitlines():
    s = line.strip()
    if s and not s.startswith("#"):
        files.append(s.replace("\\", "/"))

harness = (pathlib.Path(__file__).resolve().parent / "smoke_nav3_repair_2026_11_22.lua").read_text(encoding="utf-8")
L = lupa_mod.LuaRuntime(unpack_returned_tuples=True)
fn = L.execute("return function(src, root, files) local f = assert(loadstring(src, '@smoke')) return f(root, files) end")
print(fn(harness, str(root).replace("\\", "/"), L.table_from(files)))

"""Create *_spyglass_v3fix.lua copies of Data/Dungeons/*_spyglass_v3.lua with the
invalid Lua `",,` (double field separator after npcNote) reduced to `",`.
Content is otherwise byte-identical. Originals are left untouched.
Also repoints Data\\Dungeons\\*_spyglass_v3.lua lines in both TOCs.
"""
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parents[1]
DUNGEONS = ROOT / "Data" / "Dungeons"
PAT = re.compile(rb'(npcNote = "[^"\r\n]*"),,(\s*\r?\n)')

total = 0
for src in sorted(DUNGEONS.glob("*_spyglass_v3.lua")):
    data = src.read_bytes()
    fixed, n = PAT.subn(rb"\1,\2", data)
    dst = src.with_name(src.name.replace("_spyglass_v3.lua", "_spyglass_v3fix.lua"))
    if dst.exists():
        raise SystemExit(f"refusing to overwrite {dst.name}")
    dst.write_bytes(fixed)
    total += n
    print(f"{src.name} -> {dst.name}: {n} fixes")

for toc_name in ("TOXIQLOOT.toc", "TOXIQLOOT_Forever.toc"):
    toc = ROOT / toc_name
    raw = toc.read_bytes()
    new = re.sub(rb"(Data\\Dungeons\\[^\r\n]*)_spyglass_v3\.lua", rb"\1_spyglass_v3fix.lua", raw)
    if new != raw:
        toc.write_bytes(new)
        print(f"{toc_name}: repointed")
print("total fixes:", total)

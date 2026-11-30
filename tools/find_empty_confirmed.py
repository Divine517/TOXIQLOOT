# Find confirmed entries with zero itemIds
import re
import pathlib

root = pathlib.Path(__file__).resolve().parents[1] / "Data"
for p in sorted(root.rglob("*.lua")):
    if p.name == "Catalog.lua":
        continue
    text = p.read_text(encoding="utf-8", errors="replace")
    for m in re.finditer(r"R:Add\(\{(.*?)\}\)", text, re.S):
        block = m.group(1)
        status = re.search(r'status\s*=\s*"([^"]+)"', block)
        name = re.search(r'name\s*=\s*"([^"]+)"', block)
        eid = re.search(r'id\s*=\s*"([^"]+)"', block)
        if not status or status.group(1) != "confirmed":
            continue
        if "itemId" not in block:
            print(f"{p.relative_to(root.parent)} | {eid.group(1) if eid else '?'} | {name.group(1) if name else '?'}")

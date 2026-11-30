import pathlib
import re

root = pathlib.Path(__file__).resolve().parents[1] / "Data"
counts = {"confirmed": 0, "incomplete": 0, "unconfirmed": 0}
for p in root.rglob("*.lua"):
    if p.name == "Catalog.lua":
        continue
    s = p.read_text(encoding="utf-8", errors="replace")
    for k in counts:
        counts[k] += len(re.findall(rf'status = "{k}"', s))
print(counts)

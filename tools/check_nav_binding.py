"""Static check: category IDs in Data match Nav CATEGORY_ORDER (excl. favourites/search)."""
import re
from pathlib import Path
from collections import defaultdict

root = Path(__file__).resolve().parents[1]
nav = (root / "Services" / "Nav.lua").read_text(encoding="utf-8")
order = re.search(r"CATEGORY_ORDER\s*=\s*\{([^}]+)\}", nav, re.S)
cats_ui = re.findall(r'"([^"]+)"', order.group(1))
nav_cats = set(cats_ui) - {"favourites", "search", "settings"}

by_cat = defaultdict(list)
unknown = []
for p in (root / "Data").rglob("*.lua"):
    if p.name == "Catalog.lua":
        continue
    t = p.read_text(encoding="utf-8", errors="replace")
    m = re.search(r"R:Add\(\{(.*?)\}\s*\)", t, re.S)
    if not m:
        print("NO_ADD", p)
        continue
    b = m.group(1)
    eid = re.search(r'id\s*=\s*"([^"]+)"', b).group(1)
    cat = re.search(r'category\s*=\s*"([^"]+)"', b).group(1)
    items = len(re.findall(r"itemId\s*=\s*\d+", b))
    by_cat[cat].append((eid, items))
    if cat not in nav_cats:
        unknown.append((eid, cat))

print("UI cats:", sorted(nav_cats))
print("Data cats:", {k: len(v) for k, v in sorted(by_cat.items())})
print("Unknown cats:", unknown)
for cat in sorted(nav_cats):
    lst = by_cat.get(cat, [])
    filled = sum(1 for _, n in lst if n > 0)
    print(f"  {cat}: entries={len(lst)} filled={filled} first_items={lst[0][1] if lst else '-'}")

# simulate CollectEntryItems for first dungeon
if by_cat.get("dungeons"):
    eid, n = by_cat["dungeons"][0]
    print(f"sample dungeon {eid} itemIds={n}")

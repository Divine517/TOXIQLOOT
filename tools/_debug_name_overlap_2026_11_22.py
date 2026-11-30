import json
import re
from collections import Counter
from pathlib import Path

rates = json.loads(
    Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\tools\_cache_everloot_2026_11_22\rates.json").read_text(
        encoding="utf-8"
    )
)["rates"]
names = Counter((r.get("sourceName") or "") for r in rates if r.get("sourceName"))
print("named rates", sum(names.values()), "unique", len(names))
print("top", names.most_common(30))

t = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\Data\Dungeons\TheDeadmines_complete.lua").read_text(
    encoding="utf-8"
)
gs = re.findall(r'name = "([^"]+)"', t)
print("TX", gs)


def norm(s: str) -> str:
    s = re.sub(r"(?<=[a-z])(?=[A-Z])", " ", s)
    s = s.lower().replace("'", "").replace("-", " ").replace(":", " ").replace("_", " ")
    for w in ("the ", "lord ", "lady "):
        s = s.replace(w, " ")
    while "  " in s:
        s = s.replace("  ", " ")
    return s.strip()


# all TX dungeon group names
toc = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\TOXIQLOOT.toc").read_text(encoding="utf-8")
all_g = []
for folder in ("Dungeons", "Raids"):
    for f in Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\Data" , folder).glob("*.lua"):
        rel = f"Data\\{folder}\\{f.name}"
        if rel not in toc:
            continue
        text = f.read_text(encoding="utf-8", errors="replace")
        for m in re.finditer(
            r'id\s*=\s*"([^"]+)",\s*\n\s*name\s*=\s*"([^"]+)",(?:\s*\n\s*status\s*=\s*"[^"]+",)?\s*\n\s*items\s*=\s*\{([\s\S]*?)\n\s*\},',
            text,
        ):
            items = re.findall(r"itemId\s*=\s*(\d+)", m.group(3))
            if items:
                all_g.append(m.group(2))

txn = {norm(x) for x in all_g}
evn = {norm(n) for n in names if n}
print("TX groups", len(all_g), "ever names", len(evn), "intersect", len(txn & evn))
print("sample intersect", sorted(txn & evn)[:50])

# item-only approach: for each TX group, find npc that drops the most of its items
by_item = {}
for r in rates:
    npc = r.get("sourceNpcId") or r.get("sourceObjectId")
    if not npc:
        continue
    iid = int(r["itemId"])
    by_item.setdefault(iid, []).append(
        {
            "npcId": int(npc),
            "name": r.get("sourceName") or "",
            "kills": int(r.get("kills") or 0),
            "rate": float(r["rate"]),
        }
    )

# VanCleef items
for iid in (5191, 5193, 5202, 10399):
    print("item", iid, by_item.get(iid, [])[:3])

import re
from collections import Counter
from pathlib import Path

TX = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
toc = (TX / "TOXIQLOOT.toc").read_text(encoding="utf-8")
print("deadmines in toc", "TheDeadmines_complete.lua" in toc)
dr_text = (TX / "Data" / "DropRates.lua").read_text(encoding="utf-8")
dr = {}
for m in re.finditer(r"D\[(\d+)\]\s*=\s*\{([^}]*)\}", dr_text):
    item = int(m.group(1))
    rows = [(int(n), float(r)) for n, r in re.findall(r"\{\s*(\d+)\s*,\s*([0-9.]+)\s*\}", m.group(2))]
    if rows:
        dr[item] = rows
print("droprate items", len(dr), "has 5191", 5191 in dr, dr.get(5191))

f = TX / "Data" / "Dungeons" / "TheDeadmines_complete.lua"
text = f.read_text(encoding="utf-8")
for gm in re.finditer(
    r'id\s*=\s*"([^"]+)",\s*\n\s*name\s*=\s*"([^"]+)",(?:\s*\n\s*status\s*=\s*"[^"]+",)?\s*\n\s*items\s*=\s*\{([\s\S]*?)\n\s*\},',
    text,
):
    items = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", gm.group(3))]
    votes = Counter()
    for iid in items:
        for npc, _ in dr.get(iid, []):
            votes[npc] += 1
    print(gm.group(2), "items", len(items), "votes", votes.most_common(3), "inDR", sum(1 for i in items if i in dr))

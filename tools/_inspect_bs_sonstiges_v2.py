# -*- coding: utf-8 -*-
import re, csv
from pathlib import Path
ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
text = (ROOT / "Data/Crafting/Blacksmithing_complete_v2.lua").read_text(encoding="utf-8")
m = re.search(r'id = "sonstiges"[\s\S]*?items = \{([\s\S]*?)\n\s*\},', text)
spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", m.group(1))]
names = {}
with open(ROOT / "tools/cache/wago/SpellName_1.60.1.71037.csv", encoding="utf-8", newline="") as f:
    for r in csv.DictReader(f):
        try:
            names[int(r["ID"])] = r.get("Name_lang") or ""
        except Exception:
            pass
pdb = {}
for path in [ROOT / "Data/ProfessionDB.lua", ROOT / "Data/ProfessionDB_Forever.lua"]:
    for mm in re.finditer(r"\[(\d+)\]\s*=\s*\{[^}]*?itemId\s*=\s*(\d+)", path.read_text(encoding="utf-8")):
        pdb[int(mm.group(1))] = int(mm.group(2))
item = {}
with open(ROOT / "tools/cache/wago/Item_1.60.1.70790.csv", encoding="utf-8", newline="") as f:
    for r in csv.DictReader(f):
        try:
            item[int(r["ID"])] = (int(r["ClassID"]), int(r["SubclassID"]), int(r["InventoryType"]))
        except Exception:
            pass
print("count", len(spells))
for sid in spells:
    iid = pdb.get(sid, 0)
    meta = item.get(iid, (None, None, None))
    print(f"{sid}\t{iid}\t{meta}\t{names.get(sid, '')[:70]}")

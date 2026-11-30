import re, csv
from pathlib import Path
ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
text = (ROOT / "Data/Crafting/Alchemy_complete_v3.lua").read_text(encoding="utf-8")
m = re.search(r'id = "sonstiges"[\s\S]*?items = \{([\s\S]*?)\n\s*\},', text)
spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", m.group(1))] if m else []
names = {}
for fn in ("SpellName_1.60.1.71037.csv", "SpellName_1.60.1.71037_deDE.csv"):
    with open(ROOT / "tools/cache/wago" / fn, encoding="utf-8", newline="") as f:
        for r in csv.DictReader(f):
            try:
                names[int(r["ID"])] = r.get("Name_lang") or names.get(int(r["ID"]), "")
            except Exception:
                pass
print("count", len(spells))
for sid in spells:
    print(sid, names.get(sid, "?"))

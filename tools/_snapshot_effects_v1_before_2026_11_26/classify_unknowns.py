import csv, re, sys, collections
from pathlib import Path
sys.path.insert(0, r"C:\Users\Divin\WoW Addon\TOXIQLOOT\tools")
from audit_profession_effects_catchall_v1_2026_11_26 import parse_effects
ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
SG = ROOT / "tools/_external_data_2026-11-22/WoW-Spyglass/Spyglass/db/generated/recipes"
sg = {}
for p in SG.glob("*.lua"):
    for m in re.finditer(r"\[(\d+)\]\s*=\s*\{\s*(\d+)\s*,\s*(\d+)\s*,\s*\d+\s*,\s*\d+\s*,\s*\d+\s*,\s*\d+\s*,\s*\d+\s*,\s*(\d+)", p.read_text(encoding="utf-8")):
        sg[int(m.group(1))] = (p.stem, int(m.group(2)), int(m.group(4)))
sla = collections.defaultdict(set)
for r in csv.DictReader(open(ROOT / "tools/cache/wago/SkillLineAbility_1.60.1.71037.csv", encoding="utf-8")):
    sla[int(r["Spell"])].add(int(r["SkillLine"]))
names = {int(r["ID"]): r["Name_lang"] for r in csv.DictReader(open(ROOT / "tools/cache/wago/SpellName_1.60.1.71037.csv", encoding="utf-8"))}
for p in sorted((ROOT / "tools/_tmp_effects_before_2026_11_26").glob("*_effects_v1.lua")):
    prof = p.name.split("_")[0]
    for g in parse_effects(p):
        if g["id"] != "unbekannt_wirkung":
            continue
        c = collections.Counter()
        for s in g["spells"]:
            key = ("SG:" + sg[s][0]) if s in sg else ("SLA:" + ",".join(map(str, sorted(sla.get(s, [])))) or "SLA:none")
            c[key] += 1
        print(prof, len(g["spells"]), dict(c))
        if "-v" in sys.argv:
            for s in g["spells"]:
                print("   ", s, names.get(s), sg.get(s), sorted(sla.get(s, [])))

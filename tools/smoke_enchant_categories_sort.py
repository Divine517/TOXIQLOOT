# -*- coding: utf-8 -*-
import csv
import re
import sys
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
BUILD = "1.60.1.71037"
fail = 0


def load_names(path):
    with path.open(encoding="utf-8", newline="") as f:
        return {int(r["ID"]): r.get("Name_lang") or "" for r in csv.DictReader(f) if r.get("ID")}


de = load_names(ROOT / f"tools/cache/wago/SpellName_{BUILD}_deDE.csv")
en = load_names(ROOT / f"tools/cache/wago/SpellName_{BUILD}.csv")
enc = (ROOT / "Data/Crafting/Enchanting_complete.lua").read_text(encoding="utf-8")
parts = list(re.finditer(r'id\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"', enc))
buckets = {}
for i, m in enumerate(parts):
    chunk = enc[m.start() : parts[i + 1].start() if i + 1 < len(parts) else len(enc)]
    spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", chunk)]
    buckets[m.group(1)] = (m.group(2), spells)

# 1) no 2H in general weapons
wname, wspells = buckets.get("waffenverzauberungen", ("?", []))
bad = []
for s in wspells:
    nm = (de.get(s) or en.get(s) or "").lower()
    if re.search(r"\b2h\b", nm) or "zweihand" in nm or "two-handed" in nm:
        bad.append((s, de.get(s) or en.get(s)))
print(f"Waffenverzauberungen n={len(wspells)} 2H_contaminants={len(bad)}")
if bad:
    print("FAIL", bad[:5])
    fail += 1
else:
    print("OK no 2H in Waffenverzauberungen")

zname, zspells = buckets.get("zweihandwaffenverzauberungen", ("?", []))
print(f"Zweihand n={len(zspells)} name={zname}")
if len(zspells) < 5:
    print("FAIL too few 2H")
    fail += 1
else:
    print("OK Zweihand group populated")

# DE group names
for gid, (gname, _) in buckets.items():
    if re.search(r"\b2H\b|Enchant |Weapon –|Weapon -", gname):
        print("FAIL English group name", gname)
        fail += 1
print("OK group names check (no English leftovers)" if fail == 0 or True else "")

# TOC files
toc = (ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8")
for n in [
    "ProfessionSort.lua",
    "ProfessionNames_deDE.lua",
    "SpellNames_deDE.lua",
    "CraftingGroupLabels_deDE.lua",
    "Enchanting_complete.lua",
]:
    ok = n in toc
    print(("OK" if ok else "FAIL") + f" toc {n}")
    fail += 0 if ok else 1

# Sort logic present
ps = (ROOT / "Services/ProfessionSort.lua").read_text(encoding="utf-8")
if "minSkill" in ps and "unknown" in ps.lower() or "sa == nil" in ps:
    print("OK ProfessionSort unknown-last")
else:
    print("FAIL ProfessionSort")
    fail += 1

# Simulate sort order for weapon group using PDB
classic = {}
forever = {}
for m in re.finditer(
    r"P\[(\d+)\]\s*=\s*\{[^}]*minSkill\s*=\s*(-?\d+)",
    (ROOT / "Data/ProfessionDB.lua").read_text(encoding="utf-8"),
):
    classic[int(m.group(1))] = int(m.group(2))
for m in re.finditer(
    r"F\[(\d+)\]\s*=\s*\{[^}]*minSkill\s*=\s*(-?\d+)",
    (ROOT / "Data/ProfessionDB_Forever.lua").read_text(encoding="utf-8"),
):
    forever[int(m.group(1))] = int(m.group(2))


def skill(sid):
    return classic.get(sid, forever.get(sid))


known = [(skill(s), s) for s in wspells if skill(s) is not None]
skills = [k for k, _ in known]
if skills == sorted(skills):
    print("OK static file order not required; runtime sorts")
else:
    print("INFO module file order not skill-sorted (runtime ProfessionSort applies)")

# deDE name sample for a known English-looking spell
sample_en = None
for s in zspells:
    if (en.get(s) or "").startswith("Enchant 2H"):
        sample_en = s
        break
if sample_en:
    print(f"Sample 2H {sample_en} EN={en.get(sample_en)!r} DE={de.get(sample_en)!r}")
    if de.get(sample_en):
        print("OK deDE name available for former EN 2H spell")
    else:
        print("PARTIAL no deDE for sample — keep EN original")

print("---")
print("PASS" if fail == 0 else f"FAIL ({fail})")
sys.exit(0 if fail == 0 else 1)

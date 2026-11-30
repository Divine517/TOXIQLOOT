"""Audit Data/Crafting/*_effects_v1.lua: catch-all counts, cross-profession duplicates,
and placement of the 6 LW fix spells. Read-only.

Usage: python tools/audit_profession_effects_catchall_v1_2026_11_26.py [--json OUT]
"""
from __future__ import annotations

import json
import re
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
CRAFT = ROOT / "Data" / "Crafting"
LW6 = (16650, 16661, 16728, 16746, 23628, 23629)
CATCHALL_IDS = {"unbekannt_wirkung", "weitere_rezepte"}
SLA_CSV = ROOT / "tools" / "cache" / "wago" / "SkillLineAbility_1.60.1.71037.csv"
PROF_SKILL = {
    "Alchemy": 171, "Blacksmithing": 164, "Cooking": 185, "Enchanting": 333, "Engineering": 202,
    "FirstAid": 129, "Fishing": 356, "Herbalism": 182, "Leatherworking": 165, "Mining": 186,
    "RoguePoisons": 40, "Skinning": 393, "Tailoring": 197,
}


def sla_skills() -> dict[int, set[int]]:
    import csv
    out: dict[int, set[int]] = defaultdict(set)
    with SLA_CSV.open(encoding="utf-8", newline="") as f:
        for r in csv.DictReader(f):
            out[int(r["Spell"])].add(int(r["SkillLine"]))
    return out


def parse_effects(path: Path) -> list[dict]:
    text = path.read_text(encoding="utf-8")
    groups = []
    for block in re.split(r"\n    \{\n", text)[1:]:
        gid = re.search(r'id = "([^"]+)"', block)
        cid = re.search(r"spyglassCategoryId = (\d+)", block)
        en = re.search(r'effectLabelEn = "([^"]*)"', block)
        spells = [int(x) for x in re.findall(r"spellId = (\d+)", block)]
        groups.append(
            {
                "id": gid.group(1) if gid else "?",
                "cid": int(cid.group(1)) if cid else None,
                "en": en.group(1) if en else "",
                "spells": spells,
            }
        )
    return groups


def is_catchall(g: dict) -> bool:
    if g["id"] in CATCHALL_IDS:
        return True
    return "UNCATEGORIZED" in g["en"]


def audit() -> dict:
    out = {"professions": {}, "lw6": {}, "cross_prof_duplicates": 0}
    where: dict[int, list[str]] = defaultdict(list)
    all_spells: set[int] = set()
    for p in sorted(CRAFT.glob("*_effects_v1.lua")):
        prof = p.name.replace("_effects_v1.lua", "")
        groups = parse_effects(p)
        catch = {g["id"]: len(g["spells"]) for g in groups if is_catchall(g)}
        spells = set()
        for g in groups:
            for s in g["spells"]:
                spells.add(s)
                where[s].append(f"{prof}/{g['id']}")
        all_spells |= spells
        out["professions"][prof] = {
            "groups": len(groups),
            "spells_unique": len(spells),
            "rows": sum(len(g["spells"]) for g in groups),
            "catchall": catch,
            "catchall_total": sum(catch.values()),
        }
    dups = {s: locs for s, locs in where.items() if len({l.split("/")[0] for l in locs}) > 1}
    sla = sla_skills()
    unbacked = {
        s: locs for s, locs in dups.items()
        if not {PROF_SKILL.get(l.split("/")[0]) for l in locs} <= sla.get(s, set())
    }
    out["cross_prof_duplicates"] = len(dups)
    out["cross_prof_duplicates_not_sla_backed"] = len(unbacked)
    out["cross_prof_duplicates_sample"] = {str(k): v for k, v in list(sorted(dups.items()))[:25]}
    out["all_spells"] = len(all_spells)
    for s in LW6:
        out["lw6"][str(s)] = where.get(s, [])
    return out


def main() -> int:
    rep = audit()
    for prof, v in rep["professions"].items():
        print(f"{prof:15s} groups={v['groups']:3d} spells={v['spells_unique']:4d} catchall={v['catchall']}")
    print("all unique spells:", rep["all_spells"])
    print("cross-prof duplicates:", rep["cross_prof_duplicates"],
          "| not backed by SkillLineAbility:", rep["cross_prof_duplicates_not_sla_backed"])
    for s, locs in rep["lw6"].items():
        print("LW6", s, locs)
    if "--json" in sys.argv:
        Path(sys.argv[sys.argv.index("--json") + 1]).write_text(
            json.dumps(rep, indent=2, ensure_ascii=False), encoding="utf-8"
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

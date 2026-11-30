# -*- coding: utf-8 -*-
"""Offline data audit snapshot for 1.1.2 Gesamtabgleich (no silent Classic fill)."""
from __future__ import annotations

import json
import re
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
OUT = ROOT / "docs" / "_data_audit_abgleich_2026_11_26.json"

# Forever Talent /professions/ card counts (browser 2026-11-26, build 70753)
TALENT_COUNTS = {
    "Alchemy": 196,
    "Blacksmithing": 512,  # entries incl. specs
    "Enchanting": 263,
    "Engineering": 282,
    "Herbalism": 13,
    "Leatherworking": 596,
    "Mining": 29,
    "Skinning": 8,
    "Tailoring": 471,
    "Cooking": 132,
    "FirstAid": 32,
    "Fishing": 9,
    # Rogue Poisons: not listed on Talent (12 skill lines only)
}


def parse_effects():
    craft = ROOT / "Data" / "Crafting"
    by_prof = {}
    sod = Counter()
    unbekannt = Counter()
    for p in craft.glob("*_effects_v1.lua"):
        t = p.read_text(encoding="utf-8")
        prof = p.name.replace("_effects_v1.lua", "")
        spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", t)]
        by_prof[prof] = {"spell_rows": len(spells), "unique": len(set(spells))}
        for m in re.finditer(r'name\s*=\s*"([^"]+)"', t):
            n = m.group(1)
            if "Saison der Entdeckungen" in n or "SEASON OF DISCOVERY" in n.upper():
                # count spells in following block roughly via next occurrence — use group items near name
                sod[prof] += 1  # group count
            if "unbekannt" in n.lower():
                unbekannt[prof] += 1
    return by_prof, dict(sod), dict(unbekannt)


def forever_has(sids):
    t = (ROOT / "Data" / "ProfessionDB_Forever.lua").read_text(encoding="utf-8")
    return {s: (f"F[{s}]" in t) for s in sids}


def classic_has(sids):
    t = (ROOT / "Data" / "ProfessionDB.lua").read_text(encoding="utf-8")
    return {s: (f"P[{s}]" in t) for s in sids}


def catalog_counts():
    # crude from Registry-like files
    cats = defaultdict(lambda: {"entries": 0, "item_or_spell_rows": 0})
    data = ROOT / "Data"
    mapping = {
        "dungeons": data / "Dungeons",
        "raids": data / "Raids",
        "factions": data / "Factions",
        "pvp": data / "PvP",
        "collections": data / "Collections",
        "world": data / "World",
    }
    # only TOC-loaded hard to know; count file presence
    for cat, folder in mapping.items():
        if not folder.exists():
            continue
        luas = list(folder.glob("*.lua"))
        cats[cat]["files_on_disk"] = len(luas)
    return dict(cats)


def main():
    by_prof, sod_groups, unk_groups = parse_effects()
    special = [461692, 1294289, 16650, 16728, 818]
    report = {
        "sources_noted": {
            "A1": "Wowhead Forever EN+DE (pflicht)",
            "A2": "Wago ProfessionDB_Forever build 1.60.1.71037",
            "B14": "wowforevertalent.com build 1.60.1.70753 — Vergleich only",
        },
        "effects_by_profession": by_prof,
        "effects_total_rows": sum(v["spell_rows"] for v in by_prof.values()),
        "talent_card_counts_70753": TALENT_COUNTS,
        "compare_notes": [
            "Talent BS 512 entries vs TOXIQLOOT BS effects 506 recipes (specs separate in ProfessionSpecs).",
            "Talent LW 596 vs TOXIQLOOT LW 593 recipes + 3 specs elsewhere.",
            "Talent has no Rogue Poisons; TOXIQLOOT RoguePoisons_effects_v1 separate.",
            "Build skew 70753 vs 71037: do not overwrite 71037 with Talent.",
        ],
        "sod_named_groups_per_file": sod_groups,
        "unbekannt_named_groups_per_file": unk_groups,
        "special_spells": {
            "in_forever": forever_has(special),
            "in_classic": classic_has(special),
        },
        "craftablesets_variant_a": json.loads(
            (ROOT / "docs" / "_qa_craftablesets_variant_a_2026_11_26.json").read_text(encoding="utf-8")
        )
        if (ROOT / "docs" / "_qa_craftablesets_variant_a_2026_11_26.json").exists()
        else None,
        "open_partial": [
            "SoD-labeled TradeSkillCategory groups remain (client name); Forever relevance PARTIAL",
            "spell 1294289: no SLA in 71037 — classic-only / UNKNOWN mats path",
            "spell 461692: dual LW+Tailoring in Wago — kept both (documented)",
            "minSkill=1 display mitigated via yellow band in ProfessionSkillText",
            "Ingame acceptance open",
        ],
        "disk_category_files": catalog_counts(),
    }
    OUT.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    print(json.dumps(report, indent=2, ensure_ascii=False)[:4000])
    print("WROTE", OUT)


if __name__ == "__main__":
    main()

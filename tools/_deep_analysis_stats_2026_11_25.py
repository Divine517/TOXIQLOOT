# -*- coding: utf-8 -*-
"""Local stats for deep analysis report – no product changes."""
from __future__ import annotations

import json
import re
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "docs" / "_deep_analysis_stats_20261125.json"


def main() -> None:
    toc = (ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8", errors="replace").splitlines()
    loaded = [
        l.strip().replace("\\", "/")
        for l in toc
        if l.strip() and not l.strip().startswith("#") and not l.strip().startswith("##")
    ]

    catch: dict[str, int] = {}
    effects_rows = 0
    for p in sorted((ROOT / "Data/Crafting").glob("*_effects_v1.lua")):
        t = p.read_text(encoding="utf-8", errors="replace")
        effects_rows += len(re.findall(r"spellId\s*=\s*\d+", t))
        for label, pat in (
            (
                "unbekannt",
                r'id\s*=\s*"unbekannt_wirkung".*?items\s*=\s*\{(.*?)\}\s*,?\s*\},',
            ),
            (
                "weitere",
                r'name\s*=\s*"Weitere Rezepte[^"]*".*?items\s*=\s*\{(.*?)\}\s*,?\s*\},',
            ),
        ):
            m = re.search(pat, t, re.S)
            catch[f"{p.stem}::{label}"] = (
                len(re.findall(r"spellId", m.group(1))) if m else 0
            )

    el = (ROOT / "Data/LootSources_Everloot.lua").read_text(encoding="utf-8", errors="replace")
    cs = (ROOT / "Data/Crafting/CraftableSets_v1.lua").read_text(
        encoding="utf-8", errors="replace"
    )
    cm = re.search(r"ns\.CraftableSets\.count\s*=\s*(\d+)", cs)

    audit = {}
    aj = ROOT / "docs/_audit_profession_item_assignment_20261125_v2.json"
    if aj.exists():
        audit = json.loads(aj.read_text(encoding="utf-8"))["summary"]

    # ProfessionDB counts
    pdb = (ROOT / "Data/ProfessionDB.lua").read_text(encoding="utf-8", errors="replace")
    fdb = (ROOT / "Data/ProfessionDB_Forever.lua").read_text(
        encoding="utf-8", errors="replace"
    )
    p_count = len(re.findall(r"P\[(\d+)\]\s*=", pdb))
    f_count = len(re.findall(r"F\[(\d+)\]\s*=", fdb))

    # Registry categories via data file counts in TOC
    cats = Counter()
    for rel in loaded:
        if rel.startswith("Data/Dungeons/"):
            cats["dungeons"] += 1
        elif rel.startswith("Data/Raids/"):
            cats["raids"] += 1
        elif rel.startswith("Data/PvP/"):
            cats["pvp"] += 1
        elif rel.startswith("Data/Factions/"):
            cats["factions"] += 1
        elif rel.startswith("Data/Collections/"):
            cats["collections"] += 1
        elif "effects_v1" in rel:
            cats["crafting_effects"] += 1
        elif rel.startswith("Data/World/"):
            cats["world"] += 1

    # UI active
    ui_main = "UI/Main-nav3-dyn.lua" in loaded

    out = {
        "tocLoadedFiles": len(loaded),
        "uiMainNav3": ui_main,
        "versionToc": "1.1.2",
        "catalogLuaStaleNotes": True,
        "effectsSpellRows": effects_rows,
        "catchAllGroups": catch,
        "catchAllSpellSum": sum(catch.values()),
        "professionDbP": p_count,
        "professionDbF": f_count,
        "craftableSets": int(cm.group(1)) if cm else None,
        "everlootBytes": len(el),
        "everlootTopKeys": len(re.findall(r"^\s*\[(\d+)\]\s*=", el, re.M)),
        "tocDataModules": dict(cats),
        "auditV2": audit,
    }
    OUT.write_text(json.dumps(out, indent=2, ensure_ascii=False), encoding="utf-8")
    print(json.dumps(out, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()

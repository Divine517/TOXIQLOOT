#!/usr/bin/env python3
"""Extract Classic profession spell rows used by TOXIQLOOT crafting modules."""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AL_PROF = Path(
    r"E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\AtlasLootClassic\Data\Profession.lua"
)
AL_RECIPE = Path(
    r"E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\AtlasLootClassic\Data\Recipe.lua"
)
OUT = ROOT / "Data" / "ProfessionDB.lua"

PROF_ROW = re.compile(
    r"\[(\d+)\]\s*=\s*\{\s*(\d+)\s*,\s*(\d+)\s*,\s*(-?\d+)\s*,\s*(-?\d+)\s*,\s*(-?\d+)\s*,\s*\{\s*([^}]*)\}\s*,\s*\{\s*([^}]*)\}\s*(?:,\s*(\d+))?\s*\}",
)
RECIPE_ROW = re.compile(r"\[(\d+)\]\s*=\s*\{\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*\}")


def main() -> int:
    # Collect spell IDs from crafting data modules
    spells: set[int] = set()
    for p in (ROOT / "Data" / "Crafting").glob("*.lua"):
        text = p.read_text(encoding="utf-8")
        for m in re.finditer(r"itemId\s*=\s*(\d+)|spellId\s*=\s*(\d+)", text):
            spells.add(int(m.group(1) or m.group(2)))

    prof_text = AL_PROF.read_text(encoding="utf-8", errors="replace")
    # Only CLASSIC profession table region roughly until BCC if marked
    start = prof_text.find("local PROFESSION")
    if start < 0:
        start = 0
    chunk = prof_text[start:]

    rows = {}
    for m in PROF_ROW.finditer(chunk):
        sid = int(m.group(1))
        if spells and sid not in spells:
            # keep all classic rows that match our crafting IDs; if empty set keep none
            continue
        mats = [int(x) for x in re.findall(r"\d+", m.group(7))]
        counts = [int(x) for x in re.findall(r"\d+", m.group(8))]
        rows[sid] = {
            "item": int(m.group(2)),
            "prof": int(m.group(3)),
            "min": int(m.group(4)),
            "yellow": int(m.group(5)),
            "green": int(m.group(6)),
            "mats": mats,
            "counts": counts,
            "qty": int(m.group(9) or 1),
        }

    # If filter was too strict (0), extract all matching crafting spell ids loosely from first pass
    if not rows and spells:
        for m in PROF_ROW.finditer(chunk):
            sid = int(m.group(1))
            if sid not in spells:
                continue
            mats = [int(x) for x in re.findall(r"\d+", m.group(7))]
            counts = [int(x) for x in re.findall(r"\d+", m.group(8))]
            rows[sid] = {
                "item": int(m.group(2)),
                "prof": int(m.group(3)),
                "min": int(m.group(4)),
                "yellow": int(m.group(5)),
                "green": int(m.group(6)),
                "mats": mats,
                "counts": counts,
                "qty": int(m.group(9) or 1),
            }

    # recipe item -> spell
    recipe_text = AL_RECIPE.read_text(encoding="utf-8", errors="replace")
    rstart = recipe_text.find("RECIPE_DATA.CLASSIC")
    rend = recipe_text.find("RECIPE_DATA.BCC", rstart + 1)
    rchunk = recipe_text[rstart : rend if rend > 0 else len(recipe_text)]
    spell_to_recipe: dict[int, int] = {}
    for m in RECIPE_ROW.finditer(rchunk):
        item_id, _prof, _rank, spell = (
            int(m.group(1)),
            int(m.group(2)),
            int(m.group(3)),
            int(m.group(4)),
        )
        if spell in rows or spell in spells:
            spell_to_recipe[spell] = item_id

    lines = [
        "--[[ Auto-extracted Classic profession spell data (from AtlasLoot GPLv2). ]]",
        "local _, ns = ...",
        "ns.ProfessionDB = ns.ProfessionDB or {}",
        "local P = {}",
        "ns.ProfessionDB.spells = P",
        "ns.ProfessionDB.recipeItemForSpell = {",
    ]
    for spell, item in sorted(spell_to_recipe.items()):
        lines.append(f"  [{spell}] = {item},")
    lines.append("}")
    lines.append("")
    for sid, r in sorted(rows.items()):
        mats = "{" + ", ".join(str(x) for x in r["mats"]) + "}"
        counts = "{" + ", ".join(str(x) for x in r["counts"]) + "}"
        lines.append(
            f"P[{sid}] = {{ itemId = {r['item']}, prof = {r['prof']}, "
            f"minSkill = {r['min']}, yellow = {r['yellow']}, green = {r['green']}, "
            f"qty = {r['qty']}, mats = {mats}, counts = {counts} }}"
        )
    lines.append("")
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"wrote {OUT.name}: {len(rows)} spells, {len(spell_to_recipe)} recipe links")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

# -*- coding: utf-8 -*-
"""Build Forever profession overlay for TOXIQLOOT from Wago.tools DB2 CSVs.

Sources:
  - SkillLineAbility / SpellReagents / SpellEffect / ItemEffect / ItemXItemEffect
    build 1.60.1.70790 (WoW Forever) via https://wago.tools/
  - Existing crafting module spellIds (scope)
  - Existing ProfessionDB.lua (Classic AL-derived) remains untouched; this writes
    Data/ProfessionDB_Forever.lua as an overlay merged at runtime.

No invented IDs. Spells without reagents still get skill ranks when present.
"""
from __future__ import annotations

import csv
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
CACHE = ROOT / "tools" / "cache" / "wago"
BUILD = "1.60.1.70790"
OUT = ROOT / "Data" / "ProfessionDB_Forever.lua"

# SkillLine ID -> TOXIQLOOT ProfessionDB.prof index (matches Services/Profession.lua)
SKILL_TO_PROF = {
    129: 1,   # First Aid
    164: 2,   # Blacksmithing
    165: 3,   # Leatherworking
    171: 4,   # Alchemy
    182: 5,   # Herbalism
    185: 6,   # Cooking
    186: 7,   # Mining
    197: 8,   # Tailoring
    202: 9,   # Engineering
    333: 10,  # Enchanting
    356: 11,  # Fishing
    393: 12,  # Skinning
}

CRAFT_SKILLS = set(SKILL_TO_PROF)


def load_csv(name: str) -> list[dict]:
    path = CACHE / f"{name}_{BUILD}.csv"
    with path.open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def crafting_spell_ids() -> set[int]:
    ids: set[int] = set()
    for p in (ROOT / "Data" / "Crafting").glob("*.lua"):
        text = p.read_text(encoding="utf-8")
        for m in re.finditer(r"spellId\s*=\s*(\d+)", text):
            ids.add(int(m.group(1)))
    return ids


def existing_classic_spells() -> set[int]:
    text = (ROOT / "Data" / "ProfessionDB.lua").read_text(encoding="utf-8")
    return {int(m.group(1)) for m in re.finditer(r"^\s*P\[(\d+)\]\s*=", text, re.M)}


def main() -> int:
    needed = crafting_spell_ids()
    classic = existing_classic_spells()
    print(f"crafting spellIds={len(needed)} classic_pdb={len(classic)} missing={len(needed-classic)}")

    sla = load_csv("SkillLineAbility")
    reagents = {int(r["SpellID"]): r for r in load_csv("SpellReagents") if r.get("SpellID")}
    effects = load_csv("SpellEffect")
    item_effects = load_csv("ItemEffect")
    xix = load_csv("ItemXItemEffect")
    names = {int(r["ID"]): r.get("Name_lang") or "" for r in load_csv("SpellName") if r.get("ID")}

    # ItemEffect ID -> SpellID for TriggerType 6 (learn spell / recipe)
    ie_spell = {}
    for r in item_effects:
        if r.get("TriggerType") == "6" and r.get("SpellID"):
            ie_spell[int(r["ID"])] = int(r["SpellID"])

    # ItemID -> teaches SpellID
    recipe_item_for_spell: dict[int, int] = {}
    # ItemXItemEffect typically: ID, ItemID, ItemEffectID
    fields = xix[0].keys() if xix else []
    print("ItemXItemEffect fields", list(fields)[:10])
    item_key = "ItemID" if "ItemID" in fields else ("Item" if "Item" in fields else None)
    effect_key = "ItemEffectID" if "ItemEffectID" in fields else ("ItemEffect" if "ItemEffect" in fields else None)
    if item_key and effect_key:
        for r in xix:
            try:
                iid = int(r[item_key])
                eid = int(r[effect_key])
            except (KeyError, ValueError):
                continue
            sid = ie_spell.get(eid)
            if sid:
                recipe_item_for_spell.setdefault(sid, iid)

    # SpellID -> created item (Effect 24 create item)
    created: dict[int, tuple[int, int]] = {}
    for r in effects:
        try:
            sid = int(r["SpellID"])
            eff = int(r.get("Effect") or 0)
            item = int(r.get("EffectItemType") or 0)
            # EffectBasePointsF is the created quantity in Forever DB2 (not qty-1).
            qty = int(float(r.get("EffectBasePointsF") or 1) or 1)
        except (KeyError, ValueError):
            continue
        if eff == 24 and item > 0:
            # prefer first effect index
            if sid not in created:
                created[sid] = (item, max(1, qty))

    # Build rows for crafting skill lines; prioritize needed spells, also keep
    # any forever-only high IDs in those skill lines that appear in crafting modules.
    rows = {}
    for r in sla:
        try:
            skill = int(r["SkillLine"])
            sid = int(r["Spell"])
            min_sk = int(r.get("MinSkillLineRank") or 0)
            yellow = int(r.get("TrivialSkillLineRankLow") or 0)
            green = int(r.get("TrivialSkillLineRankHigh") or 0)
        except (KeyError, ValueError):
            continue
        if skill not in CRAFT_SKILLS:
            continue
        if needed and sid not in needed:
            continue
        # Only emit overlay for missing classic OR forever-range IDs (>= 1000000)
        if sid in classic and sid < 1_000_000:
            continue
        mats: list[int] = []
        counts: list[int] = []
        rr = reagents.get(sid)
        if rr:
            for i in range(8):
                mid = int(rr.get(f"Reagent_{i}") or 0)
                cnt = int(rr.get(f"ReagentCount_{i}") or 0)
                if mid > 0 and cnt > 0:
                    mats.append(mid)
                    counts.append(cnt)
        item_id, qty = created.get(sid, (0, 1))
        # Enchant-like crafts may have no create-item effect; keep itemId 0.
        rows[sid] = {
            "item": item_id,
            "prof": SKILL_TO_PROF[skill],
            "min": min_sk if min_sk > 1 else yellow,  # many forever rows have Min=1; use yellow band low
            "yellow": yellow,
            "green": green,
            "mats": mats,
            "counts": counts,
            "qty": qty,
            "name": names.get(sid, ""),
            "skillLine": skill,
        }

    # Keep client MinSkillLineRank as-is. Trainer learn ranks are often 1 in DB2
    # (unknown / not stored); do not invent orange thresholds.

    lines = []
    lines.append("--[[ Forever profession overlay – Wago.tools DB2 build %s." % BUILD)
    lines.append("  Generated by tools/build_professiondb_forever.py.")
    lines.append("  Merged at runtime over Classic ProfessionDB; does not replace it.")
    lines.append("  Provenance: SkillLineAbility + SpellReagents + SpellEffect (+ ItemXItemEffect).")
    lines.append("]]")
    lines.append("local _, ns = ...")
    lines.append("ns.ProfessionDB = ns.ProfessionDB or {}")
    lines.append("ns.ProfessionDB.forever = ns.ProfessionDB.forever or {}")
    lines.append("local F = {}")
    lines.append("ns.ProfessionDB.forever.spells = F")
    lines.append("ns.ProfessionDB.forever.build = %r" % BUILD)
    lines.append("ns.ProfessionDB.forever.source = \"wago.tools DB2\"")
    lines.append("")

    for sid in sorted(rows):
        row = rows[sid]
        mats = "{" + ", ".join(str(x) for x in row["mats"]) + "}"
        counts = "{" + ", ".join(str(x) for x in row["counts"]) + "}"
        comment = row["name"].replace("\n", " ")[:60]
        lines.append(
            "F[%d] = { itemId = %d, prof = %d, minSkill = %d, yellow = %d, green = %d, "
            "mats = %s, counts = %s, qty = %d, src = \"wago:%s\" } -- %s"
            % (
                sid,
                row["item"],
                row["prof"],
                row["min"],
                row["yellow"],
                row["green"],
                mats,
                counts,
                row["qty"],
                BUILD,
                comment,
            )
        )

    lines.append("")
    lines.append("ns.ProfessionDB.forever.recipeItemForSpell = {")
    for sid in sorted(recipe_item_for_spell):
        if sid in rows or sid in needed:
            lines.append("  [%d] = %d," % (sid, recipe_item_for_spell[sid]))
    lines.append("}")
    lines.append("")

    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Wrote {OUT} spells={len(rows)} recipeLinks={sum(1 for s in recipe_item_for_spell if s in rows or s in needed)}")
    missing_still = sorted(s for s in needed if s not in classic and s not in rows)
    print(f"still_missing_after_overlay={len(missing_still)} sample={missing_still[:20]}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

# -*- coding: utf-8 -*-
"""Rebuild Forever profession overlay from Wago 1.60.1.71037 (v2).

Changes vs build_professiondb_forever_71037.py:
  - Emit Forever rows for ALL craft SkillLineAbility spells that appear in
    TOXIQLOOT *_effects_v1 (including classic-range IDs). Classic P[] is no
    longer skipped — Forever-first lookup needs F[] overlays when SkillLine
    or reagents differ (e.g. LW mail recipes wrongly stored as BS in Classic).
  - SkillLine 40 (Rogue Poisons) → prof 13.
  - Report divergence vs Classic ProfessionDB for QA.

Does not modify ProfessionDB.lua (Classic). Writes Data/ProfessionDB_Forever.lua.
"""
from __future__ import annotations

import csv
import json
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
CACHE = ROOT / "tools" / "cache" / "wago"
BUILD = "1.60.1.71037"
OUT = ROOT / "Data" / "ProfessionDB_Forever.lua"
REPORT = ROOT / "docs" / "_professiondb_forever_rebuild_v2_20261126.json"

SKILL_TO_PROF = {
    129: 1,  # First Aid
    164: 2,  # Blacksmithing
    165: 3,  # Leatherworking
    171: 4,  # Alchemy
    182: 5,  # Herbalism
    185: 6,  # Cooking
    186: 7,  # Mining
    197: 8,  # Tailoring
    202: 9,  # Engineering
    333: 10,  # Enchanting
    356: 11,  # Fishing
    393: 12,  # Skinning
    40: 13,  # Rogue Poisons
}
CRAFT_SKILLS = set(SKILL_TO_PROF)


def load_csv(name: str) -> list[dict]:
    path = CACHE / f"{name}_{BUILD}.csv"
    with path.open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def crafting_spell_ids() -> set[int]:
    ids: set[int] = set()
    for p in (ROOT / "Data" / "Crafting").glob("*_effects_v1.lua"):
        text = p.read_text(encoding="utf-8")
        for m in re.finditer(r"spellId\s*=\s*(\d+)", text):
            ids.add(int(m.group(1)))
    return ids


def classic_rows() -> dict[int, dict]:
    text = (ROOT / "Data" / "ProfessionDB.lua").read_text(encoding="utf-8")
    out: dict[int, dict] = {}
    for m in re.finditer(
        r"P\[(\d+)\]\s*=\s*\{([^}]*)\}",
        text,
    ):
        sid = int(m.group(1))
        body = m.group(2)
        prof_m = re.search(r"prof\s*=\s*(\d+)", body)
        item_m = re.search(r"itemId\s*=\s*(\d+)", body)
        mats_m = re.search(r"mats\s*=\s*\{([^}]*)\}", body)
        counts_m = re.search(r"counts\s*=\s*\{([^}]*)\}", body)
        mats = [int(x) for x in re.findall(r"\d+", mats_m.group(1))] if mats_m else []
        counts = [int(x) for x in re.findall(r"\d+", counts_m.group(1))] if counts_m else []
        out[sid] = {
            "prof": int(prof_m.group(1)) if prof_m else None,
            "itemId": int(item_m.group(1)) if item_m else None,
            "mats": mats,
            "counts": counts,
        }
    return out


def main() -> int:
    needed = crafting_spell_ids()
    classic = classic_rows()
    print(f"build={BUILD} effects_spells={len(needed)} classic={len(classic)}")

    sla = load_csv("SkillLineAbility")
    reagents = {int(r["SpellID"]): r for r in load_csv("SpellReagents") if r.get("SpellID")}
    effects = load_csv("SpellEffect")
    item_effects = load_csv("ItemEffect")
    xix = load_csv("ItemXItemEffect")
    names = {int(r["ID"]): r.get("Name_lang") or "" for r in load_csv("SpellName") if r.get("ID")}

    ie_spell = {}
    for r in item_effects:
        if r.get("TriggerType") == "6" and r.get("SpellID"):
            ie_spell[int(r["ID"])] = int(r["SpellID"])

    recipe_item_for_spell: dict[int, int] = {}
    for r in xix:
        try:
            iid = int(r["ItemID"])
            eid = int(r["ItemEffectID"])
        except (KeyError, ValueError):
            continue
        sid = ie_spell.get(eid)
        if sid:
            recipe_item_for_spell.setdefault(sid, iid)

    created: dict[int, tuple[int, int]] = {}
    for r in effects:
        try:
            sid = int(r["SpellID"])
            eff = int(r.get("Effect") or 0)
            item = int(r.get("EffectItemType") or 0)
            qty = int(float(r.get("EffectBasePointsF") or 1) or 1)
        except (KeyError, ValueError):
            continue
        if eff == 24 and item > 0 and sid not in created:
            created[sid] = (item, max(1, qty))

    # Prefer craft SkillLines; if a spell appears on multiple craft lines, keep first seen
    # after sorting by SkillLine for stability, but prefer matching needed overlays.
    rows: dict[int, dict] = {}
    sla_hits = 0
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
        # Include if in effects UI OR already classic (full Forever craft coverage for overlays)
        if needed and sid not in needed and sid not in classic:
            continue
        # If already have a row from another skill, keep existing unless this is needed and
        # previous was from non-preferred — prefer higher specificity: keep first craft hit
        if sid in rows:
            continue
        sla_hits += 1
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
        rows[sid] = {
            "item": item_id,
            "prof": SKILL_TO_PROF[skill],
            "min": min_sk,
            "yellow": yellow,
            "green": green,
            "mats": mats,
            "counts": counts,
            "qty": qty,
            "name": names.get(sid, ""),
            "skill": skill,
        }

    # Restrict output to effects + classic craft spells that we resolved (avoid dumping
    # entire SLA into addon). Prefer effects set; also keep classic spells that diverge.
    emit: dict[int, dict] = {}
    for sid, row in rows.items():
        if sid in needed:
            emit[sid] = row
            continue
        c = classic.get(sid)
        if not c:
            continue
        if c.get("prof") != row["prof"] or c.get("mats") != row["mats"] or c.get("counts") != row["counts"]:
            emit[sid] = row

    divergences = []
    for sid, row in sorted(emit.items()):
        c = classic.get(sid)
        if not c:
            continue
        if c.get("prof") != row["prof"] or c.get("mats") != row["mats"]:
            divergences.append(
                {
                    "spellId": sid,
                    "classic_prof": c.get("prof"),
                    "forever_prof": row["prof"],
                    "classic_mats": c.get("mats"),
                    "forever_mats": row["mats"],
                    "forever_counts": row["counts"],
                    "itemId": row["item"],
                    "name": row["name"],
                }
            )

    lines = [
        f"--[[ Forever profession overlay – Wago.tools DB2 build {BUILD} (v2).",
        "  Generated by tools/build_professiondb_forever_71037_v2.py.",
        "  Includes classic-range overlays when Forever SkillLine/reagents differ.",
        "  Merged at runtime OVER Classic ProfessionDB via Forever-first lookup.",
        "  Provenance: SkillLineAbility + SpellReagents + SpellEffect (+ ItemXItemEffect).",
        "]]",
        "local _, ns = ...",
        "ns.ProfessionDB = ns.ProfessionDB or {}",
        "ns.ProfessionDB.forever = ns.ProfessionDB.forever or {}",
        "local F = {}",
        "ns.ProfessionDB.forever.spells = F",
        f"ns.ProfessionDB.forever.build = {BUILD!r}",
        'ns.ProfessionDB.forever.source = "wago.tools DB2"',
        'ns.ProfessionDB.forever.builder = "build_professiondb_forever_71037_v2"',
        "",
    ]
    for sid in sorted(emit):
        row = emit[sid]
        mats = "{" + ", ".join(str(x) for x in row["mats"]) + "}"
        counts = "{" + ", ".join(str(x) for x in row["counts"]) + "}"
        comment = row["name"].replace("\n", " ").replace("]", ")")[:60]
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
        if sid in emit or sid in needed:
            lines.append("  [%d] = %d," % (sid, recipe_item_for_spell[sid]))
    lines.append("}")
    lines.append("")

    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")

    still_missing = sorted(s for s in needed if s not in emit and s not in classic)
    missing_overlay = sorted(s for s in needed if s not in emit)
    report = {
        "build": BUILD,
        "effects_spells": len(needed),
        "forever_rows_emitted": len(emit),
        "divergences_vs_classic": len(divergences),
        "divergence_sample": divergences[:50],
        "known_lw6": [d for d in divergences if d["spellId"] in {16650, 16661, 16728, 16746, 23628, 23629}],
        "effects_still_without_forever_row": len(missing_overlay),
        "effects_without_forever_or_classic": len(still_missing),
        "still_missing_sample": still_missing[:40],
        "sla_craft_hits": sla_hits,
    }
    REPORT.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    print(
        f"Wrote {OUT} spells={len(emit)} divergences={len(divergences)} "
        f"effects_no_F={len(missing_overlay)} no_F_or_P={len(still_missing)}"
    )
    print("known_lw6", report["known_lw6"])
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

# -*- coding: utf-8 -*-
"""Audit Forever profession coverage vs Wago 1.60.1.71037 and merge Enchanting.

Filters SkillLineAbility candidates to likely player recipes:
- skill line in craft set
- has reagents OR create-item effect OR already in TOXIQLOOT
- not pure class ability (ClassMask == 0 preferred for crafts; many crafts are 0)

Writes:
- docs/FOREVER-PROFESSION-AUDIT-2026-11-22.md
- Data/Crafting/Enchanting_complete.lua (classic slots + forever merged, no dupes)
"""
from __future__ import annotations

import csv
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
CACHE = ROOT / "tools" / "cache" / "wago"
BUILD = "1.60.1.71037"
CRAFT = ROOT / "Data" / "Crafting"

SKILL = {
    129: ("FirstAid", "Erste Hilfe", 1),
    164: ("Blacksmithing", "Schmiedekunst", 2),
    165: ("Leatherworking", "Lederverarbeitung", 3),
    171: ("Alchemy", "Alchemie", 4),
    182: ("Herbalism", "Kräuterkunde", 5),
    185: ("Cooking", "Kochkunst", 6),
    186: ("Mining", "Bergbau", 7),
    197: ("Tailoring", "Schneiderei", 8),
    202: ("Engineering", "Ingenieurskunst", 9),
    333: ("Enchanting", "Verzauberkunst", 10),
    356: ("Fishing", "Angeln", 11),
    393: ("Skinning", "Kürschnerei", 12),
}

FILE_MAP = {
    "Enchanting": "Enchanting.lua",
    "Alchemy": "Alchemy.lua",
    "Blacksmithing": "Blacksmithing.lua",
    "Engineering": "Engineering.lua",
    "Leatherworking": "Leatherworking.lua",
    "Tailoring": "Tailoring.lua",
    "Cooking": "Cooking.lua",
    "FirstAid": "FirstAid.lua",
    "Fishing": "Fishing.lua",
    "Herbalism": "Herbalism.lua",
    "Mining": "Mining.lua",
    "Skinning": "Skinning.lua",
    "RoguePoisons": "RoguePoisons.lua",
}


def load_csv(name: str):
    with (CACHE / f"{name}_{BUILD}.csv").open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def module_spells(path: Path) -> set[int]:
    if not path.exists():
        return set()
    return {int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", path.read_text(encoding="utf-8"))}


def parse_groups(path: Path):
    text = path.read_text(encoding="utf-8")
    parts = list(re.finditer(r'\{\s*id\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"', text))
    groups = []
    for i, m in enumerate(parts):
        chunk = text[m.start() : parts[i + 1].start() if i + 1 < len(parts) else len(text)]
        spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", chunk)]
        items = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", chunk)]
        groups.append({"id": m.group(1), "name": m.group(2), "spells": spells, "items": items, "forever": "forever" in m.group(1).lower()})
    # entry meta
    em = re.search(r'id\s*=\s*"([^"]+)".*?name\s*=\s*"([^"]*)"', text, re.S)
    return em.group(1) if em else path.stem, em.group(2) if em else path.stem, groups


def classify_enchant(name: str) -> str:
    n = (name or "").lower()
    rules = [
        ("waffe_verbesserungen", ["waffe -", "weapon -", "enchant weapon"]),
        ("2h_weapon_verbesserungen", ["2h", "zweihand", "two-handed", "two handed"]),
        ("umhang_verbesserungen", ["umhang", "cloak"]),
        ("brust_verbesserungen", ["brust", "chest"]),
        ("f_e_verbesserungen", ["füße", "fuesse", "stiefel", "boots"]),
        ("h_nde_verbesserungen", ["hände", "haende", "handschuhe", "gloves"]),
        ("schild_verbesserungen", ["schild", "shield"]),
        ("handgelenke_verbesserungen", ["handgelenk", "armschiene", "bracer", "wrist"]),
        ("oil", ["öl", "oil", "wizardoil", "manaöl", "schattenöl"]),
        ("zauberst_be", ["zauberstab", "wand"]),
        ("sonstiges", []),
    ]
    for gid, keys in rules[:-1]:
        for k in keys:
            if k in n:
                return gid
    return "sonstiges"


def main() -> int:
    sla = load_csv("SkillLineAbility")
    reagents = {int(r["SpellID"]) for r in load_csv("SpellReagents") if r.get("SpellID")}
    effects = load_csv("SpellEffect")
    created = set()
    for r in effects:
        try:
            if int(r.get("Effect") or 0) == 24 and int(r.get("EffectItemType") or 0) > 0:
                created.add(int(r["SpellID"]))
        except ValueError:
            pass
    names = {int(r["ID"]): r.get("Name_lang") or "" for r in load_csv("SpellName") if r.get("ID")}

    # candidates per skill
    by_skill: dict[int, set[int]] = defaultdict(set)
    for r in sla:
        try:
            skill = int(r["SkillLine"])
            sid = int(r["Spell"])
        except ValueError:
            continue
        if skill not in SKILL:
            continue
        by_skill[skill].add(sid)

    report = []
    report.append("# Forever Profession Audit")
    report.append("")
    report.append(f"Build: Wago/Client **{BUILD}**")
    report.append("Filter: SkillLineAbility ∩ craft skills; recipe-like = has reagents OR create-item OR already in TOXIQLOOT.")
    report.append("")
    report.append("| Beruf | Wago SLA | Recipe-like | In Modul | Fehlend (recipe-like) | Forever-Range fehlend |")
    report.append("|---|---:|---:|---:|---:|---:|")

    missing_enchant: list[int] = []
    for skill, (key, de, _) in sorted(SKILL.items()):
        fname = FILE_MAP.get(key)
        mod = module_spells(CRAFT / fname) if fname else set()
        wago = by_skill.get(skill, set())
        recipe_like = {s for s in wago if s in reagents or s in created or s in mod}
        # Also include high forever IDs with TradeSkillCategory already in SLA (all wago set) if they have name
        # Stick to recipe_like for integration
        miss = sorted(recipe_like - mod)
        miss_f = [s for s in miss if s >= 1_000_000]
        report.append(
            f"| {de} | {len(wago)} | {len(recipe_like)} | {len(mod & wago)} | {len(miss)} | {len(miss_f)} |"
        )
        if key == "Enchanting":
            missing_enchant = miss

    report.append("")
    report.append("## Enchanting – fehlende recipe-like Spells (Sample)")
    for s in missing_enchant[:40]:
        report.append(f"- `{s}` {names.get(s,'?')} (reagents={s in reagents}, create={s in created})")
    if len(missing_enchant) > 40:
        report.append(f"- … +{len(missing_enchant)-40}")

    # Build Enchanting_complete.lua
    eid, ename, groups = parse_groups(CRAFT / "Enchanting.lua")
    # index classic non-forever groups
    slot_groups = []
    forever_extra = []
    seen = set()
    for g in groups:
        if g["forever"]:
            forever_extra.append(g)
            continue
        slot_groups.append(g)
        seen.update(g["spells"])
        seen.update(g["items"])

    # Map existing forever spells into slots
    for g in forever_extra:
        for sid in g["spells"]:
            if sid in seen:
                continue
            gid = classify_enchant(names.get(sid, "") or "")
            # find slot group
            target = None
            for sg in slot_groups:
                if sg["id"] == gid:
                    target = sg
                    break
            if not target:
                target = slot_groups[-1]
            target["spells"].append(sid)
            seen.add(sid)

    # Add missing recipe-like
    added = []
    rejected = []
    for sid in missing_enchant:
        if sid in seen:
            continue
        nm = names.get(sid, "")
        # reject empty names
        if not nm:
            rejected.append((sid, "no name"))
            continue
        gid = classify_enchant(nm)
        target = next((sg for sg in slot_groups if sg["id"] == gid), slot_groups[-1])
        target["spells"].append(sid)
        seen.add(sid)
        added.append((sid, nm, target["id"]))

    # Write Enchanting_complete.lua
    out = CRAFT / "Enchanting_complete.lua"
    lines = [
        "--[[",
        "  TOXIQLOOT Enchanting – classic slots + Forever recipes merged.",
        f"  Generated by tools/audit_and_merge_forever_professions.py (Wago {BUILD}).",
        "  No duplicate spellIds. Forever skill-band groups removed in favor of slot groups.",
        "]]",
        "",
        "local R = TOXIQLOOT.Registry",
        "R:Add({",
        '  id = "Enchanting",',
        '  category = "crafting",',
        '  name = "Verzauberkunst",',
        '  status = "confirmed",',
        f'  source = "AtlasLoot + Wago Forever DB2 {BUILD}",',
        "  groups = {",
    ]
    for g in slot_groups:
        lines.append("    {")
        lines.append(f'      id = "{g["id"]}",')
        lines.append(f'      name = "{g["name"]}",')
        lines.append('      status = "confirmed",')
        lines.append("      items = {")
        # preserve itemIds if any (enchanting mostly spells)
        for iid in g.get("items") or []:
            lines.append(f'        {{ itemId = {iid}, status = "confirmed" }},')
        # unique spells preserve order
        seen_s = set()
        for sid in g["spells"]:
            if sid in seen_s:
                continue
            seen_s.add(sid)
            lines.append(f'        {{ spellId = {sid}, status = "confirmed" }},')
        lines.append("      },")
        lines.append("    },")
    lines += ["  },", "})", ""]
    out.write_text("\n".join(lines), encoding="utf-8")

    report.append("")
    report.append("## Enchanting merge")
    report.append(f"- Wrote `{out.name}`")
    report.append(f"- Newly integrated recipe-like spells: **{len(added)}**")
    report.append(f"- Rejected: **{len(rejected)}**")
    report.append("- Forever skill-band groups folded into slot groups (Waffe/Umhang/…).")
    report.append("")
    report.append("### Neu integriert (Sample)")
    for sid, nm, gid in added[:25]:
        report.append(f"- `{sid}` → `{gid}` – {nm}")

    audit = ROOT / "docs" / "FOREVER-PROFESSION-AUDIT-2026-11-22.md"
    audit.write_text("\n".join(report) + "\n", encoding="utf-8")
    print(f"Wrote {audit}")
    print(f"Enchanting added={len(added)} rejected={len(rejected)} -> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

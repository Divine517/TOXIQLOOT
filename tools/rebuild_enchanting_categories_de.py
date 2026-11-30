# -*- coding: utf-8 -*-
"""Rebuild Enchanting_complete with correct 1H/2H/general categories + DE group names.

Also emit Data/SpellNames_deDE.lua for crafting spell display names (Wago deDE).
"""
from __future__ import annotations

import csv
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
BUILD = "1.60.1.71037"
CACHE = ROOT / "tools" / "cache" / "wago"
SRC = ROOT / "Data" / "Crafting" / "Enchanting_complete.lua"
# Prefer previous complete; fallback Enchanting.lua
if not SRC.exists():
    SRC = ROOT / "Data" / "Crafting" / "Enchanting.lua"
OUT = ROOT / "Data" / "Crafting" / "Enchanting_complete.lua"
NAMES_OUT = ROOT / "Data" / "SpellNames_deDE.lua"
DOC = ROOT / "docs" / "ENCHANT-CATEGORY-FIX-NOTES-2026-11-22.md"

# Canonical groups in display order
GROUP_DEFS = [
    ("oele", "Öle"),
    ("zauberstaebe", "Zauberstäbe"),
    ("waffenverzauberungen", "Waffenverzauberungen"),
    ("zweihandwaffenverzauberungen", "Zweihandwaffenverzauberungen"),
    ("einhandwaffenverzauberungen", "Einhandwaffenverzauberungen"),
    ("umhangverzauberungen", "Umhangverzauberungen"),
    ("brustverzauberungen", "Brustverzauberungen"),
    ("fussverzauberungen", "Stiefelverzauberungen"),
    ("handschuhverzauberungen", "Handschuhverzauberungen"),
    ("schildverzauberungen", "Schildverzauberungen"),
    ("armschienenverzauberungen", "Armschienenverzauberungen"),
    ("sonstiges", "Sonstiges"),
]


def load_names(path: Path) -> dict[int, str]:
    with path.open(encoding="utf-8", newline="") as f:
        return {int(r["ID"]): (r.get("Name_lang") or "") for r in csv.DictReader(f) if r.get("ID")}


def classify(name: str) -> str:
    """Order matters: 2H and 1H before general weapon."""
    n = (name or "").lower()
    # Oils / wands first
    if any(k in n for k in ("öl", "oil", "wizardoil", "manaöl", "schattenöl", "brilliant oil", "mana oil")):
        return "oele"
    if any(k in n for k in ("zauberstab", "wand", "greater mystic wand", "lesser mystic wand")):
        return "zauberstaebe"

    # Explicit 2H — before any generic "weapon" match
    if re.search(r"\b2h\b", n) or "zweihand" in n or "two-handed" in n or "two handed" in n:
        return "zweihandwaffenverzauberungen"
    if "enchant 2h" in n:
        return "zweihandwaffenverzauberungen"

    # Explicit 1H-only
    if re.search(r"\b1h\b", n) or "einhandwaffe" in n or "one-handed" in n or "one handed" in n:
        return "einhandwaffenverzauberungen"
    if "enchant 1h" in n:
        return "einhandwaffenverzauberungen"

    # General weapon (NOT auto-1H)
    if (
        "enchant weapon" in n
        or n.startswith("waffe -")
        or n.startswith("waffe –")
        or " weapon -" in n
        or "weapon –" in n
    ):
        return "waffenverzauberungen"

    if any(k in n for k in ("umhang", "cloak")):
        return "umhangverzauberungen"
    if any(k in n for k in ("brust", "chest")):
        return "brustverzauberungen"
    if any(k in n for k in ("stiefel", "füße", "fuesse", "boots", "feet")):
        return "fussverzauberungen"
    if any(k in n for k in ("handschuh", "hände", "haende", "gloves", "hands")):
        return "handschuhverzauberungen"
    if any(k in n for k in ("schild", "shield")):
        return "schildverzauberungen"
    if any(k in n for k in ("handgelenk", "armschiene", "bracer", "wrist", "armschien")):
        return "armschienenverzauberungen"
    return "sonstiges"


def main() -> int:
    en = load_names(CACHE / f"SpellName_{BUILD}.csv")
    de_path = CACHE / f"SpellName_{BUILD}_deDE.csv"
    de = load_names(de_path) if de_path.exists() else {}

    text = SRC.read_text(encoding="utf-8")
    spells = sorted({int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", text)})

    buckets: dict[str, list[int]] = {gid: [] for gid, _ in GROUP_DEFS}
    unclear = []
    for sid in spells:
        # Prefer deDE name for classification when available (Zweihandwaffe etc.)
        label = de.get(sid) or en.get(sid) or ""
        gid = classify(label)
        buckets[gid].append(sid)
        # Flag: English 2H that would have been misclassified by old "weapon" first rule
        low = label.lower()
        if "2h" in low and "weapon" in low:
            # ensure in zweihand
            if gid != "zweihandwaffenverzauberungen":
                unclear.append((sid, label, gid, "2H name not in zweihand bucket"))

    # Move any remaining misclassified: English Enchant 2H still in waffen?
    fixed = 0
    for sid in list(buckets["waffenverzauberungen"]):
        label = (de.get(sid) or en.get(sid) or "").lower()
        if re.search(r"\b2h\b", label) or "zweihand" in label:
            buckets["waffenverzauberungen"].remove(sid)
            buckets["zweihandwaffenverzauberungen"].append(sid)
            fixed += 1

    lines = [
        "--[[",
        "  TOXIQLOOT Enchanting – DE categories, 2H before Weapon classification.",
        f"  tools/rebuild_enchanting_categories_de.py · Wago {BUILD}",
        "]]",
        "",
        "local R = TOXIQLOOT.Registry",
        "R:Add({",
        '  id = "Enchanting",',
        '  category = "crafting",',
        '  name = "Verzauberkunst",',
        '  status = "confirmed",',
        f'  source = "AtlasLoot + Wago Forever DB2 {BUILD} (deDE names preferred)",',
        "  groups = {",
    ]
    for gid, gname in GROUP_DEFS:
        ids = sorted(set(buckets[gid]))
        if not ids and gid == "einhandwaffenverzauberungen":
            continue  # omit empty exclusive 1H group
        lines.append("    {")
        lines.append(f'      id = "{gid}",')
        lines.append(f'      name = "{gname}",')
        lines.append('      status = "confirmed",')
        lines.append("      items = {")
        for sid in ids:
            lines.append(f'        {{ spellId = {sid}, status = "confirmed" }},')
        lines.append("      },")
        lines.append("    },")
    lines += ["  },", "})", ""]
    OUT.write_text("\n".join(lines), encoding="utf-8")

    # SpellNames_deDE for all crafting spellIds in TOXIQLOOT
    craft_spells = set()
    for p in (ROOT / "Data" / "Crafting").glob("*.lua"):
        craft_spells.update(int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", p.read_text(encoding="utf-8")))
    # include OUT spells
    craft_spells.update(spells)

    nl = [
        "--[[ German spell display names (Wago SpellName deDE, Forever build). ]]",
        f"-- build {BUILD}",
        "local _, ns = ...",
        "ns.SpellNames_deDE = ns.SpellNames_deDE or {}",
        "local N = ns.SpellNames_deDE",
    ]
    de_count = 0
    for sid in sorted(craft_spells):
        name = de.get(sid) or ""
        if not name:
            continue
        # escape
        esc = name.replace("\\", "\\\\").replace('"', '\\"')
        nl.append(f'N[{sid}] = "{esc}"')
        de_count += 1
    nl.append("")
    NAMES_OUT.write_text("\n".join(nl), encoding="utf-8")

    notes = [
        "# Enchant category fix notes",
        "",
        f"Build: {BUILD}",
        f"Spells reclassified: {len(spells)}",
        f"2H moved from Waffenverzauberungen: {fixed}",
        f"deDE names written: {de_count}",
        "",
        "## Bucket counts",
    ]
    for gid, gname in GROUP_DEFS:
        notes.append(f"- {gname}: {len(set(buckets[gid]))}")
    notes.append("")
    notes.append("## Unclear")
    if not unclear:
        notes.append("(none)")
    for u in unclear[:20]:
        notes.append(f"- {u}")
    DOC.write_text("\n".join(notes) + "\n", encoding="utf-8")
    print(f"Wrote {OUT}")
    print(f"Wrote {NAMES_OUT} names={de_count}")
    print(f"2H fixed from weapon bucket={fixed}")
    for gid, gname in GROUP_DEFS:
        print(f"  {gname}: {len(set(buckets[gid]))}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

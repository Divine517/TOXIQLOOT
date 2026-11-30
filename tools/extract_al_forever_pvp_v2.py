# -*- coding: utf-8 -*-
"""Extract CreatePVPPage item lists for ForeverArmor / ForeverWeapons."""
from __future__ import annotations

import re
from pathlib import Path

AL = Path(r"E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\AtlasLootClassic_PvP\data.lua")
OUT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\Data\PvP")


def extract_create_pages(block: str) -> list[tuple[str, list[int]]]:
    pages = []
    for m in re.finditer(
        r"CreatePVPPage\(\s*(.*?)\s*,\s*\{([^{}]*)\}\s*\)",
        block,
        re.S,
    ):
        label_expr = re.sub(r"\s+", " ", m.group(1)).strip()
        ids = [int(x) for x in re.findall(r"\d+", m.group(2))]
        # Heuristic label
        label = label_expr
        for a, b in [
            ("CL_DRUID", "Druide"),
            ("CL_HUNTER", "Jäger"),
            ("CL_MAGE", "Magier"),
            ("CL_PALADIN", "Paladin"),
            ("CL_PRIEST", "Priester"),
            ("CL_ROGUE", "Schurke"),
            ("CL_SHAMAN", "Schamane"),
            ("CL_WARLOCK", "Hexenmeister"),
            ("CL_WARRIOR", "Krieger"),
            ('ALIL["Epic"]', "Episch"),
            ('ALIL["Rare"]', "Rare"),
            ('AL["Weapons"]', "Waffen"),
        ]:
            label = label.replace(a, b)
        label = re.sub(r"format\((.*)\)", r"\1", label)
        label = label.replace('"', "").replace(",", " –").replace("  ", " ").strip(" ()")
        if len(label) > 60:
            label = label[:57] + "..."
        pages.append((label or "Gruppe", ids))
    return pages


def write_entry(entry_id: str, name: str, pages: list[tuple[str, list[int]]]):
    path = OUT / f"{entry_id}_complete.lua"
    lines = [
        "--[[",
        "  TOXIQLOOT – AtlasLoot Classic Forever PvP (GPLv2) CreatePVPPage extract.",
        "  tools/extract_al_forever_pvp_v2.py — no invented IDs.",
        "]]",
        "",
        "local R = TOXIQLOOT.Registry",
        "R:Add({",
        f'  id = "{entry_id}",',
        '  category = "pvp",',
        f'  name = "{name}",',
        '  status = "confirmed",',
        '  source = "AtlasLoot Classic Forever PvP CreatePVPPage (GPLv2)",',
        "  groups = {",
    ]
    total = 0
    for i, (label, ids) in enumerate(pages, 1):
        total += len(ids)
        gid = f"gruppe_{i}"
        lines.append("    {")
        lines.append(f'      id = "{gid}",')
        lines.append(f'      name = "{label}",')
        lines.append('      status = "confirmed",')
        lines.append("      items = {")
        for iid in ids:
            lines.append(f'        {{ itemId = {iid}, status = "confirmed" }},')
        lines.append("      },")
        lines.append("    },")
    lines += ["  },", "})", ""]
    path.write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote {path.name} pages={len(pages)} items={total}")
    return total


def main() -> int:
    text = AL.read_text(encoding="utf-8", errors="replace")
    for key, title in [("ForeverArmor", "Forever-Rüstung"), ("ForeverWeapons", "Forever-Waffen")]:
        m = re.search(rf'data\["{key}"\]\s*=\s*\{{(.*?)\n\}}', text, re.S)
        if not m:
            print("MISSING", key)
            continue
        pages = extract_create_pages(m.group(1))
        write_entry(key, title, pages)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

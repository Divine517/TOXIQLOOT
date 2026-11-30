# -*- coding: utf-8 -*-
"""Rebuild TOXIQLOOT.toc for Entwicklung: profession v3 + spyglass dungeon modules + verified bindings."""
from __future__ import annotations

from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
TOC = ROOT / "TOXIQLOOT.toc"
TOC_FOREVER = ROOT / "TOXIQLOOT_Forever.toc"

HEADER = """## Interface: 16001
## Title: |cff33ff99TOXIQ|rLOOT
## Title-deDE: |cff33ff99TOXIQ|rLOOT
## Notes: Eigenstaendiger AtlasLoot-Nachfolger fuer WoW Forever (eigene UI + lokale DB).
## Notes-deDE: Eigenstaendiger AtlasLoot-Nachfolger fuer WoW Forever (eigene UI + lokale DB).
## Author: TOXIQLOOT Contributors
## Version: 1.1.0-entwicklung
## SavedVariables: TOXIQLOOTDB
## IconTexture: Interface\\Icons\\INV_Misc_Bag_07
## X-License: GPL-2.0-only
## X-Category: Loot
## X-Data-Attribution: Everloot drop rates CC BY-SA 4.0 (Data/LootSources_Everloot.lua); Spyglass MIT boss loot merges

Core\\Init.lua
DB\\Registry.lua
Services\\Items.lua
Services\\Items_ClientSafe.lua
Services\\Search.lua
Services\\Filter.lua
Services\\Nav.lua
Services\\Profession.lua
Services\\Profession_IconPreferItem.lua
Services\\ProfessionNames_deDE.lua
Services\\ProfessionSort.lua
Services\\Items_RequestGuard.lua
Services\\DropRates.lua
Services\\LootSources.lua
Services\\DropRates_Bridge.lua
Services\\BossNpcBindings.lua
Services\\DropRates_BossScope.lua
Services\\BossNpcBindings_Safe.lua
Services\\DropRates_BossScope_Safe.lua
Services\\Nav_EntryId.lua
Services\\RecipeSource.lua
Services\\RecipeSource_LootSources.lua
Services\\DataModel.lua
Core\\Settings.lua
Core\\Slash.lua
Core\\Minimap.lua
Locale\\deDE.lua
UI\\Theme.lua
UI\\Scrollbar.lua
UI\\Main-nav2-dyn-boss.lua
Data\\Catalog.lua
Data\\ProfessionDB.lua
Data\\ProfessionDB_Forever.lua
Data\\SpellNames_deDE.lua
Data\\CraftingGroupLabels_deDE.lua
Data\\DropRates.lua
Data\\LootSources_Everloot.lua
Data\\BossNpcBindings_Everloot.lua
Data\\BossNpcBindings_DropRatesVote.lua
Data\\BossNpcBindings_Combined.lua
Data\\BossNpcBindings_Candidates_Relabel.lua
Data\\BossNpcBindings_Combined_Safe.lua
Data\\BossNpcBindings_Verified_Spyglass_v2.lua
"""


def pick(folder: Path, base: str, suffixes: list[str]) -> str | None:
    for suf in suffixes:
        p = folder / f"{base}{suf}.lua"
        if p.exists():
            return str(p.relative_to(ROOT)).replace("/", "\\")
    p = folder / f"{base}.lua"
    if p.exists():
        return str(p.relative_to(ROOT)).replace("/", "\\")
    return None


def main():
    lines = [HEADER.rstrip(), ""]
    # Dungeons: prefer *_complete_spyglass_v2, then *_spyglass_v2, then *_complete, then plain
    ddir = ROOT / "Data" / "Dungeons"
    bases = set()
    for p in ddir.glob("*.lua"):
        name = p.stem
        for suf in ("_complete_spyglass_v2", "_spyglass_v2", "_complete"):
            if name.endswith(suf):
                bases.add(name[: -len(suf)])
                break
        else:
            bases.add(name)
    for base in sorted(bases):
        rel = pick(ddir, base, ["_complete_spyglass_v2", "_spyglass_v2", "_complete", ""])
        if rel:
            lines.append(rel)

    lines.append("")
    rdir = ROOT / "Data" / "Raids"
    rbases = set()
    for p in rdir.glob("*.lua"):
        name = p.stem
        for suf in ("_complete_spyglass_v2", "_spyglass_v2", "_complete"):
            if name.endswith(suf):
                rbases.add(name[: -len(suf)])
                break
        else:
            rbases.add(name)
    for base in sorted(rbases):
        rel = pick(rdir, base, ["_complete_spyglass_v2", "_spyglass_v2", "_complete", ""])
        if rel:
            lines.append(rel)

    lines.append("")
    cdir = ROOT / "Data" / "Crafting"
    for base in [
        "Alchemy",
        "Blacksmithing",
        "Cooking",
        "Enchanting",
        "Engineering",
        "FirstAid",
        "Fishing",
        "Herbalism",
        "Leatherworking",
        "Mining",
        "RoguePoisons",
        "Skinning",
        "Tailoring",
    ]:
        rel = pick(cdir, base, ["_complete_v3", "_complete_v2", "_complete", ""])
        if rel:
            lines.append(rel)

    lines.append("")
    for sub in ("Factions", "PvP", "Collections"):
        sdir = ROOT / "Data" / sub
        for p in sorted(sdir.glob("*.lua")):
            # skip non-active variants if any
            if p.name.endswith("_v2.lua") or "spyglass" in p.name:
                continue
            lines.append(str(p.relative_to(ROOT)).replace("/", "\\"))

    lines.append("")
    lines.append("Data\\World\\WorldBosses.lua")
    lines.append("")

    text = "\n".join(lines) + "\n"
    TOC.write_text(text, encoding="utf-8")
    # Forever toc mirror if used
    if TOC_FOREVER.exists() or True:
        TOC_FOREVER.write_text(text.replace("## Interface: 16001", "## Interface: 16001"), encoding="utf-8")
    print("TOC lines", len(lines))
    print("dungeons", sum(1 for l in lines if "Data\\Dungeons\\" in l))
    print("raids", sum(1 for l in lines if "Data\\Raids\\" in l))
    print("crafting", sum(1 for l in lines if "Data\\Crafting\\" in l))


if __name__ == "__main__":
    main()

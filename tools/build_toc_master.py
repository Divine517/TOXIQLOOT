#!/usr/bin/env python3
"""Build TOC for master loot-source work (new generator; does not edit build_toc.py)."""
from __future__ import annotations

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "Data"

CORE = """## Interface: 16001
## Title: |cff33ff99TOXIQ|rLOOT
## Title-deDE: |cff33ff99TOXIQ|rLOOT
## Notes: Eigenstaendiger AtlasLoot-Nachfolger fuer WoW Forever (eigene UI + lokale DB).
## Notes-deDE: Eigenstaendiger AtlasLoot-Nachfolger fuer WoW Forever (eigene UI + lokale DB).
## Author: TOXIQLOOT Contributors
## Version: 1.0.0
## SavedVariables: TOXIQLOOTDB
## IconTexture: Interface\\Icons\\INV_Misc_Bag_07
## X-License: GPL-2.0-only
## X-Category: Loot
## X-Data-Attribution: Everloot drop rates CC BY-SA 4.0 (Data/LootSources_Everloot.lua)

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
Services\\RecipeSource.lua
Services\\RecipeSource_LootSources.lua
Core\\Settings.lua
Core\\Slash.lua
Core\\Minimap.lua
Locale\\deDE.lua
UI\\Theme.lua
UI\\Scrollbar.lua
UI\\Main-nav2-dyn-pct.lua
Data\\Catalog.lua
Data\\ProfessionDB.lua
Data\\ProfessionDB_Forever.lua
Data\\SpellNames_deDE.lua
Data\\CraftingGroupLabels_deDE.lua
Data\\DropRates.lua
Data\\LootSources_Everloot.lua
"""

SKIP_SUFFIXES = ("_v2.lua", "_ALfull.lua", "_complete.lua", "_nokeys.lua")
PREFER_COMPLETE = {
    "ForeverArmor.lua",
    "ForeverWeapons.lua",
    "Forever_Theramore.lua",
    "Forever_Darkspear.lua",
    "Enchanting.lua",
    "Alchemy.lua",
    "Blacksmithing.lua",
    "Leatherworking.lua",
    "Tailoring.lua",
    "Engineering.lua",
    "Cooking.lua",
    "FirstAid.lua",
    "Mining.lua",
    "Herbalism.lua",
    "Fishing.lua",
    "Skinning.lua",
    "RoguePoisons.lua",
    # Dungeons cleaned of global KEYS dump
    "TheDeadmines.lua",
    "Stratholme.lua",
    "Scholomance.lua",
    "ScarletMonasteryArmory.lua",
    "ScarletMonasteryCathedral.lua",
    "ScarletMonasteryGraveyard.lua",
    "ScarletMonasteryLibrary.lua",
    "DireMaulWest.lua",
    "DireMaulEast.lua",
    "DireMaulNorth.lua",
}


def main() -> None:
    lines = [CORE.rstrip(), ""]
    for folder in ["Dungeons", "Raids", "Crafting", "Factions", "PvP", "Collections", "World"]:
        path = DATA / folder
        if not path.exists():
            continue
        files = sorted(path.glob("*.lua"))
        complete = {f.name.replace("_complete.lua", ".lua"): f for f in files if f.name.endswith("_complete.lua")}
        for f in files:
            if f.name.endswith(SKIP_SUFFIXES) and not f.name.endswith("_complete.lua"):
                continue
            if f.name.endswith("_complete.lua"):
                lines.append(f"Data\\{folder}\\{f.name}")
                continue
            if f.name in PREFER_COMPLETE and (path / f.name.replace(".lua", "_complete.lua")).exists():
                continue
            lines.append(f"Data\\{folder}\\{f.name}")
    text = "\n".join(lines) + "\n"
    (ROOT / "TOXIQLOOT.toc").write_text(text, encoding="utf-8")
    forever = text.replace(
        "## X-Category: Loot\n",
        "## X-Category: Loot\n## AllowLoadGameType: forever, camelot\n",
    )
    (ROOT / "TOXIQLOOT_Forever.toc").write_text(forever, encoding="utf-8")
    print("TOC lines:", len(lines))
    assert "LootSources_Everloot.lua" in text
    assert "Main-nav2-dyn-pct.lua" in text
    assert "TheDeadmines_complete.lua" in text or "TheDeadmines.lua" in text


if __name__ == "__main__":
    main()

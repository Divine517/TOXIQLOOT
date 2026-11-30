# -*- coding: utf-8 -*-
"""Offline smoke for TOXIQLOOT 1.1.2 – recipe panel A/B/C, matsFrame, acquisition expand."""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ok = True


def fail(msg: str) -> None:
    global ok
    ok = False
    print("FAIL", msg)


def read(rel: str) -> str:
    return (ROOT / rel).read_text(encoding="utf-8", errors="replace")


# --- Version / TOC ---
toc = read("TOXIQLOOT.toc")
forever_toc = read("TOXIQLOOT_Forever.toc")
init = read("Core/Init.lua")
if "## Version: 1.1.2" not in toc:
    fail("TOXIQLOOT.toc version != 1.1.2")
if "## Version: 1.1.2" not in forever_toc:
    fail("TOXIQLOOT_Forever.toc version != 1.1.2")
if 'ns.VERSION = "1.1.2"' not in init:
    fail("Init.lua VERSION != 1.1.2")
if "Services\\ItemAcquisition.lua" not in toc and "Services/ItemAcquisition.lua" not in toc:
    fail("ItemAcquisition.lua not in TOC")
else:
    # must load after DropRates_BossScope_Safe / LootSources path
    idx_acq = toc.find("Services\\ItemAcquisition.lua")
    idx_loot = toc.find("Services\\LootSources.lua")
    if idx_loot < 0 or idx_acq < idx_loot:
        fail("ItemAcquisition must load after LootSources")

# --- All 13 professions in TOC crafting ---
EXPECTED = [
    "Alchemy", "Blacksmithing", "Cooking", "Enchanting", "Engineering",
    "FirstAid", "Fishing", "Herbalism", "Leatherworking", "Mining",
    "RoguePoisons", "Skinning", "Tailoring",
]
for key in EXPECTED:
    # effects_v1 is the shared ProfessionMats path
    fname = f"Data\\Crafting\\{key}_effects_v1.lua"
    if fname not in toc and fname.replace("\\", "/") not in toc:
        # some use FirstAid style – check both complete and effects
        alt = f"Data\\Crafting\\{key}_complete.lua"
        if alt not in toc and f"{key}_effects_v1.lua" not in toc:
            fail(f"TOC missing crafting module for {key}")
    print(f"OK craft-key {key}")

# Sunny Tea: spell 1249961 / created 249869 / recipe 249883
forever = read("Data/ProfessionDB_Forever.lua")
if "F[1249961]" not in forever:
    fail("ProfessionDB_Forever missing spell 1249961")
if not re.search(r"F\[1249961\].*itemId\s*=\s*249869", forever):
    fail("1249961 created itemId != 249869")
if not re.search(r"\[1249961\]\s*=\s*249883", forever):
    fail("recipeItemForSpell 1249961 != 249883")
details = read("Data/Crafting/RecipeSourceDetails_v1.lua")
if "D[1249961]={dr={752},ri=249883}" not in details and "ri=249883" not in details:
    fail("RecipeSourceDetails.ri for 1249961 missing")
print("OK Sunny Tea 1249961 → created 249869 / recipe 249883")

# Profession service
prof = read("Services/Profession.lua")
for needle in ("GetRecipeItemIdForSpell", "RecipeSourceDetails", "recipeItemId", "created <= 0"):
    if needle not in prof:
        fail(f"Profession.lua missing {needle}")

# Settings matsFrame
settings = read("Core/Settings.lua")
if "matsFrame" not in settings:
    fail("Settings DEFAULTS missing matsFrame")
if "okPoint" not in settings and "matsFrame = nil" not in settings:
    fail("Settings missing matsFrame sanitize")

# ItemAcquisition
acq = read("Services/ItemAcquisition.lua")
for needle in (
    "GetItemAcquisitionView",
    "maxNpc",
    "MIN_SAMPLE_FOR_PCT",
    "Unbekannt",
    "LootSources",
    "everloot",
    "Classic-Referenz",
    "GetItemBuyPriceTooltip",
):
    if needle not in acq:
        fail(f"ItemAcquisition.lua missing {needle}")
if "Spyglass" in acq and "encounter" in acq.lower():
    # allow comment-only; ensure no candidate binding call
    pass
if "BossNpcBindings" in acq or "name-match" in acq or "name_match" in acq:
    fail("ItemAcquisition must not use Spyglass/name-match NPC binding")
# Cap 10 default
if "or 10" not in acq:
    fail("maxNpc default 10 missing")
print("OK ItemAcquisition cap/guards")

# Nav3 UI
nav = read("UI/Main-nav3-dyn.lua")
for needle in (
    "BuildItemView",
    "expandedItemId",
    "GetItemAcquisitionView",
    "RegisterForDrag",
    "saveMatsFramePos",
    "applyMatsFramePos",
    "PROF_SEC_CREATED",
    "PROF_SEC_MATS",
    "PROF_SEC_RECIPE",
    "ShowProfessionMats",
    "Beim Lehrer erlernbar",
):
    if needle not in nav:
        fail(f"Main-nav3-dyn.lua missing {needle}")

# CHATLINK still before mats; expand for items; recipes open panel
start = nav.find('row:SetScript("OnClick"')
end = nav.find("row.star:SetScript", start)
onclick = nav[start:end]
if "InsertRecipeChatLink" not in onclick:
    fail("OnClick missing InsertRecipeChatLink")
if onclick.find("CHATLINK") > onclick.find("ShowProfessionMats"):
    fail("CHATLINK must precede ShowProfessionMats")
if "ToggleRowExpand" not in nav:
    fail("ToggleRowExpand missing")
# Item expand may live in ToggleRowExpand; recipe left-click still opens mats in OnClick.
if "ToggleRowExpand" not in onclick and "expandedItemId" not in onclick:
    fail("OnClick missing expand toggle path")
if "state.expandedItemId = nil" not in nav:
    fail("expandedItemId clear missing")
if "expandedSpellId" not in nav:
    fail("expandedSpellId missing for recipe expand")
if "SelectCategory" in nav:
    # clear on category change
    sc = nav[nav.find("function UI:SelectCategory") : nav.find("function UI:SelectCategory") + 800]
    if "expandedItemId" not in sc:
        fail("SelectCategory must clear expandedItemId")
print("OK Nav3 expand + chatlink order")

# No forge in TOC-loaded UI
if re.search(r"string\.format\([^\n]*::::::::80", nav):
    fail("forge pattern in Main-nav3-dyn")
chat = read("Services/Items_ChatLink.lua")
if "InsertItemChatLink" not in chat or "InsertRecipeChatLink" not in chat:
    fail("Items_ChatLink helpers missing")

# Profession matrix: one sample spell per prof id 1..13 from Forever DB
PROF_NAMES = {
    1: "Erste Hilfe", 2: "Schmiedekunst", 3: "Lederverarbeitung", 4: "Alchemie",
    5: "Kräuterkunde", 6: "Kochkunst", 7: "Bergbau", 8: "Schneiderei",
    9: "Ingenieurskunst", 10: "Verzauberkunst", 11: "Angeln", 12: "Kürschnerei",
    13: "Schurken-Gifte",
}
samples = {}
src_tag = {}
for m in re.finditer(
    r"F\[(\d+)\]\s*=\s*\{\s*itemId\s*=\s*(\d+)\s*,\s*prof\s*=\s*(\d+)",
    forever,
):
    sid, item, prof_id = int(m.group(1)), int(m.group(2)), int(m.group(3))
    if prof_id not in samples:
        samples[prof_id] = (sid, item)
        src_tag[prof_id] = "forever"
classic = read("Data/ProfessionDB.lua")
for m in re.finditer(
    r"P\[(\d+)\]\s*=\s*\{\s*itemId\s*=\s*(\d+)\s*,\s*prof\s*=\s*(\d+)",
    classic,
):
    sid, item, prof_id = int(m.group(1)), int(m.group(2)), int(m.group(3))
    if prof_id not in samples:
        samples[prof_id] = (sid, item)
        src_tag[prof_id] = "classic"
# recipeItemForSpell map block
ri_block = ""
if "recipeItemForSpell" in forever:
    ri_block = forever.split("recipeItemForSpell", 1)[-1]
# Gathering professions often have no ProfessionDB craft rows; TOC effects_v1 still loads them.
GATHERING = {5, 11, 12}  # Kräuterkunde, Angeln, Kürschnerei
print("--- Beruf-Stichproben (ProfessionDB forever/classic) ---")
for pid in range(1, 14):
    name = PROF_NAMES[pid]
    if pid not in samples:
        if pid in GATHERING:
            print(f"OK {name}: kein Craft-Spell in ProfessionDB (TOC effects_v1 vorhanden)")
        else:
            fail(f"{name} (prof={pid}): no ProfessionDB spell sample")
    else:
        sid, item = samples[pid]
        ri_m = re.search(rf"\[{sid}\]\s*=\s*(\d+)", ri_block)
        ri = ri_m.group(1) if ri_m else "-"
        print(f"OK {name}: spell={sid} created={item} recipeItemMap={ri} ({src_tag.get(pid)})")

print("---")
print("PASS" if ok else "FAIL")
sys.exit(0 if ok else 1)

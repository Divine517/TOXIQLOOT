# -*- coding: utf-8 -*-
"""Offline smoke: compact sources UX (Variante A + Tooltip B)."""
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


acq = read("Services/ItemAcquisition.lua")
nav = read("UI/Main-nav3-dyn.lua")
rs = read("Services/RecipeSource_Details.lua")

for needle in (
    "Ort unbekannt",
    "GetRecipeAcquisitionView",
    "tipLines",
    "DEFAULT_MAX_NPC",
    "skipRegistry",
    "skipEmpty",
    "hasDrops",
):
    if needle not in acq:
        fail(f"ItemAcquisition missing {needle}")

if "WHITE8x8" in acq and "SetVertexColor" in acq:
    fail("ItemAcquisition must not paint green placeholders")

# Compact recipe vs item distinction in UI
for needle in (
    "ACQ_ROW_H",
    "GetRecipeAcquisitionView",
    "Beute (hergestellt)",
    "skipRegistry = true",
    "acqTipLines",
    "countFitSlots",
    "slotHeight",
):
    if needle not in nav:
        fail(f"Main-nav3-dyn missing {needle}")

# No tall recipe triple-header path
if 'string.format("Rezeptquellen (%d)"' in nav:
    fail("old Rezeptquellen header path still present")
if 'string.format("Hergestellt: %s' in nav:
    fail("old Hergestellt header path still present")
if 'string.format("Rezeptgegenstand: %s' in nav:
    fail("old Rezeptgegenstand header path still present")

if "Ort unbekannt" not in rs:
    fail("RecipeSource_Details should label missing zone as Ort unbekannt")

# Pexmit has no map → must not invent zone in data
npc = read("Data/Crafting/NpcNames_RecipeSources.lua")
m = re.search(r"N\[266901\]=\{([^}]*)\}", npc)
if not m:
    fail("Pexmit 266901 missing from NPC pack")
elif "m=" in m.group(1):
    print("NOTE Pexmit now has map id:", m.group(1))
else:
    print("OK Pexmit has name only (Ort unbekannt expected in UI)")

print("OK compact acquisition API + Nav3 wiring")
print("PASS" if ok else "FAIL")
sys.exit(0 if ok else 1)

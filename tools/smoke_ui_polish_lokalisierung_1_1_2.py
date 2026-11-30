# -*- coding: utf-8 -*-
"""Offline smoke for TOXIQLOOT 1.1.2 - UI polish + German profession group labels.

Checks:
  * every *_effects_v1 group name is German, already mapped, or passes through
  * known EN group names are all covered by Services/ProfessionGroupLabels_deDE.lua
  * 13-profession matrix (groups / en_before / mapped / en_after)
  * acquisition rows no longer paint green WHITE8x8 placeholders
  * expand button uses WoW Plus/Minus textures (no unicode glyph dependency)
  * mats frame repaints its backdrop after SetHeight; opaque title bar
  * ProfessionGroupLabels_deDE.lua in both TOCs after ProfessionNames_deDE.lua

Optional: if `lupa` is installed, changed Lua files are compiled and the label map is
executed for real (Lua syntax + runtime check). Without lupa these steps are skipped.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ok = True

PROFESSIONS = [
    "Alchemy", "Blacksmithing", "Cooking", "Enchanting", "Engineering",
    "FirstAid", "Fishing", "Herbalism", "Leatherworking", "Mining",
    "RoguePoisons", "Skinning", "Tailoring",
]

KNOWN_EN = [
    "Bags", "Specialty Bags", "Cloaks",
    "Leather Helmets", "Leather Pauldrons", "Leather Chestguards", "Leather Bracers",
    "Leather Gauntlets", "Leather Belts", "Leather Legguards", "Leather Boots",
    "Mail Helmets", "Mail Pauldrons", "Mail Chestguards", "Mail Bracers",
    "Mail Gauntlets", "Mail Belts", "Mail Legguards", "Mail Boots",
    "Plate Helmets", "Plate Pauldrons", "Plate Chestguards", "Plate Bracers",
    "Plate Gauntlets", "Plate Belts", "Plate Legguards", "Plate Boots",
    "Armor Kits", "Quivers", "Ammo Pouches",
    "Weapon Stones", "Two-Handed Axes", "Two-Handed Maces", "Two-Handed Swords",
    "One-Handed Axes", "One-Handed Maces", "One-Handed Swords", "Polearms", "Daggers",
    "Fist Weapons", "Shields", "Thrown", "Inert Enchanting Rods",
    "Hoods", "Spaulders", "Robes and Vests", "Bracers", "Gloves", "Belts", "Leggings",
    "Shoes", "Shirts", "Dressed for the Occasion",
    "Parts", "Explosives", "Fireworks", "Consumable Devices", "Devices", "Gadgets",
    "Pets and Guardians", "Cloth Headgear", "Leather Headgear", "Mail Headgear",
    "Plate Headgear", "Ranged Weapons", "Scopes", "Ammunition",
    "Bandages", "Healing Potions", "Curatives", "Smelted Bars", "Poisons",
]

# Tokens that mark a group name as English (word level, case-insensitive).
EN_TOKENS = {
    "bags", "bag", "specialty", "cloaks", "leather", "mail", "plate", "cloth",
    "helmets", "pauldrons", "chestguards", "bracers", "gauntlets", "belts", "legguards",
    "boots", "armor", "kits", "quivers", "ammo", "pouches", "weapon", "weapons", "stones",
    "two-handed", "one-handed", "axes", "maces", "swords", "polearms", "daggers", "fist",
    "shields", "thrown", "inert", "enchanting", "rods", "hoods", "spaulders", "robes",
    "vests", "gloves", "leggings", "shoes", "shirts", "dressed", "occasion", "parts",
    "explosives", "fireworks", "consumable", "devices", "gadgets", "pets", "guardians",
    "headgear", "ranged", "scopes", "ammunition", "bandages", "healing", "potions",
    "curatives", "smelted", "bars", "poisons", "and", "the", "for", "of",
}
GERMAN_CHARS = re.compile(r"[äöüÄÖÜß]")


def fail(msg: str) -> None:
    global ok
    ok = False
    print("FAIL", msg)


def read(rel: str) -> str:
    return (ROOT / rel).read_text(encoding="utf-8", errors="replace")


def is_english(name: str) -> bool:
    if GERMAN_CHARS.search(name):
        return False
    words = re.findall(r"[A-Za-z][A-Za-z\-]*", name)
    return any(w.lower() in EN_TOKENS for w in words)


# --- 1. Label map ---------------------------------------------------------------
labels_src = read("Services/ProfessionGroupLabels_deDE.lua")
MAP = dict(re.findall(r'\[\s*"([^"]+)"\s*\]\s*=\s*"([^"]+)"', labels_src))
if "ns.ProfessionGroupLabels_deDE" not in labels_src:
    fail("ns.ProfessionGroupLabels_deDE not exported")
if "function ns:ProfessionGroupLabel(" not in labels_src:
    fail("ns:ProfessionGroupLabel missing")
print(f"OK label map entries: {len(MAP)}")

for en in KNOWN_EN:
    if en not in MAP:
        fail(f"known EN label not mapped: {en}")
    elif is_english(MAP[en]):
        fail(f"mapped target still English: {en} -> {MAP[en]}")


# --- 2. Group names per profession ---------------------------------------------
NAME_RE = re.compile(r'\bname\s*=\s*"([^"]*)"')
matrix = []
total_en_before = total_mapped = total_groups = 0
unmapped = []
for key in PROFESSIONS:
    path = ROOT / "Data" / "Crafting" / f"{key}_effects_v1.lua"
    if not path.exists():
        fail(f"missing {path.name}")
        continue
    names = NAME_RE.findall(path.read_text(encoding="utf-8", errors="replace"))
    groups = names[1:]  # first name = profession entry
    en_before = [g for g in groups if is_english(g)]
    mapped = [g for g in en_before if g in MAP]
    for g in en_before:
        if g not in MAP:
            unmapped.append((key, g))
    matrix.append((key, len(groups), len(en_before), len(mapped), len(en_before) - len(mapped)))
    total_groups += len(groups)
    total_en_before += len(en_before)
    total_mapped += len(mapped)

print()
print(f"{'Beruf':<16}{'groups':>8}{'en_before':>11}{'mapped':>8}{'en_after':>10}")
for key, n, eb, m, ea in matrix:
    print(f"{key:<16}{n:>8}{eb:>11}{m:>8}{ea:>10}")
print(f"{'SUMME':<16}{total_groups:>8}{total_en_before:>11}{total_mapped:>8}{total_en_before - total_mapped:>10}")
print()
for key, g in unmapped:
    fail(f"unmapped EN group in {key}: {g!r}")
if len(matrix) != 13:
    fail(f"matrix has {len(matrix)} professions, expected 13")


# --- 3. Wiring ------------------------------------------------------------------
nav = read("Services/Nav.lua")
ui = read("UI/Main-nav3-dyn.lua")
if "ProfessionGroupLabel" not in nav:
    fail("Nav.lua does not apply ProfessionGroupLabel")
if not re.search(r"name\s*=\s*groupLabel\(entry,\s*g\.name\)", nav):
    fail("GetEntryGroups name not labelled")
if nav.count("groupName = gname") < 2:
    fail("CollectEntryItems groupName not labelled for both row kinds")
if "ns:ProfessionGroupLabel(name)" not in ui:
    fail("Main-nav3-dyn.lua groupDisplayName does not call ProfessionGroupLabel")
if ui.count("gname = groupDisplayName(gname)") < 3:
    fail("BuildMiddleRows / BuildGroupList / SelectGroup not all labelled")
if "ns:CraftingGroupLabel(gname)" in ui:
    fail("direct CraftingGroupLabel(gname) call left in Main-nav3-dyn.lua")
print("OK label wiring Nav + UI")


# --- 4. Acquisition rows: no green placeholder -------------------------------------
m = re.search(r'slot\.kind == "acq" then(.*?)elseif slot and slot\.kind == "item"', ui, re.S)
if not m:
    fail("acq paint branch not found")
else:
    acq = m.group(1)
    if "WHITE8x8" in acq:
        fail("acq paint still uses WHITE8x8")
    if re.search(r"SetVertexColor\(\s*0\.2\s*,\s*1\s*,\s*0\.6", acq):
        fail("acq paint still sets green vertex color")
    for need in ("row.icon:Hide()", "row.ring:Hide()", "row.dropPct:Hide()", "row.star:Hide()"):
        if need not in acq:
            fail(f"acq paint missing {need}")
    if not re.search(r'row\.name:SetPoint\("LEFT", row, "LEFT", isHeader and (\d+) or (\d+)', acq):
        fail("acq name not indented from row LEFT")
    print("OK acq rows: no WHITE8x8/green, icon+ring+star hidden")
if re.search(r"SetVertexColor\(\s*0\.2\s*,\s*1\s*,\s*0\.6", ui):
    fail("green 0.2/1/0.6 vertex color still present somewhere in Main-nav3-dyn.lua")
m = re.search(r'slot\.kind == "item" and slot\.data then(.*?)if data\.spellId then', ui, re.S)
if not m or "row.icon:Show()" not in m.group(1) or "row.ring:Show()" not in m.group(1):
    fail("item rows do not re-show icon/ring after acq recycle")


# --- 5. Expand button -------------------------------------------------------------
m = re.search(r"local function setExpandGlyph\(b, open\)(.*?)\nend", ui, re.S)
if not m:
    fail("setExpandGlyph not found")
else:
    body = m.group(1)
    if "EXPAND_TEX_MINUS" not in body or "EXPAND_TEX_PLUS" not in body:
        fail("setExpandGlyph does not use Plus/Minus textures")
    if "b.text" in body:
        fail("setExpandGlyph still depends on unicode text glyph")
    if re.search(r"SetBackdropColor\(\s*0\.2\s*,\s*1\s*,\s*0\.6", body):
        fail("expand button still has green glow backdrop")
if 'Interface\\\\Buttons\\\\UI-PlusButton-Up' not in ui or 'Interface\\\\Buttons\\\\UI-MinusButton-Up' not in ui:
    fail("Plus/Minus texture paths missing")
if "\u25b6" in ui or "\u25bc" in ui:
    fail("unicode ▶/▼ still present in Main-nav3-dyn.lua")
print("OK expand button: Plus/Minus textures")


# --- 6. Mats frame border stability ----------------------------------------------------
lines = ui.splitlines()
mats_sets = 0
for i, ln in enumerate(lines):
    if re.search(r"\b(f|matsFrame):SetHeight\(", ln):
        mats_sets += 1
        window = "\n".join(lines[i + 1:i + 4])
        if not re.search(r"T\.Paint\((f|matsFrame),", window):
            fail(f"line {i + 1}: mats SetHeight without following T.Paint")
if mats_sets == 0:
    fail("no mats SetHeight found")
for need in ("matsFrame.titleBg", "MATS_TITLE_H = 44", "SetPoint(\"TOPLEFT\", 8, -(MATS_TITLE_H + 4))",
             "matsFrame.close:SetFrameLevel("):
    if need not in ui:
        fail(f"mats frame missing: {need}")
for keep in ("saveMatsFramePos()", "applyMatsFramePos(f)", "matsMaxHeight(f)", "matsOnWheel",
             "matsFrame:Hide()"):
    if keep not in ui:
        fail(f"mats feature lost: {keep}")
print(f"OK mats frame: {mats_sets} SetHeight -> T.Paint, opaque title bar, close above")


# --- 7. TOC ---------------------------------------------------------------------
for toc_name in ("TOXIQLOOT.toc", "TOXIQLOOT_Forever.toc"):
    toc = read(toc_name)
    if "## Version: 1.1.2" not in toc:
        fail(f"{toc_name}: version != 1.1.2")
    a = toc.find("Services\\ProfessionNames_deDE.lua")
    b = toc.find("Services\\ProfessionGroupLabels_deDE.lua")
    if b < 0:
        fail(f"{toc_name}: ProfessionGroupLabels_deDE.lua missing")
    elif a < 0 or b < a:
        fail(f"{toc_name}: ProfessionGroupLabels_deDE.lua not after ProfessionNames_deDE.lua")
    elif b > toc.find("UI\\Main-nav3-dyn.lua"):
        fail(f"{toc_name}: labels must load before UI")
print("OK TOC (both) contain ProfessionGroupLabels_deDE.lua")


# --- 8. Optional Lua compile + runtime via lupa -------------------------------------------
try:
    import lupa  # type: ignore
except ImportError:
    lupa = None
if lupa is None:
    print("SKIP lua compile/runtime (pip install lupa to enable)")
else:
    lua = lupa.LuaRuntime(unpack_returned_tuples=True)
    for rel in ("Services/ProfessionGroupLabels_deDE.lua", "Services/Nav.lua", "UI/Main-nav3-dyn.lua",
                "Data/CraftingGroupLabels_deDE.lua"):
        src = read(rel)
        res = lua.eval("function(s, n) local f, e = load(s, n) if f then return true end return e end")(src, rel)
        if res is not True:
            fail(f"lua compile {rel}: {res}")
    run = lua.eval("""
      function(src_labels, src_crafting, src_nav)
        local ns = {}
        assert(load(src_crafting, "crafting"))("TOXIQLOOT", ns)
        assert(load(src_labels, "labels"))("TOXIQLOOT", ns)
        assert(load(src_nav, "nav"))("TOXIQLOOT", ns)
        local entry = { id = "LW", category = "crafting", name = "Lederverarbeitung", groups = {
          { id = 1, name = "Bags", items = { { spellId = 1 } } },
          { id = 2, name = "Parts", items = { { itemId = 5 } } },
          { id = 3, name = "Wirkung unbekannt", items = {} },
        } }
        ns.GetItemSources = function() return {} end
        local g = ns:GetEntryGroups(entry)
        local rows = ns:CollectEntryItems(entry)
        local dungeon = { id = "D", category = "dungeons", groups = { { id = 1, name = "Bags", items = {} } } }
        return g[1].name, g[2].name, g[3].name, rows[1].groupName, rows[2].groupName,
               ns:ProfessionGroupLabel(ns:ProfessionGroupLabel("Parts")),
               ns:GetEntryGroups(dungeon)[1].name, ns:ProfessionGroupLabel("Oil")
      end
    """)
    got = run(read("Services/ProfessionGroupLabels_deDE.lua"), read("Data/CraftingGroupLabels_deDE.lua"),
              read("Services/Nav.lua"))
    want = ("Taschen", "Teile", "Wirkung unbekannt", "Taschen", "Teile", "Teile", "Bags", "Öle")
    if tuple(got) != want:
        fail(f"lua runtime labels {got} != {want}")
    else:
        print("OK lua compile (4 files) + runtime: Bags->Taschen, Parts->Teile (idempotent), "
              "dungeon untouched, CraftingGroupLabel fallback")


print()
print("SMOKE", "PASS" if ok else "FAIL")
sys.exit(0 if ok else 1)

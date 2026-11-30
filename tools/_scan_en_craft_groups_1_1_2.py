# -*- coding: utf-8 -*-
"""Scan *_effects_v1.lua group names for English labels."""
from __future__ import annotations
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / "Data" / "Crafting"
files = sorted(ROOT.glob("*_effects_v1.lua"))

EN_HINT = re.compile(
    r"\b(Leather|Mail|Plate|Helmets?|Pauldrons|Chestguards?|Bracers|Gauntlets|"
    r"Belts|Legguards|Boots|Bags|Cloaks|Armor|Kits|Weapon|Stones|Axes|Polearms|"
    r"Quivers|Gloves|Robes|Vests|Hoods|Spaulders|Shoes|Shirts|Specialty|Shields|"
    r"Oils|Elixirs|Potions|Transmutes|Bandages|Guns|Scopes|Devices|Trinkets|"
    r"Bombs|Ammo|Bolts|Cloth|Enchant|Rods|Wands|Fishing|Poisons|Skins|Ores|"
    r"Bars|Smelting|Two-Handed|One-Handed|Daggers|Swords|Maces|Thrown|Misc|"
    r"Other|Unknown|Items|Materials|Reagents|Helms|Shoulders|Chest|Legs|"
    r"Feet|Hands|Wrist|Waist|Head|Back|Neck|Finger|Trinket|Consumable|"
    r"Pattern|Plans|Formula|Schematic|Manual|Recipe|Camping|Devices|"
    r"Explosives|Goggles|Parts|Scope|Bullet|Arrow|Thrown|Fireworks|"
    r"Thread|Bolt|Cloth|Boots|Bracer|Belt|Pants|Coat|Cap|Tunic|"
    r"Dressed for the Occasion|Specialty Bags|Armor Kits|Weapon Stones)\b",
    re.I,
)
DE_HINT = re.compile(
    r"(Leder|Panzer|Platten|Helme|Schultern|Brust|Armschienen|Handschuhe|"
    r"Gürtel|Beine|Stiefel|Taschen|Umhänge|Rüstung|Waffen|Zweihand|Einhand|"
    r"Äxte|Stangenwaffen|Köcher|Tränke|Elixiere|Öle|Verband|Sonstiges|"
    r"Reagenzien|Lager|Wirkung|unbekannt|Weitere|Rezepte|Kategorie|"
    r"Geräte|Bandagen|Schusswaffen|Sprengstoff|Stoffe|Verzauber)",
    re.I,
)

all_en = {}
for f in files:
    text = f.read_text(encoding="utf-8", errors="replace")
    names = re.findall(r'^\s*name\s*=\s*"([^"]+)"', text, re.M)
    groups = names[1:]  # skip profession title
    en = []
    for n in groups:
        if DE_HINT.search(n) and not EN_HINT.search(n):
            continue
        if EN_HINT.search(n):
            en.append(n)
        elif re.fullmatch(r"[A-Za-z0-9 /'&\-]+", n) and not DE_HINT.search(n):
            if n.lower() not in {"sonstiges"}:
                en.append(n)
    print(f"{f.stem}: groups={len(groups)} en={len(en)}")
    for n in en:
        print(f"  EN\t{n}")
        all_en[n] = all_en.get(n, 0) + 1
print("--- UNIQUE EN", len(all_en))
for n, c in sorted(all_en.items(), key=lambda x: (-x[1], x[0])):
    print(f"{c}\t{n}")

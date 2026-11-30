# Forever Profession Audit

Build: Wago/Client **1.60.1.71037**
Filter: SkillLineAbility ∩ craft skills; recipe-like = has reagents OR create-item OR already in TOXIQLOOT.

| Beruf | Wago SLA | Recipe-like | In Modul | Fehlend (recipe-like) | Forever-Range fehlend |
|---|---:|---:|---:|---:|---:|
| Erste Hilfe | 40 | 32 | 27 | 5 | 3 |
| Schmiedekunst | 526 | 506 | 428 | 78 | 34 |
| Lederverarbeitung | 616 | 592 | 501 | 91 | 41 |
| Alchemie | 212 | 202 | 112 | 90 | 79 |
| Kräuterkunde | 17 | 3 | 0 | 3 | 3 |
| Kochkunst | 141 | 133 | 124 | 9 | 6 |
| Bergbau | 33 | 18 | 12 | 6 | 6 |
| Schneiderei | 486 | 471 | 402 | 69 | 32 |
| Ingenieurskunst | 295 | 275 | 234 | 41 | 22 |
| Verzauberkunst | 273 | 262 | 212 | 50 | 39 |
| Angeln | 14 | 3 | 0 | 3 | 3 |
| Kürschnerei | 12 | 3 | 0 | 3 | 3 |

## Enchanting – fehlende recipe-like Spells (Sample)
- `430409` Blackfathom Mana Oil (reagents=True, create=True)
- `435481` Enchant Weapon - Dismantle (reagents=True, create=False)
- `435903` Enchant Chest - Retricutioner (reagents=True, create=False)
- `439134` Greater Mystic Wand (reagents=True, create=True)
- `439156` Sigil of Innovation (reagents=True, create=True)
- `446243` Sigil of Living Dreams (reagents=True, create=True)
- `448624` Scroll of Spatial Mending (reagents=True, create=True)
- `463866` Sigil of Flowing Waters (reagents=True, create=True)
- `463869` Conductive Shield Coating (reagents=True, create=True)
- `463871` Enchant Shield - Law of Nature (reagents=True, create=False)
- `471400` Magnificent Trollshine (reagents=True, create=True)
- `1213593` Speedstone (reagents=True, create=True)
- `1213595` Tear of the Dreamer (reagents=True, create=True)
- `1213598` Lodestone of Retaliation (reagents=True, create=True)
- `1213600` Enchanted Stopwatch (reagents=True, create=True)
- `1213603` Ruby-Encrusted Broach (reagents=True, create=True)
- `1213607` Scroll: Wrath of the Swarm (reagents=True, create=True)
- `1213610` Enchanted Repellent (reagents=True, create=True)
- `1213616` Enchant Chest - Living Stats (reagents=True, create=False)
- `1213622` Enchant Gloves - Holy Power (reagents=True, create=False)
- `1213626` Enchant Gloves - Arcane Power (reagents=True, create=False)
- `1213628` Enchanted Prayer Tome (reagents=True, create=True)
- `1213633` Enchanted Totem (reagents=True, create=True)
- `1213635` Enchanted Mushroom (reagents=True, create=True)
- `1216005` Libram of Righteousness (reagents=True, create=True)
- `1216007` Libram of the Exorcist (reagents=True, create=True)
- `1216010` Libram of Sanctity (reagents=True, create=True)
- `1216014` Totem of Pyroclastic Thunder (reagents=True, create=True)
- `1216016` Totem of Thunderous Strikes (reagents=True, create=True)
- `1216018` Totem of Flowing Magma (reagents=True, create=True)
- `1216020` Idol of Sidereal Wrath (reagents=True, create=True)
- `1216022` Idol of Feline Ferocity (reagents=True, create=True)
- `1216024` Idol of Ursin Power (reagents=True, create=True)
- `1217189` Enchant Bracer - Spell Power (reagents=True, create=False)
- `1217203` Enchant Bracer - Agility (reagents=True, create=False)
- `1219577` Enchant Off-Hand - Superior Intellect (reagents=True, create=False)
- `1219578` Enchant Off-Hand - Excellent Spirit (reagents=True, create=False)
- `1219579` Enchant Off-Hand - Wisdom (reagents=True, create=False)
- `1219580` Enchant 2H Weapon - Spellblasting (reagents=True, create=False)
- `1219581` Enchant Shield - Excellent Stamina (reagents=True, create=False)
- … +10

## Enchanting merge
- Wrote `Enchanting_complete.lua`
- Newly integrated recipe-like spells: **50**
- Rejected: **0**
- Forever skill-band groups folded into slot groups (Waffe/Umhang/…).

### Neu integriert (Sample)
- `430409` → `oil` – Blackfathom Mana Oil
- `435481` → `waffe_verbesserungen` – Enchant Weapon - Dismantle
- `435903` → `brust_verbesserungen` – Enchant Chest - Retricutioner
- `439134` → `zauberst_be` – Greater Mystic Wand
- `439156` → `sonstiges` – Sigil of Innovation
- `446243` → `sonstiges` – Sigil of Living Dreams
- `448624` → `sonstiges` – Scroll of Spatial Mending
- `463866` → `sonstiges` – Sigil of Flowing Waters
- `463869` → `schild_verbesserungen` – Conductive Shield Coating
- `463871` → `schild_verbesserungen` – Enchant Shield - Law of Nature
- `471400` → `sonstiges` – Magnificent Trollshine
- `1213593` → `sonstiges` – Speedstone
- `1213595` → `sonstiges` – Tear of the Dreamer
- `1213598` → `sonstiges` – Lodestone of Retaliation
- `1213600` → `sonstiges` – Enchanted Stopwatch
- `1213603` → `sonstiges` – Ruby-Encrusted Broach
- `1213607` → `sonstiges` – Scroll: Wrath of the Swarm
- `1213610` → `sonstiges` – Enchanted Repellent
- `1213616` → `brust_verbesserungen` – Enchant Chest - Living Stats
- `1213622` → `h_nde_verbesserungen` – Enchant Gloves - Holy Power
- `1213626` → `h_nde_verbesserungen` – Enchant Gloves - Arcane Power
- `1213628` → `sonstiges` – Enchanted Prayer Tome
- `1213633` → `sonstiges` – Enchanted Totem
- `1213635` → `sonstiges` – Enchanted Mushroom
- `1216005` → `sonstiges` – Libram of Righteousness

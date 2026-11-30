# TOXIQLOOT 1.1.2 – Herstellbare Sets (V1) Abschluss

**Stand:** 2026-11-24  
**Version:** 1.1.2 (lokal, kein Release/Commit)  
**Backup:** `_backup_herstellbare_sets_2026-11-24`

## Ziel

Zwei Einstiege, eine Datenbasis:

1. **Sammlungen → Herstellbare Sets** (Hauptweg BiS/Raider)
2. **Beruf → Set · …** Gruppen unter Schmiede / Leder / Schneiderei (Nebenweg Craft)

Drop-Sets (MiscSets / TierSets / DungeonSets) bleiben unverändert.

## Umsetzung

| Datei | Rolle |
|-------|--------|
| `Data/Crafting/CraftableSets_v1.lua` | Katalog (82 Sets, 575 Spell-/Item-Paare) |
| `Services/CraftableSets.lua` | Registry: Collections-Entry + Beruf-Injection bei `BuildIndexes` |
| `tools/_build_craftable_sets_v1.py` | Generator – nur ProfessionDB-belegte IDs |
| TOC (beide) | Service + Katalog geladen |

### Katalog-Inhalt

- **Classic:** Teufelssaurier, Drachenschuppen, Vulkanisch, Eisenfeder, Sturmschleier, Lebendig, Schimären, Schwerer Skorpid, Schildkrötenschuppe, Imperiale Platte, Dunkeleisen-Rüstung, Blutreben, Teufelsstoff, Bluttiger, Fledermaushaut, Holzschlundfeste u. a.
- **Forever:** Set-Gruppen aus `Blacksmithing.lua` / `Leatherworking.lua` / `Tailoring.lua` (`forever_*_set`), Spell-IDs nur wenn in ProfessionDB / Forever-DB vorhanden.
- Keine erfundenen Spell- oder Item-IDs.

### Navigation

- Collections-Gruppen: `Platte · …` / `Panzer · …` / `Leder · …` / `Stoff · …` / `Gemischt · …`
- Beruf: Gruppen `Set · <Name>` vorne in der Mid-Liste (ohne `*_effects_v1` Rohdaten zu ändern)
- Klickverhalten unverändert (Mats / Expand / Shift-Chatlink)

## Tests

```text
py tools/smoke_herstellbare_sets_1_1_2.py
py tools/smoke_herstellbare_sets_runtime_1_1_2.py
```

Statischer Smoke: alle Katalog-Spells in ProfessionDB*, TOC verdrahtet, keine MiscSets-Vermischung.

## Ingame-Checkliste (Divine517)

1. `/tox` → Sammlungen → **Herstellbare Sets** → z. B. Leder · Teufelssaurier → 2 Teile, Mats/Quellen wie bei Beruf-Rezepten
2. Berufe → Lederverarbeitung → Mid-Gruppen beginnen mit **Set · …**
3. Berufe → Schmiedekunst → Forever-Set-Gruppen sichtbar
4. MiscSets / Tier-Sets unverändert (keine Craft-Labels dort)

## Grenzen V1

- Kein TomTom / Koordinaten
- Kein neuer Sidebar-Haupt-Reiter
- Kein Commit / Push / Curse/WoWUp-Release
- Felcloth auf Kern-Rüstungsteile begrenzt; Red Dragonscale 1 Teil (DB-belegt)

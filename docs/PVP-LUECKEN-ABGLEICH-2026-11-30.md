# PvP-Lückenabgleich vs AtlasLoot Classic Forever (2026-11-30)

**Quelle:** `AtlasLootClassic_PvP/data.lua` (GPLv2) · **Methode:** TOC last-wins Registry · keine erfundenen IDs.

## Befund (vor Fix)

| Eintrag | Problem |
|---|---|
| **ForeverMounts** | Leer (0) – AL hat 10 Reittiere (identisch mit `PvPMounts`) |
| **ForeverInsignia** | Leer (0) – AL hat kein Forever-Insignia-Table; klassische `Insignia` (16) war ok |
| **ForeverWeapons** | 36 vs AL 44 → **8 IDs** fehlten |
| **ForeverArmor** | 487 vs AL 68 (CreatePVPPage reicher) → **3 Misc-IDs** aus AL `ForeverArmor` fehlten |
| AV / AB / WSG / Armor / Weapons / ClassSets / PvPMounts / Insignia | **0 fehlend** gegen AL-Itemzeilen |
| AL `ForeverSets` | Set-IDs (keine Item-IDs) – nicht 1:1 in ClassSets; Item-Sets sitzen in ForeverArmor |

## Fix (neue Dateien, TOC last-wins)

- `ForeverMounts_complete_2026_11_30.lua` – 10 AL-Mounts (A/H)
- `ForeverInsignia_complete_2026_11_30.lua` – 16 AL-Insignien (A/H)
- `ForeverWeapons_complete_algap_2026_11_30.lua` – 36 + 8 AL-Gaps
- `ForeverArmor_complete_algap_2026_11_30.lua` – + Misc `272698`, `274444`, `274445`

## Nicht angefasst

- Darkspear/Theramore complete (bereits verifiziert 2026-11-23)
- Kein Wowhead-Scrape
- ForeverSets-SetIDs bleiben Set-Modell (kein Blind-Import als Items)

# Inventur-Follow-up (Non-Crafting)

Nach Abschluss der Explore-Inventur. Abgleich mit dem Stand nach Berufs-Neuordnung.

Quellen: Inventur-Agenten [Non-crafting inventory](67737d9a-e4ca-4bb9-89b7-a8980a6a50f8), [Non-crafting gaps](ddffdbf0-2cf3-4f60-8128-93ade156c8d9).

## Bereits vor Inventur-Ende erledigt

| Thema | Stand jetzt |
|---|---|
| Theramore / Darkspear `_v2` ungenutzt | TOC lädt `Forever_Theramore_complete.lua` (**21**) und `Forever_Darkspear_complete.lua` (**13**); Install gespiegelt |
| PvP Armor/Weapons | weiterhin `*_complete` (487 / 36) |
| Catalog Crafting-Zähler | `Data/Catalog.lua` auf Spell-Schwerpunkt aktualisiert |

## Bestätigte offene Lücken (keine IDs erfunden)

| Bereich | Befund | Status |
|---|---|---|
| ForeverMounts / ForeverInsignia | 0 IDs; auch ALfull leer | **UNKNOWN** / incomplete |
| Theramore / Darkspear vs Guide ~51 | 21 / 13 geladen; Rest ohne verifizierte Vendor-IDs | **PARTIAL** |
| PRICE / FactionID | in allen 9 Fraktionsdateien abwesend | **PARTIAL** (Schema offen) |
| Forever-Raids | `BarrowDeepsRaid`, `MountHyjal`, `OnyxiasLairNew` = **0** Loot (AL-Platzhalter) | **FAIL** Daten / Dateien geladen |
| Weltbeute | nur `WorldBosses` (62 unique) | **PARTIAL** |
| Forever-Dungeons | 9/9 geladen, mit Loot (~194 refs) | **PASS** Dateien |
| Sammlungen | 27/27 geladen | **PASS** Dateien |
| ~39 unresolved AL-IDs | Sets/Maps/SoD-Fragmente | dokumentiert, nicht geraten |

## Keine weiteren Code-Änderungen in diesem Follow-up

Loot für leere Forever-Raids und PvP-Mounts/Insignien bleibt aus, bis unabhängige Quellen IDs liefern.

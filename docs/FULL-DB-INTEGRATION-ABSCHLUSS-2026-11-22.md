# TOXIQLOOT – Vollständige Datenbankintegration – Abschlussbericht

Datum: 2026-11-22  
Projekt: `C:\Users\Divin\WoW Addon\TOXIQLOOT\`  
Installation: `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\`  
**HARD STOP** – keine Veröffentlichung

## Ergebnisbewertung

| Bereich | Status | Kurz |
|---|---|---|
| AtlasLoot Classic Forever (Runtime-Loot) | **PASS** | Alle 104 `data["…"]`-Einträge übernommen; 0 fehlende Entries |
| Shared-Refs (KEYS, T1–T3, AQ_*, DM_BOOKS) | **PASS** | Aufgelöst und in Gruppen eingebunden |
| Item-Abdeckung (Loot, SET-aware) | **PARTIAL ~99,4 %** | 39 Restnummern: überwiegend Set-IDs ohne ItemSet-Daten / Map-IDs / SoD-Fragmente |
| TBC-Module (`data-tbc.lua`) | **N/A (korrekt ausgeschlossen)** | In Forever-TOC gelistet, aber `GameVersion_LT(BC) → return` |
| Wowhead Forever Ergänzungen | **PARTIAL / BLOCKED** | Guides geprüft; vollständige Theramore/Darkspear-IDs nicht rechtmäßig maschinell holbar |
| UI Magenta / unsichtbare Zeilen | **PASS** (Code) | Icon-Fallback gegen `0`/leer; Fragezeichen statt Magenta |
| Deutsche Namen | **PARTIAL** | UI + Klassik + verifizierte Forever-Namen (z. B. Die Halle der Thanen) |
| Ingame-Gesamtbestätigung | **UNKNOWN** | Auftraggeber-Test nach `/reload` ausstehend |
| **Gesamtauftrag** | **PARTIAL** | Maximal nachweisbare AL-Classic-Forever-Lootintegration; keine 100 %-Behauptung |

---

## Gegenüberstellung

| Metrik | AtlasLoot Classic Forever (Runtime) | TOXIQLOOT vor dieser Phase | TOXIQLOOT nachher |
|---|---|---|---|
| Einträge (Loot-Module) | 104 | 107* | **107** |
| Unique Items (Loot) | 6.088 (SET-aware Extraktion) | 6.241 | **6.272** |
| Item-Links | – | 8.081 | **8.230** |
| Gruppen | – | 803 | **812** |
| Entry-Abdeckung | – | – | **104/104 (100 %)** |
| Item-Abdeckung | – | – | **~99,4 %** |

\* inkl. synthetisch Keys + Forever_Theramore/Darkspear

### Nach Kategorie (nachher)

| Kategorie | Einträge | Gruppen | Links | Unique |
|---|---|---|---|---|
| dungeons | 34 | 372 | 2.487 | 1.780 |
| raids | 10 | 105 | 1.433 | 980 |
| crafting | 12 | 184 | 2.144 | 2.141 |
| factions | 9 | 29 | 158 | 155 |
| pvp | 14 | 39 | 649 | 641 |
| collections | 27 | 77 | 1.234 | 1.165 |
| world | 1 | 6 | 125 | 62 |

---

## Was integriert wurde

### AtlasLoot-Quellen (Forever-Runtime)

Verarbeitet:

- `AtlasLootClassic_DungeonsAndRaids/data.lua`
- `AtlasLootClassic_Crafting/data.lua`
- `AtlasLootClassic_Factions/data.lua`
- `AtlasLootClassic_PvP/data.lua`
- `AtlasLootClassic_Collections/data.lua`
- `AtlasLootClassic/Data/ItemSet.lua` (SET-Expansion)

Shared ExtraLists neu/vollständig:

| Ref | Wirkung |
|---|---|
| KEYS | Schlüssel-Gruppen + Sammlung Keys |
| T1_SET / T2_SET / T3_SET | echte Tier-Teile statt Set-IDs |
| AQ_SCARABS / AQ_ENCHANTS / AQ_OPENING | an AQ20/AQ40 angehängt |
| DM_BOOKS | an Düsterbruch angehängt |

### Bewusst nicht als Forever-Loot übernommen

| Quelle | Grund |
|---|---|
| `data-tbc.lua` (alle Module) | Läuft auf Classic Forever nicht (`GameVersion` Gate) |
| `forever.lua` | Nicht in Forever-TOC; Inhalt bereits in `data.lua` |
| `PVP_RANKS` | ICON_ITTYPE (Rang-Texturen), keine Gegenstandsbeute |
| `droprate.lua` | Drop-Raten-Metadaten, keine ItemDB-Entries |
| `SubAreaIDs` | Karten-/Gebiets-IDs, keine Items |

---

## Wowhead Forever

Geprüft: Forever-Landing, PvP-Overview, Fraktionen 2798/2799, MaxDPS/TavernForever-Guides (Theramore ~51 Rewards, Darkspear spiegelbildlich).

**Ergänzt in TOXIQLOOT:** bestehende manuelle IDs Theramore (19) / Darkspear (7), Status `unconfirmed`.

**Nicht ergänzt:** restliche ~50 Vendor-Items je Fraktion – öffentliche Seiten liefern Namen/Rufstufen, aber **keine vollständige, rechtmäßig maschinell nutzbare Item-ID-Liste** (Wowhead-Timeouts/Blocks). Keine erfundenen IDs.

---

## UI-Korrekturen (Darstellbarkeit)

1. `Services/Items.lua` – `ItemIcon`: `0` / leer → QuestionMark (kein Magenta).  
2. `UI/Main-nav2.lua` – `PaintItems`: immer gültige Texture + sichtbarer Name (`Item <id>` Fallback).  
3. Navigation unverändert (Nav 2.0 geschützt).

---

## Deutsche Bezeichnungen

- UI-Chrome und Kategorien: DE  
- Klassische Instanzen/Raids/Berufe/Fraktionen: DE-Fallbacks  
- Verifiziert aus Client-Tooltip: **Die Halle der Thanen**  
- AQ-ExtraListen: Ahn'Qiraj-Skarabäen / -Verzauberungen / AQ-Öffnung  
- Weitere Forever-Eigennamen ohne Client-Nachweis: EN belassen  

---

## Prüfungen

| Prüfung | Ergebnis |
|---|---|
| `compare_full_coverage_v2.py` | Entries 104/104; Items ~99,4 % |
| `validate_db.py` | PASS |
| `validate_phase3.py` | PASS |
| `check_nav_p0.py` | PASS |
| `compare_al_tox.py` (Stichproben Forever) | PASS |
| Installation gespiegelt | PASS (`uniqueItems = 6272`) |
| Ingame nach Fixes | **ausstehend** |

Artefakte: `tools/full_coverage_report_v2.json`, `tools/last_conversion.json`

---

## Verbleibende Lücken (einzeln)

1. Unaufgelöste Set-IDs ohne CLASSIC ItemSet-Daten (kleine Nummern in Sample).  
2. Theramore/Darkspear: nur Teilmenge der Vendorliste.  
3. Preis-/Ruf-Felder als strukturierte Metadaten noch nicht durchgängig im Datenmodell (AtlasLoot PRICE_EXTRA).  
4. Forever-Eintragsnamen teils EN.  
5. Ingame-Bestätigung Magenta-Fix / Gruppenfilter nach `/reload`.

---

## Abnahmekriterium (ehrlich)

Für **jeden unterstützten AtlasLoot-Classic-Forever-Laufzeit-Eintrag** (`data["…"]` in den fünf Classic-`data.lua`): **übernommen** (0 fehlende Entries).

Für **jeden Loot-Gegenstand** aus diesen Tabellen inkl. Shared-Sets: **~99,4 %** nachweisbar in TOXIQLOOT; Rest dokumentiert (keine stillen Auslassungen von ganzen Modulen).

**Keine** Behauptung einer vollständig geschlossenen Forever-Wirtschafts-/Wowhead-Datenbank.

---

## HARD STOP

Technisch geprüfte Version installiert.  
Kein GitHub/CurseForge-Publish.  
Nächster Schritt: Ingame `/reload` und Stichproben (Halle der Thanen, AQ40-Extras, Alchemie-Fläschchen, Stratholme).

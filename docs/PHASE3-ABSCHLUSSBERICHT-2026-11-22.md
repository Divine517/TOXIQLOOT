# TOXIQLOOT Phase 3 – Abschlussbericht

Datum: 2026-11-22  
Projekt: `C:\Users\Divin\WoW Addon\TOXIQLOOT\`  
Installation: `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\`  
Status: **HARD STOP** (keine Veröffentlichung)

## Ergebnisbewertung

| Bereich | Bewertung | Kurzbegründung |
|---|---|---|
| Forever-Reiter entfernt + Umsortierung | **PASS** | Kategorie `forever` entfernt; Inhalte in Instanzen/Schlachtzüge/PvP/Sammlungen/Welt |
| Shared-Sets (KEYS, T1/T2/T3) | **PASS** | ExtraList-Refs aufgelöst; ItemSet-Expansion; Keys-Sammlung ergänzt |
| AtlasLoot-Lückenanalyse | **PARTIAL** | DnR/Crafting/Factions/PvP/Collections abgeglichen; ForeverInsignia leer (Quelle leer) |
| Wowhead-Forever-Abgleich | **PARTIAL** | Öffentliche Guides/Fraktionsseiten geprüft; keine vollständige DB-Übernahme |
| Deutsche Lokalisierung | **PARTIAL** | UI + Kategorien + klassische Namen DE; Forever-Eigennamen teils EN belassen |
| Navigation 2.0 Schutz | **PASS** | Statische P0/Phase3-Checks PASS; kein UI-Umbau |
| Ingame-Bestätigung | **UNKNOWN** | Steht beim Auftraggeber aus |
| Gesamte Phase 3 | **PARTIAL** | Daten deutlich vollständiger, aber keine vollständige Forever-Abdeckung behauptet |

---

## Datenbank vorher und nachher

Baseline (bestätigt vor Phase 3): 106 Einträge · 789 Gruppen · 6.853 Verknüpfungen · 5.880 Unique Items.

| Bereich | Vorher | Nachher | Noch fehlend |
|---|---|---|---|
| Instanzen (Einträge) | 25 | 34 | unbekannt (Wowhead-Forever-Gesamt nicht enumerierbar) |
| Schlachtzüge (Einträge) | 8* | 10 | unbekannt |
| Welt (Weltbosse) | 0 (lag unter Raids) | 1 | unbekannt |
| Bosse / Beutegruppen (DnR+Welt, grob) | ~367** | ~422 boss-ähnlich / 468 Gruppen DnR | unbekannt |
| Gegenstände (unique) | 5.880 | 6.241 | unbekannt |
| Gegenstandszuordnungen (Links) | 6.853 | 8.081 | – |
| Berufsrezepte (Crafting-Links) | 2.144 | 2.144 | unbekannt vs Wowhead |
| Fraktionen (Einträge) | 9 | 9 | Forever-Fraktionen Darkspear/Theramore liegen unter PvP |
| PvP-Belohnungen (Links) | 470 | 649 | Darkspear/Theramore nur Teilmenge (19+7 IDs) vs ~52/Seite in Guides |
| Sammlungen (Einträge) | 25 | 27 (+Keys, +TarnishedUndermineReal) | – |
| Forever-Kategorie | 17 | **0** | – |

\* Vorher inkl. WorldBosses unter `raids`.  
\*\* Annäherung aus vorherigen Gruppenzahlen; keine getrennte Boss-Zählung historisch.

### Katalog nach Kategorie (nachher)

| Kategorie | Einträge | Gruppen | Links | Unique |
|---|---|---|---|---|
| dungeons | 34 | 369 | 2.430 | 1.764 |
| raids | 10 | 99 | 1.341 | 945 |
| crafting | 12 | 184 | 2.144 | 2.141 |
| factions | 9 | 29 | 158 | 155 |
| pvp | 14 | 39 | 649 | 641 |
| collections | 27 | 77 | 1.234 | 1.165 |
| world | 1 | 6 | 125 | 62 |
| **Summe** | **107** | **803** | **8.081** | **6.241** |

Delta vs Baseline: **+1 Eintrag**, **+1.228 Links**, **+361 Unique**. Anstieg durch Shared-Set-Expansion und KEYS, nicht durch erfundene IDs.

---

## Forever-Inhalte neu einsortiert

| ID | Neue Kategorie |
|---|---|
| TheHallOfThanes, TheRuinsOfLordaeron, ExcavationSiteWetlands, TheCityOfDalaran, TheDrownedCity, TheKrolDokStronghold, TheAlcazPrison, TheBlackmawHold, ShapersTerrace | dungeons / Instanzen |
| MountHyjal, BarrowDeepsRaid, OnyxiasLairNew | raids / Schlachtzüge |
| ForeverArmor, ForeverWeapons, ForeverMounts, ForeverInsignia, Forever_Theramore, Forever_Darkspear | pvp |
| TarnishedUndermineReal | collections |
| WorldBosses | world / Welt |
| Keys (neu aus shared KEYS) | collections |

Beziehungen Instanz→Boss→Items bleiben erhalten (LevelRange inkl. Forever-Dungeons für Sortierung).

---

## AtlasLoot: was fehlte / ergänzt wurde

### Shared-Set-Referenzen

| Ref | Maßnahme |
|---|---|
| `KEYS` | Als ExtraList-Gruppe „Schlüssel“ in betroffenen Instanzen; zusätzlich Sammlung `Keys` |
| `T1_SET` | Über `AtlasLootClassic/Data/ItemSet.lua` zu echten Item-IDs expandiert (z. B. Molten Core) |
| `T2_SET` | Expandiert (Blackwing Lair) |
| `T3_SET` | Expandiert (Naxxramas) |
| `TierSets` (Collections) | Set-IDs (203…) → echte Tier-Teile (z. B. 16808…); 270 Item-Links |

Konverter nutzt 435 CLASSIC ItemSet-Einträge. Runtime bleibt **ohne** `_G.AtlasLoot`.

### Weitere AtlasLoot-Befunde

- `ForeverInsignia`: in der Quelle ohne Items → Status `incomplete` (kein erfundenes Auffüllen).
- Hyjal / Barrow Deeps / Onyxia Forever: wie in AtlasLoot vorhanden übernommen (teilweise stubs/unvollständig in Quelle).
- Manual-PvP Theramore/Darkspear: bestehende verifizierte IDs belassen; **nicht** auf ~52 Items/Fraktion aufgefüllt ohne belegte IDs.

---

## Wowhead Forever

Geprüft (öffentlich, ohne DB-Scraping):

- https://www.wowhead.com/forever/ (Launch-/Übersichtsseite; wenig strukturierte Loot-DB)
- PvP-Overview-Guide: Darkspear Islands, Rufstufen, Beispielbelohnungen
- Fraktionen: Darkspear Raiders (2798), Theramore Expeditionary Force (2799)
- Sekundärguides (conquestcapped / wowforevertierlist): Vendor-Standorte, ~52 Items/Seite

**Nicht automatisiert übernommen:** vollständige Wowhead-Itemlisten (Zugriff/ToS; Fraktionsseite lieferte zeitweise 500).

Lücken bleiben: vollständige Darkspear/Theramore-Vendorlisten, ggf. weitere Forever-Weltinhalte außerhalb AtlasLoot.

---

## Deutsche Lokalisierung

Ersetzt/vereinheitlicht u. a.:

- Hauptnav: Instanzen, Schlachtzüge, Berufe, Fraktionen, PvP, Sammlungen, Welt (ohne Forever)
- Berufe: Ingenieurskunst, Alchemie, …
- Gruppen: Rüstung, Waffen, Feuerwerk, Schlüssel, Tier-n-Sets, Rufstufen
- Klassische Instanzen/Raids/Fraktionen: deutsche Fallback-Namen (z. B. Geschmolzener Kern, Pechschwingenhort)
- UI-Chrome (`Locale/deDE.lua`): Suche, Zurücksetzen, Alle Gruppen, …

**Weiterhin EN (keine improvisierten Eigennamen):** u. a. Hall of Thanes, The Alcaz Prison, The Blackmaw Hold, Shaper's Terrace, Mount Hyjal, Barrow Deeps, Onyxia's Lair (Forever), Excavation Site Wetlands, The City of Dalaran, The Drowned City, The Krol'Dok Stronghold.  
Gegenstandsnamen zur Laufzeit über Client-`GetItemInfo` / `C_Item`.

---

## Datenbeziehungen korrigiert

1. Forever nicht mehr eigene Kategorie → fachliche Hauptkategorien  
2. WorldBosses → Welt  
3. SET_ITTYPE nicht mehr als Fake-ItemIDs  
4. ExtraList KEYS/Tn_SET nicht mehr verworfen  
5. Nav `CATEGORY_ORDER` ohne `forever`

---

## Prüfungen

| Prüfung | Art | Ergebnis |
|---|---|---|
| `validate_db.py` | statisch | PASS (108 Dateien, 107 Einträge, 6241 Unique, 0 Errors) |
| `validate_phase3.py` | statisch | PASS (Remap, Keys, TierSets, Nav, Levels) |
| `check_nav_p0.py` | statisch | PASS |
| `compare_al_tox.py` | statisch | PASS (Alcaz/Blackmaw/HallOfThanes/Ragefire; Schnittmenge Alcaz∩Blackmaw=0) |
| Installation gespiegelt | Dateisystem | PASS (108 Data-Module; keine Forever-Module; TOC aktualisiert) |
| Ingame /reload Navigation + Stichproben | real | **ausstehend** |

---

## Ingame-Tests (ausstehend)

1. Kein Reiter „Forever“; Forever-Dungeons unter Instanzen, level-sortiert  
2. Molten Core: Gruppe Tier-1-Sets mit echten Items  
3. Sammlung „Schlüssel“ und Schlüssel-Gruppen in Instanzen  
4. Welt → Weltbosse  
5. PvP → Theramore / Darkspear sichtbar  
6. Deutsche UI-Chrome + klassische Instanznamen  
7. Zurück, Suche, Qualitätsfilter, Favoriten unverändert  

---

## Technische Änderungen (kurz)

- `tools/convert_atlasloot.py`: Reclassify, Shared-Tables, ItemSet-Expansion, DE-Labels  
- `Services/Nav.lua`: Forever-Tab entfernt  
- `tools/build_toc.py`: kein Forever-Ordner mehr  
- `tools/validate_phase3.py`: neu  
- Data neu generiert; `Data/Forever/` entfernt  

---

## HARD STOP

Phase 3 technisch umgesetzt, installiert und dokumentiert.  
Keine GitHub-/CurseForge-Veröffentlichung.  
Nächster Schritt nur nach Auftraggeber-Ingame-Feedback.

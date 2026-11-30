# TOXIQLOOT – Abschlussbericht

**Datum:** 2026-11-22  
**Version:** 1.0.0  
**Interface:** 16001 (WoW Forever 1.60.1)  
**Gesamtstatus:** **PARTIAL**

---

## 1. Architektur

| Frage | Antwort |
|---|---|
| Technische Grundlage | Eigenes Lua-Addon: Core / DB / Data / Services / UI |
| Eigenständig? | **Ja** – keine Runtime-Abhängigkeit von AtlasLoot |
| Abhängigkeiten | Nur WoW-Client-APIs; SavedVariables `TOXIQLOOTDB` |
| TOC | `TOXIQLOOT.toc` + `TOXIQLOOT_Forever.toc`, kein `## Dependencies` |

AtlasLoot-Treffer in Core/UI/Services/DB: nur Kommentare/Marketingtexte, keine API-Aufrufe.

---

## 2. AtlasLoot-Analyse

| Quelle | Verwendung |
|---|---|
| Installiertes AtlasLoot Classic Forever **1.4.6** (Sliccer) | Datenkonversion (GPLv2) |
| GitHub Hoizame/AtlasLootClassic | Architekturreferenz |
| Forever Leveling BiS Modern | Nur visuelle Orientierung (kein Code) |

Übernommen fachlich: Kategorien (Dungeons, Raids, Crafting, Factions, PvP, Collections, Forever), Boss-/Untergruppen, Item-IDs, Status (confirmed/incomplete/unconfirmed).

Nicht 1:1 portiert: AtlasLoot-Options-UI, Shared-Set-Tabellen (`KEYS`, `T1_SET`, …), Drop-Rates, vollständige Phasen-UI.

---

## 3. Datenbank

| Metrik | Wert |
|---|---:|
| Einträge (Entries) | 106 |
| Gruppen | 789 |
| Item-Links | 6853 |
| Eindeutige Item-IDs | 5880 |
| validate_db errors | **0** |
| confirmed-without-items | **0** |

**Nachkorrektur (Explore-Map):** Forever-Beute aus `data.lua` (`FOREVER_*_CONTENT`) → Kategorie `forever`. Orphan `forever.lua` nicht mehr konvertiert. Gefüllte Forever-Dungeons (Hall of Thanes, City of Dalaran, …) liegen unter `Data/Forever/`.

**Wowhead Forever:** Referenz-URL-Muster; kein Bulk-Export (Nutzungsbedingungen). Keine erfundenen IDs.

**Lücken:** Leere Forever-Platzhalter (z. B. Insignia/Mounts → `incomplete`); Shared-Set-Refs übersprungen.

---

## 4. Benutzeroberfläche

Umgesetzt (eigene Frames `TOXIQLOOTFrame`):
- 3-Pane: Kategorien | Einträge | Items
- Suche, Soft-Filter, Favoriten, Tooltips, Chat-Link (Shift), Minimap, `/tox`
- Modernes dunkles Theme (BiS-inspiriert, kein AtlasLoot-Layout)

Noch unvollständig / PARTIAL: volle AtlasLoot-Options-Parität, Phasen-Umschalter, eingebettete DE-Itemnamen (Client-Cache).

---

## 5. Qualitätssicherung

| Prüfung | Status |
|---|---|
| Konverter + validate_db | **PASS** |
| Keine AtlasLoot-Runtime-Refs | **PASS** |
| TOC 16001, Datenmodule geladen | **PASS** |
| Hall of Thanes mit echten itemIds | **PASS** (statisch) |
| Soft-Filter behält uncached Items | **PASS** (Code) |
| Ingame-Anzeige / ohne AtlasLoot | **UNKNOWN** |
| Wowhead-Vollabgleich | **PARTIAL** / nicht bulk |

Behobene Fehler dieser Session:
- Leere confirmed-Einträge ForeverInsignia / ForeverMounts → `incomplete`
- Archivierung der Fehlversuche (Skin + alte DB)
- Rebuild statt Patchwork

---

## 6. Installation

| | Pfad |
|---|---|
| Projekt | `C:\Users\Divin\WoW Addon\TOXIQLOOT\` |
| Installiert | `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\` |
| Archive | `_archive-TOXIQLOOT-20261122-0025`, `_archive-TOXIQLOOT-UI-20261122-0025` |
| Rebuild-Spiegel | `TOXIQLOOT-rebuild\` (Arbeitskopie) |

**Ingame-Test:**
1. Character Select → AddOns → TOXIQLOOT aktiv (AtlasLoot darf aus)
2. Einloggen → Chat: `TOXIQLOOT 1.0.0 geladen – …`
3. `/tox` → Dungeons → z. B. Ragefire / Forever → Hall of Thanes → Items sichtbar
4. Shift-Klick Item → Chat-Link; Tooltip; Favoriten-Stern

AtlasLootClassic* wurden **nicht** gelöscht.

---

## 7. Ergebnis

### **PARTIAL**

**Funktioniert (technisch nachweisbar):** eigenständige Architektur, lokale DB (5880 Items / 6853 Links), neue UI-Codebasis, Validator grün, installiert unter Forever AddOns.

**Nicht als PASS wertbar:** Ingame-Itemdarstellung und Laufzeit ohne AtlasLoot sind **UNKNOWN** bis zum Client-Test.

### Offene nächste Schritte (nur nach Auftrag)
1. Ingame-Test inkl. AtlasLoot deaktiviert
2. Shared-Set-Tabellen im Konverter
3. Punktuelle Wowhead-Forever-Nachpflege für `incomplete`-Einträge

---

**HARD STOP.** Keine Veröffentlichung, kein CurseForge-Upload, kein weiteres Teilprojekt gestartet.

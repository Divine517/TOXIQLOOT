# TOXIQLOOT – Quellen- und Lizenzdokumentation

**Datum:** 2026-11-22  
**Projekt:** TOXIQLOOT (WoW Forever)  
**Zweck:** Prüfung der vorgegebenen Quellen A–J vor Datenübernahme.

Private Gildennutzung entbindet nicht von Lizenzpflichten.  
**Regel:** Unklare Rechte → nicht kopieren; nur prüfen oder Genehmigung einholen.

---

## Übersicht

| Quelle | Zugang geprüft | Daten verfügbar | Lizenz geklärt | Verwendet | Begründung |
|---|---|---|---|---|---|
| A Wowhead Forever | ja (manuell/Referenz) | ja (Web-UI) | ja – Scraping/Export verboten | nein (nur Prüfreferenz) | ToS verbietet Massenauslesung; kein Import |
| B TheWoWDB | ja (API v1) | Items/NPC/Spell/Zone; **keine** Drop-Rate-API | ja – Attribution erforderlich | nein als Bulk-Import | Kein freigegebener Drop-Export; Attribution-API für Metadaten ok |
| C Everloot | ja (öffentl. API) | Drop-Rollups + Edges (~2324 Rates, ~49k Edges) | ja – Daten CC BY-SA 4.0 | **ja** (attributierte Datei) | Maschinenlesbar, Forever-beobachtet, Attribution + ShareAlike auf Datensatz |
| D ForeverDB | ja (CurseForge-Beschreibung) | gemischt Classic+Forever | unklar / Addon-DB | nein | Keine Runtime-Abhängigkeit; Herkunft gemischt |
| E QuestieDB | ja (GitHub) | Forever-NPCs/Quests/Items | GPL-3.0 | nein | GPL-3.0 vs. bestehendes GPL-2.0-only + AL-Mix; kein Import ohne Lizenzklärung |
| F NorgannonDB | ja (GitHub) | Modell in Entwicklung | GPL-3.0 | nein | Unreif + GPL-3.0; kein Import |
| G wow-forever-kb | ja (GitHub Pages) | JSON/CSV/SQLite | Rechte unklar | nein (Vergleich) | Classic-Anteile; Weiterverwendung nicht ausreichend geklärt |
| H WoWSims Forever | ja (GitHub) | Item/Sim-Daten | MIT | nein (optional Gegenprüfung) | Keine beobachteten Dropchancen; ID-Gegenprüfung möglich |
| I Wago / Client | ja (lokal Build 1.60.1.71037) | Items/Spells/Rezepte | Clientdaten | ja (bestehend) | IDs/Namen/Mats; **keine** Boss-Dropchancen |
| J AtlasLoot-Daten | ja (bereits im Projekt) | Instanzen/Bosse/Listen | GPLv2 (AL) | ja (Referenz + bestehend) | Bestehende Module; globale KEYS-Gruppen bereinigen |

---

## Quelle A – Wowhead Forever

- **URL:** https://www.wowhead.com/forever/
- **Lizenz/ToS:** Öffentliche Position verbietet Scraping und Datenexport.
- **Nutzbar:** Manuelle Stichproben / Prüfreferenz.
- **Entscheidung:** Kein Import. Keine Behauptung einer Wowhead-API-Übernahme.

## Quelle B – TheWoWDB

- **URL:** https://thewowdb.com/ · API https://thewowdb.com/api/v1/
- **Drop-Seite:** https://thewowdb.com/wow-forever/drop-rates/
- **API-Inhalt (geprüft):** Item, Spell, NPC, Zone, Search – **kein** dokumentierter Drop-Rate-Kind in der öffentlichen API.
- **Bedingungen:** Attribution erforderlich (`Data from TheWoWDB`).
- **Entscheidung:** Kein Massenimport von Dropchancen über API. Web-UI nur Referenz.

## Quelle C – Everloot

- **URL:** https://everloot.app/ · Repo https://github.com/Everloot/everloot
- **Code:** AGPL-3.0 · **Veröffentlichte Daten:** CC BY-SA 4.0
- **API (geprüft):**
  - `/api/rollups/drops` → `sourceObjectId`, `itemId`, `rate`, `kills`, `tier`, `settled`, …
  - `/api/edges` → `item`–`dropped_by`→`npc|object`
- **Stichprobenhinweise Everloot:** &lt;5 keine %-Anzeige; 5–29 kleine Stichprobe.
- **Entscheidung:** Import in `Data/LootSources_Everloot.lua` mit voller Attribution.  
  ShareAlike gilt für **diese Datendatei**; Addon-Code bleibt GPL-2.0-only und getrennt dokumentiert.
- **Quellenangabe (pflicht):** Data from Everloot (https://everloot.app), CC BY-SA 4.0.

## Quelle D – ForeverDB

- **URL:** https://www.curseforge.com/wow/addons/forever-db
- **Hinweis:** Mischt QuestieDB, V/CMaNGOS, pfQuest, Ingame – Herkunft oft nicht trennscharf.
- **Entscheidung:** Keine Abhängigkeit, kein ungekennzeichneter Import.

## Quelle E – QuestieDB

- **URL:** https://github.com/Questie/QuestieDB · Lizenz GPL-3.0
- **Entscheidung:** Nicht in TOXIQLOOT (GPL-2.0-only) einbetten ohne ausdrückliche Lizenzstrategie.

## Quelle F – NorgannonDB

- **URL:** https://github.com/zmarotrix/NorgannonDB · GPL-3.0 · WIP
- **Entscheidung:** Nicht übernommen.

## Quelle G – WoW Forever KB

- **URL:** https://github.com/gBlaku/wow-forever-kb · https://gblaku.github.io/wow-forever-kb/
- **Einschränkung:** Classic-/unbestätigte Anteile; Rechte unklar.
- **Entscheidung:** Nur Vergleichsquelle.

## Quelle H – WoWSims Forever

- **URL:** https://github.com/wowsims/forever · MIT
- **Entscheidung:** Gegenprüfung von Item-IDs möglich; keine Forever-beobachteten Dropchancen.

## Quelle I – Forever-Client / Wago.tools

- **Build (bestätigt):** 1.60.1.71037
- **Nutzen:** Item-/Spell-IDs, DE-Namen, Rezepte, Materialien.
- **Nicht:** serverseitige Boss-Dropchancen.

## Quelle J – AtlasLoot (bestehend)

- **Nutzen:** Instanzstruktur, Bosse, historische Listen.
- **Problem:** Globale KEYS-Gruppe (`schl_ssel`) erscheint fälschlich in mehreren Instanzen.
- **Maßnahme:** Bereinigte `*_complete.lua` ohne globale Schlüsselgruppe; Originale bleiben erhalten.

---

## Herkunftsklassen (Datenmodell)

| Code | Bedeutung |
|---|---|
| `forever_observed` | In Forever beobachtete Beute (Everloot) |
| `forever_verified` | Anderweitig belegte Forever-Zuordnung |
| `forever_client` | Client-/Wago-Technikdaten |
| `classic_reference` | AtlasLoot/Classic-Referenz |
| `community_estimate` | Geschätzt / gemischt |
| `unknown` | Unklar |

## Lizenz-Mix-Hinweis

- Addon-Code + bestehende AL-abgeleitete Module: **GPL-2.0-only** (wie TOC).
- Everloot-Datensatz: **CC BY-SA 4.0**, separat, mit Attribution.
- Keine heimliche Umbenennung der Herkunft.
- Bei Gildenverteilung: Everloot-Credit und ShareAlike für die Datendatei mitliefern.

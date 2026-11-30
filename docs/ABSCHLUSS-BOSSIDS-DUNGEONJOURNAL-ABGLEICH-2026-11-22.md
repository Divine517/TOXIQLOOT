# TOXIQLOOT – Abschlussbericht Boss-IDs & DungeonJournal-Abgleich

**Datum:** 22. November 2026  
**Client-Flavor:** `wowf` (`.flavor.info`) · Interface-Ziel **16001** · EXE `Wow.exe` (21.11.2026)  
**Backup:** `_backup_bossids_2026-11-22\` (Master-Backup unangetastet)  
**Referenz:** `docs/ANALYSE-DUNGEONJOURNAL-2026-11-22.md`  
**HARD STOP:** Analyse + zulässige Integration abgeschlossen; keine Veröffentlichung

---

## Kurzfazit

| Thema | Status |
|---|---|
| EJ-Loot-API Forever | **UNKNOWN** (Ingame-Probe vorbereitet, nicht vom Agenten ausgeführt) |
| EJ Encounter/Creature-APIs | in anderen Forever-Addons genutzt → **vermutlich vorhanden**, Loot unbestätigt |
| Boss-NPC-IDs in TX | vorher ~**0** an Gruppen → danach **298** Gruppen mit `npcId` (**classic_reference**, DropRates-Mehrheit) |
| Forever-beobachtete bossgenaue % | **9** Treffer mit `sampleSize ≥ 5` (vorher 10 per DJ-npc-Vergleich; jetzt unabhängig an TX-Gruppen gebunden) |
| 403 DJ-Hinweise | klassifiziert; **0** unabhängig bestätigte „fehlende“ Übernahmen |
| DJ-Daten kopiert | **Nein** |
| Berufs-Neuordnung | **unberührt** |
| Everloot-Rohdaten | **erhalten** (2331 Zeilen) |

---

## 1. Client-Schnittstellen

### 1.1 Untersuchte Funktionen (Diagnose-Addon)

Temporäres Lesewerkzeug: `tools/TOXIQLOOT_EJProbe/`  
Installiert unter: `E:\…\AddOns\TOXIQLOOT_EJProbe\`  
Befehl Ingame: `/ejprobe` und `/ejprobe loot`

| Funktion | Vorhanden (Agent) | Liefert Daten | Datenart | Nutzbar |
|---|---|---|---|---|
| `EJ_GetNumTiers` / `EJ_SelectTier` | **UNKNOWN** (Ingame) | — | Tier-Liste | Probe ausstehend |
| `EJ_GetInstanceByIndex` / `EJ_SelectInstance` | **UNKNOWN** | — | Instanz-ID/Name | Probe ausstehend |
| `EJ_GetEncounterInfoByIndex` / `EJ_GetEncounterInfo` | **UNKNOWN** | — | Encounter-ID/Name | Probe ausstehend |
| `EJ_GetCreatureInfo` | **UNKNOWN** | — | Creature/Display | Probe ausstehend |
| `EJ_GetNumLoot` / `EJ_GetLootInfoByIndex` / `EJ_GetLootInfo` | **UNKNOWN** | — | Item-Loot? | **Kernfrage** |
| `EJ_SetDifficulty` / `EJ_IsValidInstanceDifficulty` | indirekt: in `EllesmereUIGroupFinder` referenziert | — | Difficulty | Hinweis auf EJ-Präsenz |

**Indiz (kein PASS):** ForeverDungeonJournal und EllesmereUIGroupFinder rufen EJ-Encounter/Creature-APIs zur Laufzeit auf. Das spricht für vorhandene EJ-Basisfunktionen auf Forever – **nicht** für eine befüllte Loot-API.

### 1.2 Kann der Forever-Client Bossbeute direkt liefern?

**UNKNOWN** – Agent kann WoW nicht steuern.  
Bitte Ulli: `/ejprobe loot` → Chatlog sichern.  
Wenn `EJ_GetNumLoot` fehlt oder 0 liefert → Client liefert **keine** brauchbare Boss-Lootliste; weiter Everloot + eigene Listen.

---

## 2. Boss-IDs

| Stand | Anzahl |
|---|---:|
| Bossgruppen mit bestätigter NPC-ID **vorher** (in TX-Modulen) | **~0** |
| Bossgruppen mit NPC-ID **nachher** | **298** |
| Davon Herkunft | `classic_reference` via Mehrheit in `Data/DropRates.lua` |
| Offen (keine DropRates-Mehrheit / leer / Trash) | Rest der Gruppen |
| Forever-Name-Match Everloot→TX-Boss | **0** (Everloot-Namen derzeit fast nur Weltmobs/Truhen) |

**Wichtig:** Die 298 IDs sind **nicht** aus DungeonJournal übernommen.  
Methode: Mehrheits-NPC unter den klassischen DropRates-Zeilen der Gruppen-Items.  
Everloot-% werden nur angehängt, wenn dieselbe `(itemId, npcId)` in Everloot existiert.

Datei: `Data/BossNpcBindings_DropRatesVote.lua` + Merge `BossNpcBindings_Combined.lua`  
Service: `Services/BossNpcBindings.lua`

---

## 3. DungeonJournal-Vergleich (403)

Roh: Instanzebene „nur in DJ“-Summe war **403** (mit Mehrfachzählung über Instanzen).

| Bucket | DJ-Lootzeilen | Bedeutung |
|---|---:|---|
| **E** bereits auf passendem Boss / strukturell | 1370 | kein TX-Fehler |
| **B** im Modul, andere Gruppe | 507 | Zuordnungs-Hinweis, nicht automatisch „falsch“ |
| **D** Rezept/Special fehlt im Modul | 692 | oft Forever-Plans/Patterns |
| **A** fehlt im gemappten Modul | 131 | Kandidat |
| **C** woanders in TOXIQLOOT | 191 | nicht modul-lokal fehlend |
| Unique Items nur-im-Modul fehlend (A∪D) | **214** | |
| Unique Items „403“-Nähe (instanzebene unique) | **184** | |
| Mehrfach auf mehreren DJ-Bossen (unter only-DJ) | 83 | |

### Unabhängige Bestätigung / Korrektur

| Kategorie | Anzahl | Status |
|---|---:|---|
| Bestätigt fehlend + in TX integriert | **0** | keine DJ-Übernahme ohne Zweitquelle |
| Bestätigt falsche Bosszuordnung korrigiert | **0** | |
| Bereits vorhanden / strukturell | siehe E/B/C | |
| Ungeklärt (**F**) | alle DJ-Hinweise | `comparison_hint_only` |

Details: `docs/_classify_dj_403_2026-11-22.json`, Zeilen: `docs/_classify_dj_403_rows_2026-11-22.json`

---

## 4. Everloot

| Kennzahl | Wert | Status |
|---|---:|---|
| Importierte Quellzeilen | **2331** | erhalten |
| Items mit Forever-% | **1009** | erhalten |
| Nutzbar als Item-% (ungefiltert) | 2331 | **PARTIAL** (viele Weltquellen) |
| Bossgenau an TX-Gruppe gebunden, `sampleSize ≥ 5` | **9** | **PARTIAL** |
| Zusätzlich vs. Analysebericht „10“ | ≈ **−1 / gleichauf** | keine Steigerung durch DJ |
| Everloot `sourceName` ∩ TX-Bossnamen | **0** | Community deckt Instanzbosse kaum |

**Erfolgsmaßstab erfüllt?** Nein im Sinne „viele neue Boss-%“.  
Entscheidend war die ehrliche Bindung: **9** echte Forever-Treffer an Gruppen, nicht 2331 als Scheinerfolg.

---

## 5. Datenqualität – was wurde integriert?

| Integration | Beleg | Status |
|---|---|---|
| `BossNpcBindings_DropRatesVote.lua` (298 npcIds) | DropRates-Mehrheit | **PASS** (classic_reference) |
| Forever `itemChances` an Bindings | Everloot Cache `(item,npc)` | **PASS** wo vorhanden |
| UI `Main-nav2-dyn-boss.lua` | entryId/groupId → scoped % | **PASS** Code / **UNKNOWN** Ingame |
| DJ-Lootlisten | — | **nicht** integriert |
| Leere Raids Barrow/Hyjal/Onyxia Neu | — | weiterhin leer |

---

## 6. Technik

### Geänderte / neue Dateien (Auswahl)
- `Services/BossNpcBindings.lua`, `DropRates_BossScope.lua`, `Nav_EntryId.lua`
- `Data/BossNpcBindings_*.lua`
- `UI/Main-nav2-dyn-boss.lua`
- `tools/TOXIQLOOT_EJProbe/`
- `tools/classify_dj_403_full_2026_11_22.py`, `bind_boss_npc_droprates_vote_2026_11_22.py`, `build_toc_bossids_2026_11_22.py`
- TOC aktualisiert (`Main-nav2-dyn-boss`, Bindings)

### Tests

| Test | Status |
|---|---|
| Lua-Dateien erzeugt / TOC-Einträge | **PASS** |
| DJ nicht kopiert | **PASS** |
| Everloot-Datei nicht verworfen | **PASS** |
| Ingame Todesminen / % / Tooltips | **UNKNOWN** |
| Berufslisten unverändert geladen | **PASS** (TOC; Ingame UNKNOWN) |

### Installation
Sync nach `E:\…\AddOns\TOXIQLOOT\`  
EJProbe separat: `AddOns\TOXIQLOOT_EJProbe\` (nach Test wieder entfernen)

### Offene Probleme
1. Forever EJ-Loot unbestätigt  
2. Everloot kaum Instanzboss-Coverage → wenige scoped %  
3. 214 unique DJ-Kandidaten ohne unabhängigen Beleg  
4. classic_reference-npcIds können bei Forever-only Bossen fehlen/falsch sein – UI zeigt Forever-% nur bei Everloot-Match  

### Manuelle Ingame-Checkliste (Ulli)
1. `/reload`  
2. `/ejprobe` und `/ejprobe loot` → Ergebnis notieren  
3. TOXIQLOOT → Todesminen → Bosszeilen: `%` oder `Unbekannt`  
4. Eine Gruppe mit Binding (z. B. BFD) prüfen  
5. Berufe öffnen (Regression)  
6. Fenstergröße / Instanzwechsel  
7. EJProbe-Addon wieder löschen, wenn fertig  

---

## Verbindliche Grenzen – eingehalten

- Keine DJ-Modul-Kopie  
- Keine Runtime-Abhängigkeit DJ  
- Keine erfundenen Drops/Chancen  
- Keine Raid-Fills  
- Keine Veröffentlichung  
- Berufs-Neuordnung unangetastet  

**HARD STOP.**

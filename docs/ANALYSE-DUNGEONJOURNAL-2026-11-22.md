# TOXIQLOOT – Analyse: ForeverDungeonJournal (DungeonJournal)

**Datum:** 22. November 2026  
**Auftrag:** Zusatzauftrag – DungeonJournal vollständig untersuchen (nur Analyse)  
**HARD STOP:** keine Datenübernahme in TOXIQLOOT in diesem Schritt  
**Rohdaten:** `docs/_compare_dj_toxiqloot_everloot_v2_2026_11_22.json`

---

## Kurzfazit

| Frage | Antwort |
|---|---|
| Installiert? | **Ja** – Ordner `ForeverDungeonJournal`, UI-Titel **DungeonJournal** |
| Version | **2.1.3** · Interface **16001** · Autor **Exehn** |
| Beutedatenherkunft | Überwiegend **statische Drittanbieter-Tabellen** in `Data/Dungeons.lua` |
| Offizielle EJ-Loot-API für Beutelisten? | **Nein** – EJ_* nur für Portraits/Encounter-Metadaten (optional) |
| Forever-5er-Instanzen | **9** in DJ (Filterliste) – alle auch in TOXIQLOOT gemappt |
| Schlachtzüge / leere TX-Raids | **Nicht** in DJ enthalten → hilft **nicht** bei Barrow/Hyjal/Onyxia Neu |
| Lizenz | CurseForge: **All Rights Reserved** → **kein** Copy der Datenmodule |
| Bossgenaue Everloot-Treffer (npcId×itemId) | derzeit nur **10** (Community-Stichprobe noch dünn) |
| Korrigierte TX-Beziehungen in diesem Auftrag | **0** (Analyse only) |

---

## 1. Installation und TOC

| Feld | Wert |
|---|---|
| Pfad | `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\ForeverDungeonJournal\` |
| Aktive TOC | `ForeverDungeonJournal.toc` |
| `## Title` | DungeonJournal |
| `## Version` | 2.1.3 |
| `## Author` | Exehn |
| `## Interface` | 16001 (passt zu Forever-Build-Linie 1.60.1.*) |
| SavedVariables | `ForeverDungeonJournalDB` / `ForeverDungeonJournalCharacterDB` |

CurseForge-Projekt: [DungeonJournal](https://www.curseforge.com/wow/addons/dungeonjournal) · Lizenz **All Rights Reserved** · Forever-Datei u. a. `DungeonJournal2.1.3.zip`.

---

## 2. Datenherkunft (Drittanbieter vs. Client)

### 2.1 Statischer Drittanbieter-Bestand (Hauptquelle für Loot)

- `Data/Dungeons.lua`: Instanz → Quests → **Bosses** mit `name`, oft `npcID`, `loot = { {itemId, name, slot, quality}, ... }`
- `Data/Bosses.lua`: Level, Display-IDs, Trash-NPC-IDs
- `Data/SharedLoot.lua`: geteilte Rezept-/Set-Drops über mehrere Bosse/Instanzen
- `SOURCES.txt` / README: manuelle Recherche aus Wowhead Forever, Icy Veins Forever, ForeverChanges, Discord-Sichtungen, Client-Quest-XP usw.

**Wichtig:** Die Beutelisten sind **fest im Addon codiert**, nicht live aus einer Blizzard-Loot-API geladen.

### 2.2 Client-Schnittstellen (Unterstützung, nicht Loot-DB)

| API / Funktion | Verwendung in DJ | Liefert Boss-Loot-IDs? |
|---|---|---|
| `EJ_GetNumTiers` / `EJ_SelectTier` / `EJ_GetInstanceByIndex` / `EJ_SelectInstance` / `EJ_GetEncounterInfoByIndex` / `EJ_GetCreatureInfo` | Portrait-/Encounter-Cache (`ScanEncounterJournal`) | **Nein** (kein `EJ_GetLootInfo*` in diesem Addon gefunden) |
| `C_TooltipInfo.GetHyperlink` (Creature-…) | Bossnamen lokalisiert (`ClientNames.lua`) | Nein |
| `GetRealZoneText` / `GetInstanceInfo` | Instanzkontext | Nein |
| `C_Item.*` / `C_QuestLog.*` / `C_Map.*` / `C_TooltipInfo.GetItemByID` | Namen, Icons, Queststatus, Tooltip | Nein (keine Loot-Tabelle) |

**Fazit Client:** Forever scheint ein **Encounter Journal** mit Instanzen/Encounters/Creatures bereitzustellen (DJ scannt es). Das ist für TOXIQLOOT **interessant zur ID-/Portrait-Auflösung**, aber **kein** Nachweis, dass dieselbe Pipeline serverseitige Dropchancen oder vollständige Lootlisten liefert. Ob `EJ_GetLootInfo` o. Ä. auf Build `1.60.1.71037` existiert und befüllt ist, wurde **nicht** Ingame verifiziert → Status **UNKNOWN** für eine eigenständige Client-Lootabfrage.

Empfehlung später (nicht dieser Auftrag): kleines Ingame-Probe-Skript nur lesend: `type(EJ_GetLootInfoByIndex)` / vorhandene EJ-Loot-APIs testen – **ohne** DJ-Code zu kopieren.

---

## 3. Umfang DJ (gezählt)

Parser über `Data/Dungeons.lua` (inkl. nachträglich `DB["…"] =` Anhänge):

| Kennzahl | Wert |
|---|---:|
| Instanzen | **35** |
| Boss-/Trash-Gruppen mit `name` | **323** |
| Boss–Gegenstand-Beziehungen (Lootzeilen) | **2891** |
| Bosse mit `npcID` | **286** |
| Forever-only Instanzen (laut `ForeverFilter.lua`) | **9** – alle vorhanden |

**Forever-Liste DJ:** Hall of Thanes, Ruins of Lordaeron, Excavation Site: Wetlands, City of Dalaran, The Drowned City, Krol'dok Stronghold, Alcaz Prison, Blackmaw Hold, Shaper's Terrace.

**Schlachtzüge:** In `Dungeons.lua` **keine** Module für Molten Core / BWL / Naxx / Barrow Deeps / Hyjal / Onyxia-Lair als Raid-Lootjournal. Onyxia erscheint nur als **Attunement**-Kette, nicht als Raid-Beutetabelle.

---

## 4. Vergleich DJ ↔ TOXIQLOOT ↔ Everloot

Methode: Namens-/Alias-Mapping Instanz → TX-Modul; Item-IDs Bossloot (ohne reine Heuristik als „gesichert“); Everloot-Match nur wenn `sourceId == npcID` **und** `sampleSize ≥ 5`.

### 4.1 Gesamt

| | |
|---|---:|
| DJ-Instanzen gemappt auf ≥1 TX-Modul | **35 / 35** |
| Summe Overlap-Items (Instanzebene, grob) | **1301** |
| Summe nur in DJ (nicht in gemapptem TX-Modul) | **403** |
| Everloot bossgenaue Links (npc×item) | **10** |

Die **403** „nur DJ“ sind **Vergleichshinweise**, keine Freigabe zur Übernahme. Viele sind Forever-**Rezeptvorlagen** (z. B. Item-IDs `2513xx` / `2528xx` Plans/Patterns), die DJ prominent an Bossen listet und TOXIQLOOT oft noch nicht in derselben Instanzgruppe führt.

### 4.2 Forever-5er (Stichprobe)

| DJ-Instanz | TX-Modul | Overlap | Nur DJ | Everloot bossgenau |
|---|---|---:|---:|---:|
| Alcaz Prison | TheAlcazPrison | 13 | 5 | 0 |
| Blackmaw Hold | TheBlackmawHold | 26 | 3 | 0 |
| City of Dalaran | TheCityOfDalaran | 24 | 2 | 0 |
| Excavation Site: Wetlands | ExcavationSiteWetlands | 11 | 1 | 0 |
| Hall of Thanes | TheHallOfThanes | 12 | 1 | 0 |
| Krol'dok Stronghold | TheKrolDokStronghold | 18 | 4 | 0 |
| Ruins of Lordaeron | TheRuinsOfLordaeron | 20 | 1 | 0 |
| Shaper's Terrace | ShapersTerrace | 24 | 2 | 0 |
| The Drowned City | TheDrownedCity | 2 | 4 | 0 |

### 4.3 Die drei leeren TOXIQLOOT-Raids

| TX-Raid | Items | Treffer in DJ |
|---|---:|---|
| BarrowDeepsRaid | 0 | **keine** |
| MountHyjal | 0 | **keine** |
| OnyxiasLairNew | 0 | **keine** |

**DJ schließt diese Lücke nicht.** Weiterhin ehrlich unvollständig.

### 4.4 Bossgenaue Everloot (belegt, klein)

Nur wenige Treffer, z. B.:

- Razorfen Kraul: Agathelos (4422), Charlga (4421) – je Items mit 5 Beobachtungen  
- SM Graveyard: Interrogator Vishas (3983) – Items mit 8 Beobachtungen  

Deadmines-Klassiker (npc 644 VanCleef-Linie usw.) haben in der aktuellen Everloot-Datei **keine** bossgenauen `sourceId`-Treffer – Community-Coverage für Instanzbosse ist noch lückenhaft.

### 4.5 Mögliche falsche TX-Zuordnungen

Automatische Heuristik (DJ-Bossname ≈ TX-Gruppenname, alle DJ-Items fehlen in dieser Gruppe) liefert nur **Verdachtshinweise**. In diesem Lauf keine Massen-„gesichert falsch“-Liste erzeugt.  
Bekanntes TX-Problem (KEYS) war bereits bereinigt (`*_complete` ohne globale Schlüssel) – DJ listet Instanzschlüssel nicht als globale Fremdgruppe.

---

## 5. Lizenzgrenzen

| Material | Status |
|---|---|
| DJ Lua-Datenmodule / Code | **All Rights Reserved** → nicht kopieren, nicht als TX-DB einbetten |
| LibDeflate in DJ | zlib (separat) – irrelevant für Lootübernahme |
| Vergleichendes Lesen lokal | für Analyse OK |
| Eigenständige Client-EJ-Abfrage durch TOXIQLOOT | rechtlich/technisch bevorzugter Weg **falls** API Loot liefert (noch UNKNOWN) |
| Everloot CC BY-SA | bereits in TX, unabhängig von DJ |

**TOXIQLOOT bleibt ohne Runtime-Abhängigkeit zu DungeonJournal.**

---

## 6. Bossgenaue Dropchancen – Stand

Zielkette: Instanz → Boss-ID → Item → Everloot → %

| Schritt | Stand |
|---|---|
| Boss-`npcID` aus DJ (Vergleich) | reichlich vorhanden (286) – **nicht** übernommen |
| TX Gruppen mit npcId | meist **fehlend** (nur Namen) |
| Everloot 2331 Zeilen | vorhanden |
| Nachweisbare npc×item Matches ≥5 | **10** |
| Unbekannt bleibt unbekannt | ja |
| Classic-DropRates als Forever verkaufen | nein |

Damit DJ die Verknüpfung **erleichtert**, müsste TX eigene `npcId`-Felder an Bossgruppen bekommen – entweder aus **eigenem** Client-EJ-Scan oder aus freigegebenen Quellen, **nicht** durch Copy von DJ-Tabellen.

---

## 7. Zahlen für den Auftraggeber (Abschlussmatrix)

| Punkt | Ergebnis |
|---|---|
| Installierte DJ-Version | **2.1.3** |
| Tatsächliche Datenherkunft Loot | **Statisch** (Autor + Community/Wowhead/IV/…) |
| Instanzen | **35** |
| Bosse/Gruppen | **323** |
| Boss–Item-Beziehungen | **2891** |
| Fehlende TX-Items vs. DJ (Summe Kandidaten) | **403** (ungeprüft, oft Rezepte) |
| Widersprüche „falscher Boss“ | nicht pauschal bestätigt; Heuristik nur Hinweis |
| Verwendbare Client-Schnittstellen | EJ Encounter/Creature + Item/Quest/Tooltip; **Loot-EJ UNKNOWN** |
| Lizenzrechtlich nicht übernehmbar | gesamte DJ-Beutedatenbank / Code |
| Nachweisbar korrigierte TX-Beziehungen (dieser Auftrag) | **0** |
| Zusätzlich bossgenau zuordenbare Everloot-% | **10** Treffer |
| Weiterhin ungelöst | Barrow Deeps, Mount Hyjal, Onyxia Neu; Raid-Loot generell; breite Everloot-Boss-Coverage |

---

## 8. Empfehlungen (nächster Auftrag, nicht ausgeführt)

1. Ingame: EJ-Loot-APIs auf 1.60.1.71037 testen.  
2. Wenn ja: TOXIQLOOT eigenen Scan → npcId/encounterId an Gruppen, **ohne** DJ-Dateien.  
3. Wenn nein: npcIds nur aus zulässigen Quellen; DJ weiter nur als **Diff-Checkliste**.  
4. Everloot weiter füttern / Re-Import; bossgenaue % wachsen mit Stichproben.  
5. Berufs-Neuordnung (Schmiedekunst) bleibt separates offenes Paket.

---

## HARD STOP

Keine Übernahme von ForeverDungeonJournal-Daten oder -Code in TOXIQLOOT.  
Keine Veröffentlichung.  
Analyse abgeschlossen.

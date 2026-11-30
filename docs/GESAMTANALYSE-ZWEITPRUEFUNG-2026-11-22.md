# TOXIQLOOT – Gesamtanalyse-Abschlussbericht (Zweitprüfung)

**Auftraggeber:** Ulli  
**Datum:** 22. November 2026  
**Auftragsart:** Ausschließlich Recherche, Analyse, Vergleich und technische Bewertung  
**Projektpfad:** `C:\Users\Divin\WoW Addon\TOXIQLOOT\`  
**WoW-Pfad:** `E:\BattleNet\World of Warcraft\_forever_\`  
**Forever-Build:** `1.60.1.71037`  
**HARD STOP:** Keine Programmierung, keine Installation, keine Datenübernahme, keine neuen Diagnosewerkzeuge.

---

## 1. Zusammenfassung

TOXIQLOOT kann sinnvoll als **eigene Oberfläche auf einer lokalen, herkunftsgekennzeichneten Mehrquellen-Datenbank** aufgebaut werden – aber **nicht**, indem man „alle Loot-Addons“ ungeprüft zusammenkippt. Die größte echte Lücke ist **keine fehlende Instanzliste**, sondern die **fehlende, unabhängig belegte Boss-NPC-Identität** und damit bossgenaue Forever-%. Fachlich reichen bestehende Quellen für Boss↔Item-Beziehungen **ohne** Client-Loot-API; rechtlich und herkunftslogisch sind nur wenige Stränge wirklich brauchbar.

### Wichtigste Erkenntnisse

- Installiert lokal u. a.: AtlasLoot Forever **v1.4.7**, ForeverDungeonJournal **2.1.3**, QuestieDB Forever, Polestar_ItemDB – **nicht** LibProfessionDB, Dropdon, Spyglass, Lootwise, forever-db (fatedfr).
- Everloot lokal: **2331** Rates / **1009** Items (`dataAsOf` 2026-11-22) – produktiv; bossgenaue Nutzung weiter durch **0 verified** Boss-NPCs blockiert.
- ChatGPT-Quellenliste weitgehend existent, aber **Herkunftsketten und Namenskollisionen** (zwei „ForeverDB“) wurden unterschätzt.
- **ATT und Dropdon = ein Nachweisstrang**, nicht zwei.
- Client: viele `EJ_*` vorhanden, **`EJ_GetLootInfo*` = NO**, erste Instanzzählung **0** → Client-Loot-Pfad unbewiesen.
- Frühere Sonderlösungen (Heuristik-Boss-IDs, EJProbe, Safe-Overlay-Schichten) wären bei klarer Provenance-Architektur teils vermeidbar gewesen.

### Neu gefunden / stärker gewichtet als zuvor

- **Spyglass Loot** (MIT): eigene Scans + kuratierte Drops + Wago-Encounter – **eigenständiger Forever-Strang**.
- **LibProfessionDB** (MIT): **2517** Forever-Rezepte; Quellen oft Vanilla+`IsBorrowed`; echte Forever-Vendor-/Trainer-Nachweise begrenzt, aber wertvoll.
- **forever-db** (CurseForge/fatedfr, GPL-3) ≠ **foreverdb.net**.
- **Forever Loot+Quests**, **DFL Profession Journal**, **Crafter’s Journal** – ARR bzw. Wowhead-nah → Vergleich, kein Import.
- **Polestar_ItemDB** (MIT): Itemstats, keine Bossloot-DB.

### Größte Überschneidungen

AtlasLoot ↔ TOXIQLOOT; ATT ↔ Dropdon; QuestieDB ↔ Norgannon ↔ forever-db ↔ Teile von wow-forever-kb; Classic-Drop% (vmangos/AL) mehrfach weitergereicht.

### Echte Lücken

Drei leere Forever-Raids; bossgenaue Forever-%; Forever-Rezeptquellen (Horde/viele Muster); PvP/Fraktion unvollständig; Everloot-Stichprobe dünn und kaum Boss-Schnittmenge.

### Technische Risiken

Heuristik-Rückfall; Lizenzvermischung GPL-2/3 + CC BY-SA; Classic-% als Forever; Doppelmodule `_complete` vs. Alt; Safe-Schichten als Dauerarchitektur.

### Rechtliche Risiken

DJ **ARR**; Forever Loot aus Wowhead **ARR**; QuestieDB **GPL-3 / teils ungeklärt**; Norgannon DJ-Genehmigung **nicht übertragbar**; Wowhead-Scraping unzulässig.

---

## 2. Vollständige Datenquellenliste

| Name | URL / Ort | Stand | Herkunft | Umfang (geprüft) | Lizenz | Verfügbarkeit | Nutzbarkeit | Eignung |
|---|---|---|---|---|---|---|---|---|
| **AtlasLoot Classic Forever** | CurseForge + lokal | TOC **v1.4.7**, IF 16001 | Community/AL Forever | Dungeons/Raids/Craft/PvP/Factions/Collections; `forever.lua` Zusatz | **GPL-2** | installiert | Übernahme unter GPL-2 | **Kernstruktur** (bereits Basis) |
| **TOXIQLOOT-Bestand** | Projektpfad | Inventur 22.11. | AL-abgeleitet + Wago + Everloot | 34 Inst. / 10 Raids / ~2520 Spells / … | GPL-2.0-only + Everloot CC BY-SA | aktiv | Eigen | Oberfläche + Normalisierung |
| **Everloot** | everloot.app + GitHub | Import 2331/1009 | Forever-Spielerbeobachtung | loot/vendors/edges; Offline-Packs | Code **AGPL-3**; Daten **CC BY-SA 4.0** | API+Key vorhanden | bereits importiert | **Forever-%** (item↔npc/object) |
| **Wago / Client DB2** | wago.tools · Build ~71037 | 1.60.1.* | Client | Items/Spells/Rezepte/Mats/Klassen | Blizzard-Spieldaten | lokal/Tools | IDs/Namen/Mats | **Technikdaten**, keine Boss-% |
| **LibProfessionDB** | CurseForge | v1.10.1 · Forever **2517** Rezepte | Client + Vanilla-Quellen + Forever-Trainer/Vendor-Stichproben | Reagenzien, Scrolls, Sources, `IsBorrowed` | **MIT** | nicht installiert | Import der Fakten möglich | **Berufs-Quellen** stark |
| **All The Things** | GitHub MIT; CF oft ARR gelistet | Forever-DB aktiv (5.4.x Nov 2026) | Kuratiert; Releases zitieren Wowhead Forever zur Prüfung | Dungeon/Welt/Berufe Forever | Repo **MIT**; Fremdquellen prüfen | öffentlich | nach MIT+Attribution | **Boss↔Item**-Kandidat |
| **Dropdon** | CurseForge v0.12.1 | 35 Instanzen | **explizit ATT** | Browser auf ATT-Daten | **MIT** (UI) | nicht lokal | kein 2. Strang | UI-Vergleich; Daten = ATT |
| **Spyglass Loot** | CF + GitHub WoW-Spyglass | v0.6.7 | Ingame-Scan + kuratierte JSON + Wago Encounter | eigene loot/*.lua, Scraper | **MIT** | nicht lokal | Import nach Prüfung | **hoher** unabhängiger Wert |
| **Lootwise** | CurseForge 1.0.25 | Forever-Browser | u. a. AL + externe | Instanzen/Berufe/PvP/… | **GPL-2** | nicht lokal | Herkunft je Datensatz | bedingt; nicht blind kopieren |
| **ForeverDungeonJournal** | lokal 2.1.3 | Exehn | Statische Tabellen; Quellen Wowforevertalents/Changes/… | ~35 Inst., ~286 Boss-npcID, ~2891 Lootzeilen | **ARR** | installiert | **nur Vergleich** | NPC/Loot-Abgleich |
| **forever-db (fatedfr)** | CF / foreverfraddons | v2026.11.22 | Hive: QuestieDB, V/CMaNGOS, pfQuest, ATT, Recordings… | ~26.8k Items u. a. | **GPL-3** | nicht lokal | Runtime-Abhängigkeit oder GPL-3-Strategie | mächtig, **lizenz-/Herkunfts-komplex** |
| **foreverdb.net** | foreverdb.net | Addon ~0.72.x | Client + anonyme Spielerfakten | Guides/Loot-UI/API-Website | **eigenes Produkt** | Website | ToS/API klären | **nicht** = forever-db-Addon |
| **NorgannonDB** | GitHub | WIP Schema 1.4 | QuestieDB + pfQuest + **DJ mit Autorenfreigabe** + cmangos | Spez vorhanden; Daten unreif | **GPL-3** | Clone/README | Freigabe DJ gilt **nicht** für TX | Architekturideen; Import blockiert |
| **QuestieDB** | GitHub + lokal Forever | lokal Flavor Forever | Quest/NPC/Item Forever | groß; Loot nicht Primärziel | **GPL-3-Bemühen**, historisch teils ungeklärt / ARR-Fallback | installiert | **Lizenzklärung** | NPC/Quest; vorsichtig |
| **wow-forever-kb** | GitHub Pages API | Build **71037**, 22.11. | Client + QuestieDB + **vmangos Classic-Loot%** | 22838 Items, 62456 Sources | Aggregat **ohne klare Gesamtlizenz** | JSON/CSV/SQLite | Vergleich; Classic-% ≠ Forever | ID/Quellen-Gegenprobe |
| **WoWSims Forever** | GitHub | Sim-Daten | Client/Community | Items/Sims | **MIT** | Clone | ID-Check | keine beobachteten % |
| **Wowhead Forever** | wowhead.com/forever | laufend | Community + Client | Rezepte/Bosse/% | ToS: **kein Scraping/Massenexport** | Web-UI | manuelle Stichprobe | Referenz only |
| **Forever Loot+Quests** | CurseForge | Okt 2026 | **laut Autor: Wowhead Forever** | Loot/Quests/Rezepte | **ARR** | — | nein | Vergleich |
| **DFL Profession Journal** | CurseForge | 3.16.x | eigene Guides | Berufe | **ARR** | — | nein | Vergleich |
| **Crafter’s Journal** | CurseForge | Forever | AH-Routen | Berufe | prüfen | — | unsicher | Vergleich |
| **Polestar_ItemDB** | lokal 0.4.2.2 | ForeverLevelingBiS | Itemstats | MIT (DATA) | installiert | Stats, nicht Bossloot | Nebenquelle |
| **TheWoWDB** | thewowdb.com | API v1 | — | Items/NPC; **keine Drop-API** | Attribution | Web | kein Bulk-% | Metadaten-Referenz |
| **Tnny’s Mob Loot / Ultimate Professions / GuildAssistant / Forever Loot Finder / ForeverBrowser / Evergreen Journal / Quest Drop Rates** | CF-Suche | teils unklar | gemischt | — | oft ARR/ungeklärt | **PARTIAL/UNKNOWN** | vor Import Einzelprüfung | Nachrang |

---

## 3. Unabhängiger Abgleich mit ChatGPT

| ChatGPT-Befund | Cursor-Eigenbefund | Beleg | Ergebnis |
|---|---|---|---|
| LibProfessionDB MIT, ~2517 Forever-Rezepte, Sources/IsBorrowed | bestätigt (CF-Text v1.10.1) | CurseForge-Seite | **BESTÄTIGT** |
| ATT MIT, umfangreich, Dropdon-Quelle | GitHub LICENSE = MIT; CF-Listing oft ARR; Dropdon nennt ATT MIT; Forever-DB aktiv | LICENSE, Dropdon-Seite, ATT-Releases | **TEILWEISE** (Lizenzdarstellung CF≠GitHub) |
| Dropdon eigenständig + ATT | Dropdon = **Darstellung** von ATT; neueste Forever-Instanzen teils leer | Dropdon „Data sources“ | **TEILWEISE** (Browser ja; Daten nicht unabhängig) |
| Spyglass MIT, DB getrennt | bestätigt; Daten = Scan + Kuratierung + Wago Encounter | GitHub CLAUDE/data-pipeline | **BESTÄTIGT** (+ klarer als ChatGPT) |
| Lootwise GPL-2, nutzt AL u. a. | CF GPL-2 + Featurebeschreibung; genaue Fremdanteile ohne ZIP **UNGEKLÄRT** | CF | **TEILWEISE** |
| ForeverDB eine Quelle | **zwei** Projekte: foreverdb.net vs forever-db (fatedfr) | beide Sites | **WIDERLEGT** (als eine Identität) |
| Norgannon strukturiert, GPL-3, DJ-Genehmigung | bestätigt; Genehmigung nur Norgannon; WIP | README/NOTICE | **BESTÄTIGT** (+ TX-Hinweis) |
| QuestieDB Forever GPL-3 klar | Forever lokal vorhanden; LICENSE.md: GPL-3-Consent **unvollständig**, ARR-Fallback | LICENSE.md | **TEILWEISE** |
| wow-forever-kb nutzbare Forever-Loot-% | API ja; Loot-% primär **vmangos Classic**; Forever-new dünn | meta.json/README | **TEILWEISE** |
| WoWSims Forever Itemquellen | MIT Sim/Items; keine beobachteten Drop% | README | **BESTÄTIGT** |
| Everloot Addon-Autoren-API/Offline | bestätigt; TX-Import 2331 | Docs + lokale Datei | **BESTÄTIGT** |
| EJ liefert Bossloot | Funktionsexistenz ≠ Daten; LootInfo NO; Enum 0 | Chat-Probe + DJ-Analyse | **WIDERLEGT** als Loot-DB |
| „TX braucht vor allem Eigenlösungen“ | Daten **existieren** extern; TX-Lücke = Verknüpfung/Lizenz/Provenance | Gesamtbild | **TEILWEISE** (UI ja; DB-Sonderwege oft unnötig) |

### Eigene frühere TX-Berichte korrigieren

- `MASTER-QUELLEN-…`: Everloot noch „Platzhalter/0“ → **veraltet**; Datei hat 2331 Rates.
- `ABSCHLUSS-BOSSIDS-KORREKTUR`: forderte noch `/ejprobe` → Ergebnisse liegen vor; Interpretationsstand aktualisieren (LootInfo NO bleibt).

---

## 4. Aktueller TOXIQLOOT-Datenbestand

**Aktive Inventur** (`INVENTUR-MASTER`, TOC, Everloot-Header) – Orientierung bestätigt:

| Bereich | Aktiv | Anmerkung |
|---|---:|---|
| Instanzen | 34 Module / ~1764–1780 unique Items | Ordner hat mehr `.lua` (Originale + `*_complete`) |
| Schlachtzüge | 10 / ~981 Items | **BarrowDeepsRaid, MountHyjal, OnyxiasLairNew = 0** |
| Berufe | ~**2520** Spells | Fundort Muster ~**288**; Schmiede-Sonstiges Klassifikatorproblem |
| PvP | 14 | ForeverArmor stark; Mounts/Insignia lückenhaft |
| Fraktionen | 9 / ~156 | ohne vollständige Preise |
| Sammlungen | 27 | Dateien da |
| Welt | 1 / ~62 | vor allem Weltbosse |
| Everloot | **2331 / 1009** | `forever_observed` |
| Boss-Bindings | 298 **candidate**; **0 verified** | Safe-Layer aktiv |
| TOC | ~149–161 Einträge | u. a. Safe-Services + Binding-Stack |

**Veraltet / überlagernd:** unsicheres `BossNpcBindings_Combined` vs. `*_Safe`; heuristische Vote-Datei bleibt Forschung; ältere Master-Berichte mit leerem Everloot.

**UI-Grundlage:** Three-column Nav2 (`Main-nav2-dyn-boss`) – behalten.

---

## 5. Datenbankvergleich (Kern)

Vollständige exakte Differenzmatrizen ohne lizenzkonforme Vollimporte: **PARTIAL** – keine erfundenen Diff-Zahlen.

| Bereich | In TX | Externe Kandidaten | Überschneidung | Unabhängig bestätigt nutzbar |
|---|---|---|---|---|
| Instanzen | 34 | AL, ATT/Dropdon (~35), Spyglass, DJ (~35) | hoch Classic+Forever-5er | Struktur ja; Forever-Detail variabel |
| Schlachtzüge | 10, 3 leer | AL/ATT/Spyglass; DJ hilft **nicht** bei leeren Forever-Raids | Classic-Raids | leere Forever-Raids: **Daten fehlen überall belastbar** oder ARR |
| Bosse / NPC-IDs | Gruppennamen; 0 verified | DJ ~286 npcID (ARR); Spyglass/ATT Encounter; Everloot npc ohne Boss-Label | Namen | **keine** produktive verified-Menge |
| Boss↔Item | AL-Gruppen | ATT, Spyglass, DJ, Lootwise | groß bei Classic | Forever-neu: ATT/Spyglass/DJ Kandidaten |
| Berufe/Mats | ~2520 Wago | LibProfessionDB 2517 | sehr hoch | Client-Daten doppelt vorhanden |
| Rezeptquellen | schwach (~288 Fundorte) | LibProfessionDB Sources (oft borrowed) + Forever-Vendor 316 Allianz | Lücke = Verknüpfung | Forever-bestätigt nur Teil |
| Händler/Fraktion/PvP | partiell | AL, Lootwise, LibProfessionDB Vendors, Questie | mittel | je Lizenz |
| Dropchancen Forever | Everloot item-scoped | forever-db Recordings; Spyglass ab 10 Kills; **nicht** wow-forever-kb Classic% | Everloot dünn | nur klar gelabelte Beobachtungen |

### Sonderfälle

- Leere Forever-Raids: ehrlich leer lassen, bis belegte Listen (nicht erfinden).
- Boss-IDs: Heuristik aus DropRates = **FAIL**-Pfad (bereits korrigiert).
- Schmiedekunst-Sonstiges: Klassifikator, nicht fehlende Rezepte.
- DJ: bester **Vergleich** für NPC/Loot; **kein** Copy (ARR).

---

## 6. Everloot-Analyse

1. **Datensatzarten:** observed (loot inkl. lootType, vendors, edges, rollups) vs game-files (getrennt lizenziert).
2. **Lokal:** Rollups `byItem` 2331/1009; Edges in Import-Pipeline erwähnt, **UI/Lookup primär byItem**.
3. **Qualität:** `forever_observed`; Stichproben oft klein; Tiers reported/verified/confirmed.
4. **Beziehungen:** item↔npc/object mit chance/sampleSize – **ohne** Boss-Rollenlabel.
5. **TX-Lücke:** keine verified Boss-NPC-Map → Bosskontext zeigt **Unbekannt**; Welt/%-Anzeige itembezogen möglich.
6. **Auflösbar ohne Heuristik:** itemgenaue %; Vendor/Object wenn IDs schon in TX; **nicht** Boss-Mehrheit.
7. **Coverage:** Community früh; Boss-Schnittmenge zuvor ≈0 Namenstreffer.
8. **Aussagekraft der 2331:** „Item X von NPC/Object Y mit n und %“ – **kein** „Boss Z droppt X“.

API-Schlüssel: vorhanden, **nicht** in diesem Bericht ausgegeben.

---

## 7. WoW-Client-Ergebnisse

| Beobachtung | Interpretation |
|---|---|
| Viele `EJ_*` = YES | Funktion **existiert** |
| `EJ_GetLootInfo` / `ByIndex` = NO | Kein nutzbarer EJ-Loot-Read in der Probe |
| `EJ_GetNumLoot` = YES | Existenz ≠ befüllte Listen |
| Erste Enum-Zählung 0 | Tier/Difficulty/API-Nutzung oder leere Enum – **UNKNOWN** ohne Freigabe |

**Kernfrage:** Boss↔Item **ohne** unbestätigte Client-Loot-API?

**Ja** – über AL/ATT/Spyglass/(DJ nur Vergleich)/kuratierte Community-DBs. Client-EJ höchstens Metadaten/Portraits – **UNKNOWN** für Loot.

---

## 8. Lizenzprüfung

| Quelle | Bewertung |
|---|---|
| AtlasLoot / bestehende TX-Module | Übernahme unter **GPL-2** ok (Status quo) |
| Everloot-Daten | **unter Bedingungen** (Credit, ShareAlike auf Datendatei) – bereits so |
| Wago/Client-Fakten | Clientdaten; keine Blizzard-Dropclaims |
| LibProfessionDB / Spyglass / ATT (GitHub MIT) | **voraussichtlich möglich** nach Attribution + Fremdanteile prüfen |
| Lootwise | **unter Bedingungen**; Herkunft je Block |
| forever-db hive / Norgannon / QuestieDB | **GPL-3-Strategie oder Freigabe**; TX ist GPL-2.0-only → Konflikt klären |
| DJ / Forever Loot / DFL | **nur Vergleich** (ARR / Wowhead) |
| wow-forever-kb | **Klärung erforderlich**; Classic-Loot nicht als Forever |
| foreverdb.net | API/ToS **ungeklärt** |
| Dropdon | UI MIT; Daten = ATT-Strang |
| Private Gilde | **entbindet nicht** |

---

## 9. Architekturbeurteilung

**Ist:** Modul-Lua (AL-Stil) + ProfessionDB + DropRates Classic + Everloot-Datei + Binding-Stack + **Safe-Patches** + UI.

**Soll:** Externe zulässige Datensätze → Normalisierung mit Provenance → **eine** lokale TX-DB → bestehende UI · offline · ohne Runtime-AL/DJ/LibProfessionDB · ohne API-Keys im Addon.

| Komponente | Urteil |
|---|---|
| UI Nav2 | **behalten** |
| Wago-Professionsspellliste | **behalten** |
| Everloot-Datei + Attribution | **behalten** |
| KEYS-Bereinigung | **behalten** |
| Provenance-Klassen | **behalten/ausbauen** |
| DropRates-Vote → Boss | **überflüssig/schädlich** (Forschung ok) |
| Safe-Doppelstack | **Übergang**; Ziel: ein Binding-Modell |
| EJProbe-Addon | **nicht** erneut; Auftraggeber lehnt Eigenmacht ab |
| Runtime-Deps auf LibProfessionDB/ATT | eher **nein**; lizenzkonformer Offline-Import besser |

**Herkunftsketten (kurz):**

```
Wago/Client ──► IDs, Rezepte, Mats
AtlasLoot ────► TX Instanz-/Bossstruktur (GPL-2)
Everloot ─────► beobachtete item↔npc % (CC BY-SA)
ATT ──────────► Dropdon (kein 2. Nachweis)
Spyglass ─────► eigener Scan+Kuratierung (MIT)
QuestieDB ────► Norgannon / forever-db / Teile KB
DJ (ARR) ─────► Norgannon (Autorenfreigabe ≠ TX)
vmangos ──────► wow-forever-kb Drop% (Classic-Referenz)
Wowhead ──────► Referenz only; Forever Loot ARR
```

---

## 10. Vorgeschlagene spätere Vorgehensweise (nur Vorschläge)

1. **Lizenzentscheidung** (Freigabe): GPL-2-only halten vs. GPL-3-fähig für Questie/Norgannon/forever-db.
2. **Provenance-Schema festziehen** (Boss-ID, Itemquelle, % getrennt).
3. **Boss↔Item:** Spyglass (MIT) + ATT (MIT) als Kandidaten; DJ nur Diff; **kein** Copy ARR.
4. **NPC verified:** nur unabhängige Belege (nicht Everloot-Mehrheit); sonst `candidate`.
5. **Berufe:** LibProfessionDB-Fakten für Sources/Vendor; `IsBorrowed` sichtbar; Klassifikator Schmiede.
6. **Everloot:** byItem + ggf. strukturierte Edges; % nur mit sampleSize; Bosskontext nur verified.
7. **Leere Raids:** bleiben leer bis belegte MIT/GPL-2-Quellen.
8. **Safe-Schichten** nach Migration entfernen.
9. **Nav 3.0** getrennt.
10. **Abnahme:** 0 heuristische Boss-% · Attribution sichtbar · leere Raids ehrlich · Fundort-Quote Berufe messbar verbessert.

---

## 11. Offene Fragen / Grenzen

- Ob `EJ_*` bei korrektem Tier jemals Instanzen >0 liefert: **UNKNOWN** (Freigabe).
- Lootwise-/ATT-CF-ARR vs GitHub-MIT Feinheiten: **PARTIAL**.
- foreverdb.net API für Addon-Autoren: **UNKNOWN**.
- Exakte Zahlen TX vs Spyglass/ATT ohne Vollimport: **nicht erfunden**.
- QuestieDB Forever-Delta ggf. Wowhead-generiert (forever-db warnt): **PARTIAL**.
- Horde Merchant’s Favor in LibProfessionDB: laut Lib noch fehlend.

---

## 12. Schlussurteil

**Ja, eingeschränkt – technisch und rechtlich sinnvoll**, TOXIQLOOT als **eigene Oberfläche** auf einer **gemeinsamen lokalen Datenbank** aus **wenigen, herkunftsreinen** Quellen zu bauen – **nicht** als Reskin und **nicht** als „alles was CurseForge hergibt“.

### Beste Grundlagen

1. Bestehende TX-UI + AL-Struktur (GPL-2)
2. Wago/Client für IDs/Rezepte/Mats
3. Everloot CC BY-SA für beobachtete %
4. LibProfessionDB (MIT) für Rezept-Metadaten/Sources
5. Spyglass und/oder ATT Forever (MIT) für Boss↔Item-Kandidaten

**Erhalten:** UI, Professionsspellbestand, Everloot-Pipeline, Provenance-Idee, KEYS-Fix, ehrliche leere Raids.

**Später überarbeiten:** Binding-/Safe-Wildwuchs; Fundort-Verknüpfung; Berufsklassifikation; selektiver Forever-Loot-Abgleich.

**Risiken:** Lizenzmix; Wowhead/ARR-Kontamination; Classic-% als Forever; erneute Heuristik.

**Hindernisse bei „alles mergen“:** ARR (DJ, Wowhead-Addons), GPL-3 vs GPL-2.0-only, kopierte Stränge als Schein-Bestätigung, fehlende verified Boss-NPCs.

---

## Abnahmekriterien dieses Auftrags

| # | Status |
|---|---|
| 1 Eigenrecherche | **PASS** |
| 2 Quellenliste abgearbeitet | **PASS** (Nachrangige Addons teils PARTIAL/UNKNOWN) |
| 3 Datenmodule soweit zugänglich | **PASS** / **PARTIAL** (nicht alle ZIPs lokal) |
| 4 Herkunftsketten | **PASS** |
| 5 Rechtliche Nutzbarkeit | **PASS** (keine Annahme als Freibrief) |
| 6 WoW-Chat EJ | **PASS** |
| 7 TX-Stand lesend | **PASS** |
| 8 ChatGPT gegengeprüft | **PASS** |
| 9 Widersprüche benannt | **PASS** |
| 10 Lücken vs. Verknüpfung | **PASS** |
| 11–15 keine Code/Install/Keys/nächste Phase | **PASS** |

**HARD STOP.** Keine Implementierung, kein Import, kein weiteres Diagnose-Addon. Nächster Schritt nur nach ausdrücklicher Freigabe durch Ulli.

# TOXIQLOOT – Quellenkatalog

**Auftraggeber:** Divine517  
**Stand Katalog:** 2026-11-26 (B14 WoW Forever Talent ergänzt)  
**Zweck:** Zentrale Referenz für Pflicht- und Ergänzungsquellen. Always-Apply-Regeln verweisen hierher.  
**Verwandt:** `docs/QUELLEN-LIZENZEN-2026-11-22.md`, `THIRD_PARTY.md`, `AGENTS.md`  
**Hinweis:** Früherer Nachtrag `TOXIQLOOT-QUELLENKATALOG-A1-WOWHEAD-DE.md` ist in **A1** aufgegangen – nur noch dieser Katalog pflegen.

Ein Eintrag bedeutet **nicht**, dass die Quelle für jede Aufgabe geeignet ist.  
Neue Quellen nur nach Identitäts-, Herkunfts- und Nutzbarkeitsprüfung ergänzen – keine erfundenen URLs.

---

## A – Kernquellen (bei passenden Datenaufgaben verpflichtend berücksichtigen)

### A1 – Wowhead Forever (Englisch + Deutsch)

```text
Quellen-ID: A1
Name: Wowhead Forever (EN + DE)
Offizielle URL / Repository:
  EN: https://www.wowhead.com/forever/
  DE: https://www.wowhead.com/forever/de/
Lokaler Pfad: (kein Import; nur Web-Referenz)
Datentypen: Items, Spells/Rezepte, Berufe/Specs, Mats, NPCs, Bosse, Instanzen, Drops (soweit ausgewiesen), Händler/Lehrer; EN für Struktur/IDs, DE für Anzeigenamen
Forever / Classic / gemischt: Forever
Datenherkunft: Wowhead-Webdatenbank Forever (gleiche Plattform, zwei Sprach-UIs)
Unabhängiger Nachweisstrang: ja (externe Web-Referenz); EN und DE sind kein zweiter unabhängiger Datenstrang, aber DE ist maßgebliche Übersetzungsquelle
Bekannte Einschränkungen: ToS – kein Massenscraping/Bulk-Export; WebFetch kann 500 liefern (Browser nutzen); Classic-URLs ≠ Forever; DE-Slugs ≠ EN-Slugs, IDs gleich
Nutzbarkeit: Prüfreferenz / Einzelseiten-Vergleich EN+DE; kein Datenimport; UI-Labels aus DE, nicht frei übersetzen
Aktueller Prüfstatus: DAUERHAFT PFLICHT bei passenden Datenaufgaben – beide Sprachen, soweit erreichbar
Letzter tatsächlicher Zugriff: 2026-11-25 EN+DE (u. a. spell 10656/10658/10660 Specs; item/spell 12636/16728); früherer reiner Repo-Audit ohne Wowhead war Regelverstoß
Betroffene TOXIQLOOT-Bereiche: Items, Crafting, Specs, Quellen, Loot, NPCs, Lokalisierung
```

**Dauerregel:** Bei Items/Rezepten/Beruf/NPC/Quellen/Drops Forever-Seiten mit konkreten IDs prüfen – **EN und DE parallel** (gleiche ID, z. B. `/forever/spell=10656` und `/forever/de/spell=10656`). Besuchte URLs beider Sprachen dokumentieren. Deutsche UI-Namen aus der DE-Seite übernehmen, nicht schätzen. Nicht Classic als Forever ausgeben. Eine Sprachversion unerreichbar → dokumentieren, nicht „beide geprüft“ behaupten.

**DE-Beispiel Specs (Leder, 2026-11-25):** Drachenlederverarbeitung (10656), Elementarlederverarbeitung (10658), Stammeslederverarbeitung (10660).

### A2 – Wago.tools / WoW-Clientdaten

```text
Quellen-ID: A2
Name: Wago.tools / Forever-Client DB2
Offizielle URL / Repository: https://wago.tools/
Lokaler Pfad: tools/_external_data*/ (CSV-Builds); abgeleitet in Data/ProfessionDB_Forever.lua, VendorBuyPrices_v3, Crafting
Datentypen: ItemSparse, Item, SpellEffect, SkillLineAbility, Reagenzien, BuyPrice
Forever / Classic / gemischt: Forever-Client-Build (historisch u. a. 1.60.1.71037 – Build immer neu feststellen)
Datenherkunft: Blizzard DB2 über Wago / lokalen Client
Unabhängiger Nachweisstrang: forever_client
Bekannte Einschränkungen: alter CSV ≠ aktueller Live-Stand; Clientdaten ≠ Händlerbestand/Dropchance
Nutzbarkeit: IDs, Mats, Skills, BuyPrice nur mit Händlernachweis
Aktueller Prüfstatus: aktiv genutzt im Addon
Letzter tatsächlicher Zugriff: Generatoren/Importe 2026-11 (Build in Dateiköpfen prüfen)
Betroffene TOXIQLOOT-Bereiche: ProfessionDB, Crafting, Preise
```

### A3 – Everloot

```text
Quellen-ID: A3
Name: Everloot
Offizielle URL / Repository: https://everloot.app/ · https://github.com/Everloot/everloot
Lokaler Pfad: Data/LootSources_Everloot.lua; Services/LootSources.lua; ggf. Import-Tools
Datentypen: beobachtete Drops, NPC/Objekt-Kanten, Chancen, Stichproben, sourceKind
Forever / Classic / gemischt: Forever-beobachtet
Datenherkunft: Community-Beobachtungen; Daten CC BY-SA 4.0 (Code AGPL – nicht verwendet)
Unabhängiger Nachweisstrang: forever_observed
Bekannte Einschränkungen: kleine Stichproben; Item↔NPC ≠ Boss-Beweis; CC-BY-SA/GPL-2-Spannung (THIRD_PARTY.md)
Nutzbarkeit: Dropanzeige mit Aussagekraft; kein stiller Re-Import ohne Auftrag
Aktueller Prüfstatus: im Addon geladen
Letzter tatsächlicher Zugriff: siehe Dateikopf LootSources_Everloot.lua
Betroffene TOXIQLOOT-Bereiche: Dropchancen, BossNpcBindings_Everloot
```

### A4 – Spyglass Loot

```text
Quellen-ID: A4
Name: Spyglass (WoW-Spyglass)
Offizielle URL / Repository: https://github.com/Karl-HeinzSchneider/WoW-Spyglass
Lokaler Pfad: tools/_external_data_2026-11-22/WoW-Spyglass/ (u. a. db/generated/)
Datentypen: Instanzen, Bossbeute, PvP, Fraktionen, Sammlungen, SpellEffect-Berufskategorien, Kosten
Forever / Classic / gemischt: Forever-orientiert
Datenherkunft: Spyglass MIT
Unabhängiger Nachweisstrang: teilweise (Listen/Metadaten); Encounter≠NPC
Bekannte Einschränkungen: AddBossLoot(key) ≠ automatisch NPC-ID; keine Bossbindung nur per Name
Nutzbarkeit: Gegenprüfung + bestehende Merges (MIT-Attribution)
Aktueller Prüfstatus: aktiv (Dungeon spyglass_v3, effects_v1, BuyPrices)
Letzter tatsächlicher Zugriff: Rebuild/Merge 2026-11-22ff.
Betroffene TOXIQLOOT-Bereiche: Dungeons, Crafting-Kategorien, Preise
```

### A5 – AtlasLoot Classic Forever

```text
Quellen-ID: A5
Name: AtlasLoot Classic Forever
Offizielle URL / Repository: AtlasLoot Classic (GPLv2) Forever-Ausgabe
Lokaler Pfad: abgeleitet unter Data/Dungeons|Raids|PvP|Factions|Collections|World
Datentypen: Instanz-/Raid-/PvP-/Fraktions-/Sammlungsstrukturen
Forever / Classic / gemischt: Classic-Basis + Forever-Listen; historisch
Datenherkunft: AtlasLoot GPLv2
Unabhängiger Nachweisstrang: classic_reference / gemischt
Bekannte Einschränkungen: kein AtlasLoot-Runtime; Classic≠aktueller Forever ohne Bestätigung
Nutzbarkeit: bestehende Module + Referenz; Attribution Pflicht
Aktueller Prüfstatus: Basisdaten im Addon
Letzter tatsächlicher Zugriff: Konverter/Bestand (siehe Dateiköpfe)
Betroffene TOXIQLOOT-Bereiche: Loot-Navigation, Sammlungen
```

### A6 – AllTheThings / ATT Forever

```text
Quellen-ID: A6
Name: AllTheThings (ATT Forever)
Offizielle URL / Repository: AllTheThings WoW Addon (MIT)
Lokaler Pfad: tools/_external_data_2026-11-22/AllTheThings_Forever_db_probe/
Datentypen: Items, NPCs, Händler, cost=, Instanzen, Berufe, Fraktionen
Forever / Classic / gemischt: Forever-Probe
Datenherkunft: ATT MIT
Unabhängiger Nachweisstrang: ja für cost=/Vendor-Beziehungen; n(ID)≠i(ID)
Bekannte Einschränkungen: Verweise/bedingte Blöcke korrekt auflösen; Dropdon zählt nicht als 2. Beleg
Nutzbarkeit: Preis-/Händlergegenprüfung; Attribution
Aktueller Prüfstatus: in VendorBuyPrices_v3 eingeflossen
Letzter tatsächlicher Zugriff: Preis-Abgleich 2026-11-23
Betroffene TOXIQLOOT-Bereiche: VendorBuyPrices
```

### A7 – LibProfessionDB

```text
Quellen-ID: A7
Name: LibProfessionDB (über Tradebook SourceData)
Offizielle URL / Repository: über Tradebook-Paket (MIT; Urheber Pmptasty/Pimptasty laut Tradebook)
Lokaler Pfad: Data/Crafting/ProfessionRecipeSources_v1.lua, RecipeSourceDetails_v1.lua (abgeleitet)
Datentypen: Rezeptzauber, Created Items, Mats, Lehrer, Händler, Quest/Dropquellen
Forever / Classic / gemischt: Classic-übernommen + Forever-Anteile; IsBorrowed beachten
Datenherkunft: LibProfessionDB via Tradebook
Unabhängiger Nachweisstrang: classic_reference / gemischt
Bekannte Einschränkungen: nicht jeder Classic-Eintrag existiert unverändert auf Forever
Nutzbarkeit: Rezeptquellen-Gegenprüfung
Aktueller Prüfstatus: im Addon
Letzter tatsächlicher Zugriff: Rezeptquellen-Pipeline 2026-11
Betroffene TOXIQLOOT-Bereiche: Crafting-Quellen
```

### A8 – Tradebook

```text
Quellen-ID: A8
Name: Tradebook
Offizielle URL / Repository: Decoupled Lane Studio (MIT)
Lokaler Pfad: tools/_external_data_2026-11-22/Tradebook-Data/
Datentypen: RecipeVendors/Drops/Zones/Names, CommunityVendors/Trainers, Zones, RecipeItems, SourceData, Preise
Forever / Classic / gemischt: gemischt + Community-Scans
Datenherkunft: Tradebook MIT
Unabhängiger Nachweisstrang: community_estimate / gemischt
Bekannte Einschränkungen: Crafted-Vendor ≠ Recipe-Vendor; Map-ID ≠ X/Y; Scans unvollständig
Nutzbarkeit: Quellen/Namen/Preise mit Attribution
Aktueller Prüfstatus: aktiv
Letzter tatsächlicher Zugriff: 2026-11 Rezeptquellen/Preise
Betroffene TOXIQLOOT-Bereiche: RecipeSource*, NpcNames, BuyPrices
```

### A9 – Forever-Client / Ingame

```text
Quellen-ID: A9
Name: Installierter Forever-Client / Ingame
Offizielle URL / Repository: lokaler Client (Pfad je Installation, z. B. BattleNet …/_forever_/)
Lokaler Pfad: Client DB2; AddOns-Install; Screenshots Divine517
Datentypen: Tooltips, Händlerfenster, tatsächliches Verhalten
Forever / Classic / gemischt: Forever
Datenherkunft: Live-Client
Unabhängiger Nachweisstrang: forever_verified (nur bei echter Ingame-Prüfung)
Bekannte Einschränkungen: Offline-Smokes ≠ Ingame; Build-Nummer nicht zeitlos festschreiben
Nutzbarkeit: höchste Verhaltens-Wahrheit bei dokumentierter Prüfung
Aktueller Prüfstatus: Install-Sync üblich; Ingame-Aussagen nur mit Beleg
Letzter tatsächlicher Zugriff: Install-Sync / Nutzer-Feedback (pro Auftrag dokumentieren)
Betroffene TOXIQLOOT-Bereiche: gesamtes Addon
```

---

## B – Ergänzende Quellen (gezielte Gegenprüfung)

### B1 – TheWoWDB

```text
Quellen-ID: B1
Name: TheWoWDB
Offizielle URL / Repository: https://thewowdb.com/ · API https://thewowdb.com/api/v1/
Lokaler Pfad: keiner (API)
Datentypen: Items, NPCs, Spells, Zones; keine dokumentierte öffentliche Dropchancen-API (Stand 2026-11-22)
Forever / Classic / gemischt: Forever-Anteile
Datenherkunft: TheWoWDB
Unabhängiger Nachweisstrang: Metadaten möglich
Bekannte Einschränkungen: Attribution; kein Bulk-Drop-Import
Nutzbarkeit: Metadaten-Gegenprüfung nach Bedingungen
Aktueller Prüfstatus: geprüft 2026-11-22, kein Bulk-Import
Letzter tatsächlicher Zugriff: 2026-11-22 (docs/QUELLEN-LIZENZEN)
Betroffene TOXIQLOOT-Bereiche: optionale ID/Metadaten-Checks
```

### B2 – QuestieDB

```text
Quellen-ID: B2
Name: QuestieDB
Offizielle URL / Repository: https://github.com/Questie/QuestieDB
Lokaler Pfad: unbekannt / nicht importiert
Datentypen: Quests, NPCs, Items, Gebiete
Forever / Classic / gemischt: gemischt
Datenherkunft: QuestieDB (GPL-3.0)
Unabhängiger Nachweisstrang: eingeschränkt
Bekannte Einschränkungen: GPL-3 vs Projekt GPL-2.0-only – kein Import ohne Lizenzklärung
Nutzbarkeit: Vergleich nur; keine Übernahme ohne Freigabe
Aktueller Prüfstatus: kein Import
Letzter tatsächlicher Zugriff: 2026-11-22 Lizenzprüfung
Betroffene TOXIQLOOT-Bereiche: —
```

### B3 – NorgannonDB

```text
Quellen-ID: B3
Name: NorgannonDB
Offizielle URL / Repository: https://github.com/zmarotrix/NorgannonDB
Lokaler Pfad: unbekannt / nicht importiert
Datentypen: DB-Architektur, abgeleitete Daten
Forever / Classic / gemischt: gemischt / abgeleitet
Datenherkunft: u. a. QuestieDB + andere; GPL-3.0
Unabhängiger Nachweisstrang: nein (abgeleitet)
Bekannte Einschränkungen: nicht als unabhängiger Zweitbeleg; kein Import
Nutzbarkeit: Architekturvergleich
Aktueller Prüfstatus: kein Import
Letzter tatsächlicher Zugriff: 2026-11-22
Betroffene TOXIQLOOT-Bereiche: —
```

### B4 – WoW Forever Knowledge Base

```text
Quellen-ID: B4
Name: wow-forever-kb
Offizielle URL / Repository: https://github.com/gBlaku/wow-forever-kb · https://gblaku.github.io/wow-forever-kb/
Lokaler Pfad: unbekannt
Datentypen: JSON/CSV u. a.
Forever / Classic / gemischt: Classic/vmangos-Anteile gefunden
Datenherkunft: gemischt; Rechte unklar
Unabhängiger Nachweisstrang: nein für Forever-Drops
Bekannte Einschränkungen: Classic-Drops nicht als Forever-beobachtet ausgeben
Nutzbarkeit: vorsichtiger Vergleich
Aktueller Prüfstatus: kein Import
Letzter tatsächlicher Zugriff: 2026-11-22
Betroffene TOXIQLOOT-Bereiche: —
```

### B5 – WoWSims Forever

```text
Quellen-ID: B5
Name: WoWSims Forever
Offizielle URL / Repository: https://github.com/wowsims/forever
Lokaler Pfad: unbekannt
Datentypen: Item/Sim-Technikdaten
Forever / Classic / gemischt: Forever-Sim
Datenherkunft: MIT
Unabhängiger Nachweisstrang: Item-Technik, nicht Drops
Bekannte Einschränkungen: keine beobachteten Dropchancen
Nutzbarkeit: optionale ID-Gegenprüfung
Aktueller Prüfstatus: optional
Letzter tatsächlicher Zugriff: 2026-11-22
Betroffene TOXIQLOOT-Bereiche: —
```

### B6 – ForeverDungeonJournal

```text
Quellen-ID: B6
Name: ForeverDungeonJournal
Offizielle URL / Repository: Addon (lokal untersucht)
Lokaler Pfad: ggf. unter Tools/externe Addons – Pfad bei Nutzung dokumentieren
Datentypen: Instanzen, Bosse, Lootzuordnung
Forever / Classic / gemischt: Forever
Datenherkunft: Addon; Rechte vor Übernahme prüfen
Unabhängiger Nachweisstrang: Vergleich
Bekannte Einschränkungen: nicht ungeprüft übernehmen
Nutzbarkeit: Strukturvergleich
Aktueller Prüfstatus: Vergleichsquelle
Letzter tatsächlicher Zugriff: frühere Analysen 2026-11
Betroffene TOXIQLOOT-Bereiche: Dungeons/Raids-Vergleich
```

### B7 – Lootwise

```text
Quellen-ID: B7
Name: Lootwise
Offizielle URL / Repository: eigenständiges Loot-Addon (genaue URL bei Nutzung verifizieren)
Lokaler Pfad: unbekannt
Datentypen: Loot-UI, ggf. Daten aus mehreren Quellen
Forever / Classic / gemischt: unbekannt bis Prüfung
Datenherkunft: gemischt möglich
Unabhängiger Nachweisstrang: nur wenn Herkunft belegt; sonst Vergleich
Bekannte Einschränkungen: abgeleitete Daten ≠ zweiter Beleg
Nutzbarkeit: Strukturvergleich
Aktueller Prüfstatus: Kandidat / Vergleich
Letzter tatsächlicher Zugriff: frühere Erwähnung
Betroffene TOXIQLOOT-Bereiche: —
```

### B8 – Dropdon

```text
Quellen-ID: B8
Name: Dropdon
Offizielle URL / Repository: (bei Nutzung verifizieren)
Lokaler Pfad: unbekannt
Datentypen: Darstellung oft auf ATT-Basis
Forever / Classic / gemischt: abhängig von ATT
Datenherkunft: weitgehend ATT-abgeleitet (früherer Cursor-Befund)
Unabhängiger Nachweisstrang: **nein** neben ATT
Bekannte Einschränkungen: ATT+Dropdon = ein Strang
Nutzbarkeit: UI-Vergleich höchstens
Aktueller Prüfstatus: kein unabhängiger Beleg
Letzter tatsächlicher Zugriff: frühere Analyse
Betroffene TOXIQLOOT-Bereiche: —
```

### B9 – ForeverDB / forever-db

```text
Quellen-ID: B9
Name: ForeverDB / forever-db (zwei getrennte Projekte)
Offizielle URL / Repository: CurseForge forever-db Addon; https://foreverdb.net/ (getrennt!)
Lokaler Pfad: unbekannt / nicht als Runtime-Abhängigkeit
Datentypen: gemischt Classic+Forever (Addon); Netzangebot gesondert
Forever / Classic / gemischt: gemischt
Datenherkunft: unklar / gemischt – pro Projekt getrennt dokumentieren
Unabhängiger Nachweisstrang: nicht angenommen
Bekannte Einschränkungen: Namen verwechseln verboten; Herkunft vor Nutzung klären
Nutzbarkeit: vorerst kein Import
Aktueller Prüfstatus: bewusst getrennt, nicht übernommen
Letzter tatsächlicher Zugriff: 2026-11-22
Betroffene TOXIQLOOT-Bereiche: —
```

### B10 – Polestar_ItemDB

```text
Quellen-ID: B10
Name: Polestar_ItemDB
Offizielle URL / Repository: lokal entdeckt (URL bei Nutzung ergänzen)
Lokaler Pfad: lokal als ergänzende Item-Quelle entdeckt – Pfad bei Nutzung dokumentieren
Datentypen: Item-Infos
Forever / Classic / gemischt: unbekannt bis Prüfung
Datenherkunft: prüfen
Unabhängiger Nachweisstrang: eingeschränkt
Bekannte Einschränkungen: keine primäre Bossbeute-DB
Nutzbarkeit: ergänzende Item-Gegenprüfung nach Prüfung
Aktueller Prüfstatus: Kandidat
Letzter tatsächlicher Zugriff: frühere Entdeckung
Betroffene TOXIQLOOT-Bereiche: Items
```

### B11 – Forever Loot + Quests

```text
Quellen-ID: B11
Name: Forever Loot + Quests
Offizielle URL / Repository: früher identifiziert – URL bei Nutzung verifizieren
Lokaler Pfad: unbekannt
Datentypen: Loot/Quests
Forever / Classic / gemischt: Forever-Anspruch prüfen
Datenherkunft / Nutzungsrechte: vor Weiterverwendung prüfen
Unabhängiger Nachweisstrang: nein bis Beleg
Bekannte Einschränkungen: nur Vergleich bis Rechte klar
Nutzbarkeit: Vergleich
Aktueller Prüfstatus: Vergleichsquelle
Letzter tatsächlicher Zugriff: frühere Analyse
Betroffene TOXIQLOOT-Bereiche: —
```

### B12 – DFL Profession Journal

```text
Quellen-ID: B12
Name: DFL Profession Journal
Offizielle URL / Repository: bei Nutzung verifizieren
Lokaler Pfad: unbekannt
Datentypen: Berufsreferenz
Forever / Classic / gemischt: prüfen
Datenherkunft / Rechte: prüfen vor Übernahme
Unabhängiger Nachweisstrang: nein bis Beleg
Bekannte Einschränkungen: nicht frei übernehmen ohne Prüfung
Nutzbarkeit: Ergänzungsreferenz
Aktueller Prüfstatus: Kandidat
Letzter tatsächlicher Zugriff: Erwähnung
Betroffene TOXIQLOOT-Bereiche: Crafting-Vergleich
```

### B13 – Crafter's Journal

```text
Quellen-ID: B13
Name: Crafter's Journal
Offizielle URL / Repository: bei Nutzung verifizieren
Lokaler Pfad: unbekannt
Datentypen: Berufsdarstellung / Infos
Forever / Classic / gemischt: prüfen
Datenherkunft / Rechte: prüfen
Unabhängiger Nachweisstrang: nein bis Beleg
Bekannte Einschränkungen: Herkunft klären
Nutzbarkeit: Ergänzungsreferenz
Aktueller Prüfstatus: Kandidat
Letzter tatsächlicher Zugriff: Erwähnung
Betroffene TOXIQLOOT-Bereiche: Crafting-Vergleich
```

### B14 – WoW Forever Talent (Berufe / Items)

```text
Quellen-ID: B14
Name: WoW Forever Talent
Offizielle URL / Repository:
  https://wowforevertalent.com/professions/
  https://wowforevertalent.com/items/
Lokaler Pfad: (kein Import; nur Web-Referenz)
Datentypen: Berufsspells/Rezepte, Reagenzien, hergestellte Items, Skill-Farben (yellow/grey), TradeSkillCategory; Items-Metadaten
Forever / Classic / gemischt: Forever (öffentliche Clienttabellen)
Datenherkunft: unabhängiges Fan-Projekt; importiert u. a. SkillLine, SkillLineAbility, SpellName, SpellEffect, SpellReagents, ItemSparse, ItemSearchName, TradeSkillCategory
Unabhängiger Nachweisstrang: eingeschränkt – Clientdaten, aber **älterer Build** als TOXIQLOOT-Wago
Bekannte Einschränkungen:
  - Dokumentierter Clientbuild **1.60.1.70753** (Stand Seitennotiz 2026-11-03); TOXIQLOOT ProfessionDB_Forever nutzt **1.60.1.71037** → Talent ist Vergleich, nicht automatisch aktueller
  - Listet **12** Skill Lines (9 primary + 3 secondary); **kein** eigener Schurkengifte-Bereich → TOXIQLOOT-Bereich 13 gesondert
  - Kein Massenscrape; Trainer/Vendor/Drops nicht als Beta-Server-Wahrheit
  - Learn-Rank oft unrecorded; Orange/Yellow/Green/Grey aus Trivial-Ranks abgeleitet
Nutzbarkeit: gezielte Einzelseiten-Gegenprüfung von Rezepten/Mats/Kategorien; keine ungeprüfte Datenübernahme
Aktueller Prüfstatus: geprüft 2026-11-26 (Browser: /professions/); Ergänzungsquelle
Letzter tatsächlicher Zugriff: 2026-11-26 https://wowforevertalent.com/professions/
Betroffene TOXIQLOOT-Bereiche: Crafting, Specs, Item-Metadaten-Vergleich
```

**Regel:** Bei Berufs-/Rezeptabgleichen B14 **zusätzlich** zu A1 (Wowhead Forever EN+DE) und A2 (Wago 71037) berücksichtigen. Bei Konflikt Build/Zeitstempel dokumentieren; **71037 / Wowhead Forever** nicht stillschweigend durch 70753 ersetzen.

---

## C – Weitere Kandidaten (noch nicht vollständig geprüft)

Nicht als bestätigte Datenquellen behandeln, bis Identität, Herkunft und Nutzbarkeit geprüft sind:

| ID | Name | Status |
|---|---|---|
| C1 | Tnny's Mob Loot | unvollständig geprüft |
| C2 | Ultimate Professions | unvollständig geprüft |
| C3 | GuildAssistant | unvollständig geprüft |
| C4 | Forever Loot Finder | unvollständig geprüft |
| C5 | ForeverBrowser | unvollständig geprüft |
| C6 | Evergreen Journal | unvollständig geprüft |
| C7 | Quest Drop Rates | unvollständig geprüft |

---

## Pflege

1. Neue Quelle: Identität → Herkunft → Nutzbarkeit → Unabhängigkeit vs. Katalog → Eintrag → **keine** Auto-Übernahme in Produktdaten.  
2. Widersprüche zu alten Berichten dokumentieren, Historie nicht stillschweigend umschreiben.  
3. „Letzter tatsächlicher Zugriff“ nur nach echtem Zugriff aktualisieren.

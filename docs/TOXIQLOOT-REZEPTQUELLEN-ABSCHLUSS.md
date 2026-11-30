# TOXIQLOOT – Rezeptquellen konkret + Minimap-Tooltip (Abschluss)

- Datum: 2026-11-22
- Bearbeitet von: Claude Opus 5.5 (`claude-opus-5-5-medium`) in Cursor
- Backup vor Änderung: `_backup_rezeptquellen_2026-11-22\` (Projekt), Install-Stand vor dem Kopieren: `_backup_rezeptquellen_2026-11-22\_install_before_copy_2026-11-22\`
- **Ingame-Status: UNKNOWN** – Ulli hat diese Version noch nicht getestet.

## Kurzfazit

Der gelbe Fundort einer Rezeptzeile zeigt jetzt den Quellentyp, den NPC-Namen, die NPC-ID, die Zone (wenn bekannt) und einen Status. Beispiele: `Händler: Gina MacGregor (#843) · Forever-geprüft · +2 weitere` oder `Lehrer: Tomas (#1430, <Zone>) · Vanilla unbestätigt · +37 weitere`. Die Zone liefert der Client. Forever-geprüfte Händler stehen immer an erster Stelle. Nav3 wurde nicht angefasst, es ruft weiter `ns:GetRecipeFundortText(spellId)` auf. Der Minimap-Tooltip zeigt nur noch „TOXIQLOOT“.

## A. Auftrag und Umfang

| Punkt | Umsetzung |
|---|---|
| 1. Minimap-Tooltip nur „TOXIQLOOT“ | Die Zeile „Eigenstaendiger AtlasLoot-Nachfolger“ ist aus `Core\Minimap.lua` entfernt. Icon, Position und Drag sind unverändert. |
| 2. Konkrete Quellenanzeige ohne Nav3-Umbau | Neuer Service `Services\RecipeSource_Details.lua`, der die bestehende Bridge umhüllt. Die UI-Dateien sind byte-identisch zum Backup. |
| 3. NPC-Namen nur für benötigte IDs | `Data\Crafting\NpcNames_RecipeSources.lua` mit 968 IDs, alle aus den Quellenlisten. |
| 4. Forever-geprüfte Händler zuerst | In allen 707 Rezepten mit `v` steht der Händler an erster Stelle (Smoke-Check). |
| 5. Zweiter Prüfdurchgang | Siehe Abschnitt E. |
| 6. Vorhandene Smoke-Simulation | `smoke_nav3_repair_2026_11_22` wiederverwendet. Zusätzlich ein Offline-Skript in `tools\`, kein Addon. |
| 7. Install | 6 Dateien kopiert und per Hash verifiziert (Abschnitt F). |

Nicht gemacht (Verbote): kein Nav3-Umbau, Spyglass-verified nicht reaktiviert, keine erfundenen Namen, Zonen oder Dropchancen, keine anderen Addons angefasst, kein Webscraping (nur lokale Dateien).

## B. Geänderte und neue Dateien

| Datei | Art | Inhalt |
|---|---|---|
| `Core\Minimap.lua` | geändert (ausdrücklich beauftragt) | Eine `AddLine` entfernt |
| `TOXIQLOOT.toc`, `TOXIQLOOT_Forever.toc` | geändert (nötig zum Laden) | 3 Zeilen ergänzt, sonst identisch zum Backup |
| `Services\RecipeSource_Details.lua` | neu | Wrapper um `GetRecipeFundortText`, neue API `ns:GetRecipeSourceLines(spellId)` |
| `Data\Crafting\RecipeSourceDetails_v1.lua` | neu | Quellen-Details je Rezept-Zauber (2074 Einträge) |
| `Data\Crafting\NpcNames_RecipeSources.lua` | neu | NPC-Namen, uiMapID, Scan-Flag sowie 89 Questnamen |
| `tools\build_recipe_source_details_2026_11_22.py` | neu | Generator (überschreibt keine vorhandenen Dateien) |
| `tools\smoke_rezeptquellen_2026_11_22.py` | neu | Offline-Smoke für den Fundort |
| `tools\_probe_rezeptquellen_2026_11_22.py`, `tools\_probe_rezeptquellen_ts_2026_11_22.py` | neu | Nur-Lese-Prüfskripte |
| `docs\_qa_rezeptquellen_details_2026-11-22.json` | neu | Zählwerte des Generators |

Ladereihenfolge in der TOC:
- `RecipeSource.lua`, dann `RecipeSource_LootSources.lua`, dann `RecipeSource_ProfessionDB.lua`, dann **`RecipeSource_Details.lua`**.
- Die Daten werden nach `ProfessionRecipeSources_v1.lua` geladen. Der Zugriff passiert erst zur Laufzeit, die Reihenfolge ist also unkritisch.

`ProfessionRecipeSources_v1.lua` bleibt unverändert und dient als Rückfallebene. Es gibt kein zweites Berufsmodul und keine `_v4`-Dateien.

### Prioritätsreihenfolge im Fundort

1. Händler Forever-geprüft (`RecipeVendors.v`, zwei Quellen)
2. Eigener TOXIQLOOT-Lootfundort (Boss/Instanz, eventuell mit Everloot-%). Er stammt aus der bisherigen Kette und wurde unverändert übernommen.
3. „Nicht in Forever (laut Tradebook-Prüfung)“ (`x=1/4`, nur wenn kein geprüfter Händler existiert)
4. Lehrer „Forever gesichtet“: Der Lehrer hat das Rezept im Forever-Lehrerfenster angeboten (Tradebook-Community-Scan, Abgleich über englischen Namen und dieselbe Berufs-Skill-Line)
5. „Mit Beruf erlernt“
6. Drop oder Quest Forever-geprüft (`RecipeVendors.d/q`)
7. Drop aus dem Tradebook-Deep-Dive (`RecipeDrops.n`, **ohne Chance**). Status „2 Quellen“ oder „1 Quelle“.
8. Weltdrop mit Gegnerstufe (`RecipeDrops.w`)
9. Händler mit 1 Quelle, unbestätigt (`RecipeVendors.u`)
10. Lehrer, Drop, Quest oder Behälter aus LibProfessionDB, bei `b=true` mit „Vanilla unbestätigt“
11. Rückfall auf das alte Label oder den alten Fundort

Die Anzeige bleibt einzeilig. Mehrere NPCs werden als „+N weitere“ zusammengefasst (echte Gesamtzahl `tn/dn/tsn/vn`). Weitere Quellentypen erscheinen als „(+N Quellenarten)“, wenn die Zeile dadurch nicht zu lang wird. Die Zone wird nur über `C_Map.GetMapInfo(uiMapID)` zur Laufzeit ermittelt. Fehlt sie oder wird die Zeile länger als 80 Bytes, entfällt die Zone.

### Rezeptgegenstand und hergestelltes Produkt

Alle Quellen beziehen sich auf den **Rezept-Zauber** (Tradebook `recipeID` = TOXIQLOOT `spellId`) bzw. den Rezeptgegenstand (`ri`). Händlerinventare aus `CommunityVendors` werden **nicht** verwendet, nur Name und Position der NPCs. Ein Produktverkauf kann deshalb nicht als Fundort erscheinen.

Gegenprobe:
- `ProfessionDB.recipeItemForSpell` ist bei **0** Rezepten gleich dem hergestellten Produkt.
- Bei **0** Rezepten weicht es von Tradebook `RecipeItems` ab.

## C. Datenquellen und Attribution

| Quelle | Lizenz | Verwendung |
|---|---|---|
| Tradebook (Decoupled Lane Studio): `RecipeVendors`, `RecipeDrops`, `RecipeNpcZones`, `RecipeVendorNames`, `RecipeQuestNames`, `CommunityVendors`, `CommunityTrainers`, `Zones`, `RecipeItems` | MIT | Händler, Drops, Lehrer-Scans, uiMapIDs, englische Namen |
| LibProfessionDB (Pimptasty) über Tradebook `SourceData` | MIT | Lehrer-, Drop-, Quest- und Behälterlisten, Vanilla-Flag `b` |
| ForeverDB_Locales | GPL-3.0-Anteile | **Nicht verwendet** (Nachtrag 1–2; TOXIQLOOT ist GPL-2.0-only) |

Attribution steht im Kopf beider Datendateien und in `ns.RecipeSourceDetails.attribution`. NPC-Namen ausschließlich aus Tradebook MIT (siehe Nachtrag 2).

Gefilterte Platzhalter-Namen („UNUSED“, „Only GM“, „Reuse me“, `[`…) werden nie angezeigt. Stattdessen erscheint `NPC #id`.

## D. Zählmethodik und Zahlen

Die Zählungen stammen aus `tools\build_recipe_source_details_2026_11_22.py` (JSON) und `tools\smoke_rezeptquellen_2026_11_22.py` (echte Addon-Ladung über die TOC, WoW-API gemockt).

Methodik:
- **Aktive Rezepte:** unique `spellId` aus `Data\Crafting\*_effects_v1.lua` = **2526**. Über die Registry sind es ebenfalls 2526 unique, 2533 Zeilen inklusive Mehrfachgruppen.
- **Rezepte mit Details:** aktive `spellId` mit Eintrag in `SourceData`, `RecipeVendors` oder `RecipeDrops` = **2074**.
- **„Fundort vorhanden“:** `GetRecipeFundortText(spellId)` liefert einen nicht leeren String.

| Kennzahl | Wert |
|---|---|
| Fundort vorher (alte Kette) | 1968 / 2526 |
| Fundort nachher | **2094 / 2526** |
| davon mit NPC-ID `(#…)` | 1516 |
| davon mit Zone (Smoke mit gemocktem C_Map) | 681 |
| Fundort verloren gegenüber vorher | **0** |
| Neue %-Werte durch diese Änderung | **0** |
| Verbliebene alte Sammel-Labels | 31 (30× „Mit Beruf erlernt“, 1× „Unbekannt“, Spell 19435) |
| Max. Zeilenlänge (Bytes) | 90 |

Erste Zeile nach Quellentyp:

| Typ | Anzahl |
|---|---|
| Händler | 756 |
| Lehrer | 476 |
| Drop | 258 |
| Eigener Lootfundort (Instanz/Boss/Everloot) | etwa 230 |
| Weltdrop | 117 |
| Nicht in Forever | 98 |
| Quest | 40 |
| Mit Beruf erlernt | 32 |
| Behälter | 5 |
| Quellen uneinig / Unbekannt | 1 / 1 |

Datenbasis der 2074 Detail-Rezepte (Mehrfachnennung möglich):

| Merkmal | Anzahl |
|---|---|
| `v` Forever-Händler geprüft | 707 |
| `u` Händler mit 1 Quelle | 95 |
| `ts` Lehrer im Forever-Lehrerfenster gesehen | 295 |
| `t` Lehrer (LibProfessionDB, alle `b`/Vanilla) | 503 |
| `dr` Drop Deep-Dive / davon 2 Quellen | 286 / 181 |
| `w` Weltdrop | 206 |
| `d` klassische Drop-Liste | 385 |
| Quest (`q`/`fq`) | 80 |
| `a` mit Beruf erlernt | 33 |
| `x=1/4` nicht in Forever | 115 |
| Rezeptgegenstand bekannt (`ri`) | 1637 |

Vergleich der NPC-Abdeckung mit dem bisherigen Stand (etwa 696 unique NPC-IDs ohne Namen):

| Kennzahl | Wert |
|---|---|
| Referenzierte NPC-IDs (maximal 8 je Liste gespeichert) | 977 |
| Davon mit Namen (deDE / enUS Tradebook / ohne Namen) | 884 / 79 / 14 |
| uiMapID aus CommunityVendors / CommunityTrainers / RecipeNpcZones / keine | 112 / 79 / 170 / 616 |

## E. Prüfungen (zweiter kritischer Durchgang)

| Prüfung | Ergebnis |
|---|---|
| Lua-Ladung aller TOC-Dateien (lupa, Lua 5.1), Projekt und Install | `loadErrors=0` |
| Nav3-Smoke `smoke_nav3_repair_2026_11_22`, Projekt und Install | `checks=152 fails=0`, `craftingSpellRows=2533` (wie vorher) |
| Rezeptquellen-Smoke | `checks=2532 fails=0` |
| UI-Dateien (`UI\*`) gegenüber Backup | byte-identisch, also keine `ensureMid`/`midRows`-Regression möglich |
| Berufs- und Rezeptdaten (`*_effects_v1`, `ProfessionDB*`, `ProfessionRecipeSources_v1`) | byte-identisch, keine Rezeptverluste |
| TOC gegenüber Backup | nur die 3 neuen Zeilen; alle TOC-Pfade existieren; beide TOCs identisch |
| `,,` in geladenen Dungeon-Dateien (`*_v3fix.lua`) | 0. Treffer gibt es nur in nicht geladenen `_v2`/`_v3`-Altdateien. |
| Spyglass verified | TOC-Zeilen unverändert, nichts reaktiviert; keine Prozentwerte aus den neuen Daten |
| Fehlende Globals | `C_Map` fehlt im Mock; der Code prüft das und lässt die Zone dann weg |

Code-Review des neuen Service:
- Alle Tabellenzugriffe sind auf `nil` geprüft. `C_Map.GetMapInfo` läuft in `pcall` mit Cache.
- Lua-5.1-kompatibel, kein `goto`, keine Integer-Division.
- Die alte Kette bleibt erhalten, weil `_prev` beim Laden gebunden wird.
- Ungültige `spellId` ergibt `nil`, genau wie vorher.

## F. Install-Status

Nach Ziel `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\` wurden kopiert. Vor dem Kopieren war der Install-Stand hash-gleich mit dem Projekt-Backup.

| Datei | Hash Projekt = Install |
|---|---|
| `TOXIQLOOT.toc` | ja |
| `TOXIQLOOT_Forever.toc` | ja |
| `Core\Minimap.lua` | ja |
| `Services\RecipeSource_Details.lua` (neu) | ja |
| `Data\Crafting\RecipeSourceDetails_v1.lua` (neu) | ja |
| `Data\Crafting\NpcNames_RecipeSources.lua` (neu) | ja |

Die vorherigen Install-Versionen von TOC und Minimap liegen in `_backup_rezeptquellen_2026-11-22\_install_before_copy_2026-11-22\`. Andere Addons wurden nicht berührt.

## G. Offene Lücken und Ingame-Test

- **Ingame: UNKNOWN.** Bitte `/reload` und folgendes prüfen:
  - Der Minimap-Tooltip zeigt nur „TOXIQLOOT“.
  - Kochkunst: Fundort „Händler: Kendor Kabonka (#340, …)“.
  - Lederverarbeitung: Fundort „Lehrer: … · Forever gesichtet“.
  - Lange Fundortzeilen umbrechen nicht in die nächste Zeile. Die Länge ist auf etwa 80–90 Bytes begrenzt, die reale Breite wurde nicht gemessen.
- **Zonen:** 616 NPCs ohne uiMapID zeigen keine Zone. Es wird absichtlich nichts geraten. Ob `C_Map.GetMapInfo` im Forever-Client deutsche Namen liefert, ist ungetestet.
- **Lehrer „Vanilla unbestätigt“:** 503 Rezepte haben nur LibProfessionDB-Lehrerlisten mit `b=true`. Die Anzeige nennt den ersten benannten Lehrer, bevorzugt einen mit Position. Das ist ein Beispiel, keine bestätigte Zuordnung.
- **„Forever gesichtet“** beruht auf einem Abgleich des englischen Namens (Produktname laut ForeverDB enUS bzw. Rezeptname aus dem RecipeVendors-Kommentar) innerhalb derselben Skill-Line. Verzauberungen ohne Produkt werden so kaum erkannt.
- **Englische Namen:** 79 NPCs haben keinen deDE-Namen in ForeverDB und werden englisch angezeigt. 14 NPCs zeigen nur `NPC #id`.
- **Dropchancen:** `RecipeDrops` enthält Chancen. Sie werden bewusst nicht übernommen (Vorgabe „keine Dropchancen erfinden“; die Daten sind teils unbestätigt). Falls gewünscht, ist das ein eigener Auftrag mit Kennzeichnung.
- **Detailfenster (Mats-Frame) in Nav3** zeigt weiterhin die alte Rezeptgegenstand-Zeile, weil es nicht umgebaut wurde. `ns:GetRecipeSourceLines(spellId)` steht für eine spätere mehrzeilige Anzeige bereit.
- **Lizenzfrage deDE-Namen** (siehe C): Ulli entscheidet.
- Spell 19435 hat weiter „Unbekannt“, weil keine Daten vorliegen.

## Nachtrag 2026-11-22 – Lizenzkorrektur (NPC-Namen)

TOXIQLOOT ist GPL-2.0-only. ForeverDB_Locales enthält auch GPL-3.0-Quellen. Deshalb liest der Generator ForeverDB **gar nicht mehr**: keine deutschen oder englischen NPC-Namen, keine Questnamen und keine Item-Namen für den Lehrer-Abgleich.

- Namensquellen jetzt nur noch (englisch, MIT): Tradebook `CommunityVendors.lua`, dann `CommunityTrainers.lua`, dann `RankTrainers.lua`.
- uiMapID wie bisher aus Tradebook (`loc.m` bzw. `RecipeNpcZones` -> `Zones.lua`).
- Ohne Namen zeigt der Service `NPC #ID`. Quests ohne Namen erscheinen als `Quest: #ID`.
- Neu erzeugt: `Data\Crafting\NpcNames_RecipeSources.lua`, `Data\Crafting\RecipeSourceDetails_v1.lua`, `docs\_qa_rezeptquellen_details_2026-11-22.json`. Generator angepasst: `tools\build_recipe_source_details_2026_11_22.py`.
- Service, Nav3, Minimap und TOC sind unverändert.

Die Lizenzfrage aus Abschnitt C und G ist damit erledigt. Die Zahlen in Abschnitt D zu Namen, NPC-IDs und „Forever gesichtet“ sind überholt, es gelten die folgenden Werte.

| Kennzahl | vorher | jetzt |
|---|---|---|
| Referenzierte NPC-IDs | 977 | 957 |
| davon mit Namen | 963 | **201** (CommunityVendors 116, CommunityTrainers 65, RankTrainers 20) |
| nur `NPC #ID` | 14 | **756** |
| Questnamen | 89 | 0 (nur `#ID`) |
| Lehrer „Forever gesichtet“ (`ts`) | 295 | 35 (Abgleich nur noch über die Rezeptnamen in den RecipeVendors-Kommentaren) |
| Fundort-Zeilen mit benanntem NPC `(#…)` | 1516 | 943 |
| Fundort-Zeilen mit Zone (Smoke) | 681 | 420 |
| Fundort vorhanden | 2094 | 2094 (unverändert, 0 verloren, 0 neue %) |

Smoke-Ergebnisse (Projekt und Install): Rezeptquellen `checks=2532 fails=0`, Nav3 `checks=152 fails=0`, `loadErrors=0`.

Optional, offen für Ulli: Tradebook `RecipeVendorNames` (in RecipeVendors.lua) und `SourceNames` (in SourceData.lua) sind ebenfalls MIT. Sie würden vor allem Namen droppender Mobs ergänzen. Sie sind nicht freigegeben und werden deshalb nicht genutzt.

## Nachtrag 2 – Freigabe weiterer Tradebook-Namensquellen (FINAL)

Ulli hat zusätzlich `RecipeVendorNames` (aus RecipeVendors.lua) und `SourceNames` (aus SourceData.lua, LibProfessionDB) freigegeben. Beide sind Teil der Tradebook-Daten (MIT). **ForeverDB bleibt ausgeschlossen:** Weder Generator noch Addon lesen oder enthalten ForeverDB-Daten.

Namensreihenfolge (englisch): CommunityVendors, dann CommunityTrainers, dann RankTrainers, dann RecipeVendorNames, dann SourceNames, sonst `NPC #ID`. Platzhalter wie „UNUSED“ oder „Only GM“ werden weiter gefiltert. Quests bleiben ohne Namen (`#ID`).

Neu erzeugt: `NpcNames_RecipeSources.lua`, `RecipeSourceDetails_v1.lua` und die QA-JSON. Im Service wurde nur der Kopfkommentar korrigiert, die Logik ist unverändert.

**Finale Zahlen (diese Werte gelten, frühere Angaben zu Namen sind überholt):**

| Kennzahl | Wert |
|---|---|
| Referenzierte NPC-IDs | 957 |
| davon mit Namen | **937** (CommunityVendors 116, CommunityTrainers 65, RankTrainers 20, RecipeVendorNames 450, SourceNames 286) |
| nur `NPC #ID` | **20** |
| NPC-IDs mit uiMapID | 342 (CommunityVendors 110, CommunityTrainers 62, RecipeNpcZones 170); ohne Karte 615 |
| Rezepte mit Fundort | **2094 / 2526** (vorher 1968; 0 verloren; 0 neue %) |
| Fundortzeilen mit benanntem NPC `Name (#ID…)` | 1475 |
| Fundortzeilen mit Zone (Smoke mit gemocktem C_Map) | 562 |
| Lehrer „Forever gesichtet“ | 35 |
| Max. Zeilenlänge | 90 Bytes |
| ForeverDB-Anteil in Addon-Dateien | **0** |

Smoke-Ergebnisse (Projekt und Install): `loadErrors=0`, Rezeptquellen `checks=2532 fails=0`, Nav3 `checks=152 fails=0`, `craftingSpellRows=2533`. Ingame bleibt **UNKNOWN**.

## Nachtrag 3 – Berufsübersicht und Quellenabdeckung (Auftrag Abschnitt 13)

Abschnitt C (ForeverDB-Namen) und ältere Namenszahlen in D/G sind durch Nachtrag 1–2 **ersetzt**. Gültig ist nur Tradebook MIT + die Zahlen unten.

### A. Vollständige Berufsübersicht

Prioritätsregel (jedes Rezept genau einmal):

1. **Konkrete Quelle bestätigt**, wenn `RecipeSourceDetails` mindestens eines enthält: Forever-Händler `v`, Forever-Drop `fd`, Forever-Quest `fq`, Lehrer im Forever-Fenster gesehen `ts`, oder nur „mit Beruf erlernt“ `a`.
2. **Nur historische/abgeleitete Quelle**, wenn kein bestätigtes Merkmal, aber klassische/Tradebook-Listen: `u`/`t`/`dr`/`w`/`d`/`q`/`c`.
3. **Quelle unbekannt**, wenn kein Detail-Eintrag oder nur Marker wie `x` (nicht in Forever) ohne nutzbare Quelle.

Zählbasis: unique `spellId` aus aktiven `*_effects_v1.lua` = 2526. Skript: `tools/_count_profession_source_priority_2026_11_22b.py`.

| Beruf | Rezepte | Konkrete Quelle bestätigt | Nur historische/abgeleitete Quelle | Quelle unbekannt |
|---|---:|---:|---:|---:|
| Alchemie | 202 | 67 | 66 | 69 |
| Schmiedekunst | 506 | 138 | 282 | 86 |
| Kochkunst | 133 | 78 | 28 | 27 |
| Verzauberkunst | 262 | 71 | 132 | 59 |
| Ingenieurskunst | 275 | 63 | 141 | 71 |
| Erste Hilfe | 32 | 11 | 16 | 5 |
| Angeln | 3 | 0 | 0 | 3 |
| Kräuterkunde | 3 | 0 | 0 | 3 |
| Lederverarbeitung | 592 | 200 | 258 | 134 |
| Bergbau | 18 | 1 | 10 | 7 |
| Schurkengifte | 26 | 0 | 0 | 26 |
| Kürschnerei | 3 | 0 | 0 | 3 |
| Schneiderei | 471 | 162 | 222 | 87 |
| **Summe** | **2526** | **791** | **1155** | **580** |

Sammelberufe (Angeln, Kräuterkunde, Kürschnerei) und Schurkengifte haben in den aktuellen Detailquellen keine konkreten NPC-Zuordnungen; das ist als Datenlücke geführt, nicht als erfundene Quelle.

### B. Quellenabdeckung (finale Messung)

| Kennzahl | Wert | Methodik |
|---|---:|---|
| Eindeutige Rezepte (spellId) | 2526 | unique in `*_effects_v1` |
| Rezepte mit Detail-Eintrag | 2074 | `RecipeSourceDetails.bySpell` |
| Rezepte mit Fundort-Text | 2094 | Smoke `GetRecipeFundortText` nicht leer (inkl. Alt-Kette) |
| Quelleneinträge ProfessionRecipeSources | 1867 Zeilen | Inventar; Overlap 1863 Spells |
| Lehrer-NPC-IDs referenziert | in `t=`-Listen | bis 8 IDs/Rezept gespeichert; 503 Rezepte mit `t` |
| Händler Forever geprüft (`v`) | 707 Rezepte | Tradebook RecipeVendors |
| Händler unbestätigt (`u`) | 95 Rezepte | |
| Gegner/Drop-NPCs (`dr`/`d`) | 286 / 385 Rezepte | Deep-Dive / SourceData |
| Bossquellen in neuen Details | 0 neu | bestehende Loot-Fundort-Kette unverändert; keine Spyglass-ID als NPC |
| Questquellen | 80 Rezepte (`q`/`fq`) | Namen nicht eingebettet (nur `#ID`) |
| Fraktionsquellen | nicht separat gezählt | Ruf steht in Vendor-Voraussetzungen, kein eigenes Flag |
| Unbekannte Bezugsquellen | 580 Rezepte | Prioritätsstufe 3 oben |
| Classic/`b=true` übernommen | alle `t`/`d`-Vanilla-Zeilen | Status „Vanilla unbestätigt“ |
| Forever-bestätigt (Stufe 1) | 791 Rezepte | Prioritätsstufe 1 |
| Benannte NPCs | 937 / 957 | nur Tradebook MIT |
| ForeverDB in Addon | 0 | Lizenz GPL-2.0-only |

### E. Modell und Codeprüfung (belegt)

- Modell: Claude Opus 5.5 (`claude-opus-5-5-medium`) für produktiven Lua-/Datencode und Nachbesserungen.
- Cursor Auto: Koordination, Sicherung, unabhängige Hash-/Minimap-/Nav3-Gegenprüfung, Berufs-Prioritätstabelle, Abschluss.
- Zweiter Prüfdurchgang: Smoke Projekt+Install; Nav3 byte-identisch zu `_backup_rezeptquellen_2026-11-22`; ForeverDB-Treffer nur Kommentar „Keine ForeverDB-Daten“; Minimap nur eine `AddLine("TOXIQLOOT")`.
- Lizenzfehler gefunden und korrigiert: eingebettete ForeverDB-Namen entfernt, durch Tradebook MIT ersetzt.

### F. Spieltest

| Ebene | Status |
|---|---|
| Statisch / Smoke | PASS (2532 + 152 checks, 0 fails) |
| Install-Hash | PASS (geänderte Dateien Projekt=Install) |
| Ingame | **UNKNOWN** |

### G. Offene Datenlücken (kurz)

- 580 Rezepte ohne konkrete/historische Detailquelle (u. a. Sammelberufe, viele Schurkengifte).
- 20 NPCs nur als `NPC #ID`; Quests nur als `#ID`.
- Viele Zonen ohne uiMapID (615 NPCs).
- Lehrer „Forever gesichtet“ nur noch 35 (ohne ForeverDB-Itemnamen-Abgleich).
- Keine erfundenen Gegner für reine Weltdrop-Rezepte.

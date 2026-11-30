# TOXIQLOOT 1.1.1 – Gesamtprüfung Chatlinks und Bereiche

Stand: 2026-11-24 · Version lokal **1.1.1** · GitHub-Release **1.1.0** unverändert · **kein Publish**

## 1. Geprüfte Kategorien

| Kategorie | Datenpfad | UI-Pfad (TOC) | Ergebnis |
|---|---|---|---|
| Dungeons | `Data/Dungeons/*` | gemeinsame Item-Zeile Nav3 | Item-Chatlink-Pfad OK (authentisch) |
| Schlachtzüge | `Data/Raids/*` | gemeinsame Item-Zeile | OK |
| PvP | `Data/PvP/*` | gemeinsame Item-Zeile | OK |
| Fraktionen | `Data/Factions/*` | gemeinsame Item-Zeile + Faction-Filter | OK (Filter unabhängig von Links) |
| Berufe | Crafting + ProfessionDB | Rezeptzeile (`spellId`) + Material-/Detail-Icons | **Fehler gefunden und behoben** |
| Sammlungen | `Data/Collections/*` | gemeinsame Item-Zeile | OK |
| Weltbosse | `Data/World/*` | gemeinsame Item-Zeile | OK |
| Suche | `ns:SearchItems` | Item-Zeilen (nur `itemId`) | OK |
| Favoriten | `ns:FavouriteRows` | Item-Zeilen (nur `itemId`) | OK |

Geladene UI laut TOC: nur `UI/Main-nav3-dyn.lua`. Ältere `Main-nav2*` / `Main.lua` sind **nicht** geladen.

## 2. Untersuchte Klick- und Linkfunktionen

| Funktion / Muster | Vorkommen (geladen) | Bewertung |
|---|---|---|
| `ChatEdit_InsertLink` | nur über `Items_ChatLink.lua` | OK |
| `InsertItemChatLink` / `ItemChatLink` | Item-Zeilen, Mat-Icons, Detail-Icons | OK |
| `InsertRecipeChatLink` / `SpellChatLink` | Rezeptzeilen (Shift) | neu, kein Forge |
| `ItemTooltipHyperlink` / `SetItemByID` / `SetSpellByID` | Tooltips | OK (Tooltip darf `item:<id>` für SetHyperlink) |
| `ns:ItemLink` | leitet auf `ItemChatLink` | kein Forge mehr |
| `string.format(…::::::::80:::::::…)` | **entfernt** (nur Kommentar) | Ursache 1.1.0 behoben |
| `GetSpellLink` / `C_Spell.GetSpellLink` | `SpellChatLink` | nur wenn API echten `|Hspell:`-Link liefert |

## 3. Gefundene Fehler (nachgewiesen)

| # | Fehler | Datei / Stelle | Ursache |
|---|---|---|---|
| A | Chatnachricht verschwindet (bereits behoben) | `Items.lua` / `Items_ClientSafe` Forge | synthetisches `item::::::::80` |
| B | Shift+Klick auf Rezept öffnet nur Detail, kein Chatlink | `Main-nav3-dyn.lua` OnClick: `spellId`-Zweig vor CHATLINK | Reihenfolge |
| C | Material-Icons auf Rezeptzeile: kein Shift-Link, fangen Klick ab | `PaintRowMats` nur OnEnter | fehlendes OnClick |
| D | Detailfenster-Icons: kein Shift-Link | `ShowProfessionMats` | fehlendes OnClick |
| E | Enchant mit `itemId = 0` → „?“-Ergebnis-Slot | `ProfessionMats` + Lua truthiness | 0 ist truthy |
| F | „+N“ Overflow ohne Tooltip | `_matOverflow` ungenutzt | fehlende UI-Bindung |

**Nicht als Chatlink-Fehler bestätigt:** fehlende ProfessionDB-Zeilen (~398 Rezepte) → leeres/armes Detailpanel; Datenlücke, kein Forge. Teilweise gemildert durch `createdItemId` aus Entry-Daten + klareren Hinweistext.

## 4. Durchgeführte Korrekturen

| Datei | Änderung |
|---|---|
| `Services/Items_ChatLink.lua` | `SpellChatLink`, `InsertSpellChatLink`, `InsertRecipeChatLink`; Item-IDs ≤0 abweisen |
| `Services/Profession.lua` | `createdItemId` / Mats nur bei id > 0 |
| `Services/Profession_IconPreferItem.lua` | `preferItemId`; kein Icon für id 0 |
| `Services/Nav.lua` | `createdItemId` an Rezeptzeilen durchreichen |
| `UI/Main-nav3-dyn.lua` | CHATLINK zuerst; Mat-/Detail-Icon-Clicks; Overflow-Tooltip; Fallback-Created im Detail |

Unverändert gelassen: Nav3-Architektur, Loot-DBs, Kaufpreise v3, Everloot, Fraktionsdaten, Favoriten-Persistenz, GitHub 1.1.0.

## 5. Technische Tests

| Test | Art | Ergebnis |
|---|---|---|
| `tools/smoke_chatlink_paths_1_1_1.py` | Offline | PASS (kein Forge, CHATLINK vor Mats, kein rohes Insert in TOC-UI) |
| Forever `itemId = 0` in ProfessionDB_Forever | Offline Zählung | 48 Einträge (durch Guard abgefangen) |
| Ingame Item-Shift-Link (Ulli, vor dieser Gesamtprüfung) | Ingame | PASS (Chatlink-Dienst) |
| Ingame Rezept-/Mat-Shift-Link nach Fix | Ingame | **OFFEN** |
| Ingame Forever-`|Hspell:`-Akzeptanz | Ingame | **OFFEN** |

## 6. Testmatrix (Abnahme)

| Bereich | Aktion | Erwartung | Offline | Ingame |
|---|---|---|---|---|
| Dungeon-Item | Shift+Klick → Enter | Nachricht mit Itemlink | Struktur OK | offen / Item zuvor OK |
| Raid / PvP / Fraktion / Sammlung / Welt | Shift+Klick → Enter | wie oben | Struktur OK | offen |
| Suche / Favoriten | Shift+Klick Item | wie oben | Struktur OK | offen |
| Beruf Rezept | Shift+Klick | Spell- oder Created-Item-Link, **kein** Detailzwang | Struktur OK | offen |
| Beruf Rezept | normaler Klick | Detailpanel | Struktur OK | offen |
| Mat-Icon Zeile | Shift+Klick | Itemlink | Struktur OK | offen |
| Mat-Icon Zeile | normaler Klick | Detailpanel | Struktur OK | offen |
| Detail Created/Mat | Shift+Klick | Itemlink | Struktur OK | offen |
| Enchant itemId 0 | Detail öffnen | kein „?“-Created-Slot | Struktur OK | offen |
| Item nicht geladen | Shift+Klick | Hinweis, kein Fake-Link | Struktur OK | offen |

## 7. Nicht überprüfbar / offen

- Ob Forever `GetSpellLink` / `C_Spell.GetSpellLink` für Craft-Spell-IDs liefert und Chat `|Hspell:` annimmt (Fallback: Created-Item).
- Ob alle ~398 Rezepte ohne ProfessionDB-Zeile inhaltlich korrekt sind (Datenarbeit, nicht Chatlink).
- Einfluss fremder Chat-Addons (sekundär; Forge war primäre Ursache).
- Ctrl-Dressing-Room / `HandleModifiedItemClick` (nicht implementiert, kein Regressionsthema).

## 8. Unabhängige Cursor-Prüfung

Claims 1–6: **PASS** (TOC-Code + `smoke_chatlink_paths_1_1_1.py`).  
Claim 7: alte `Main-nav2*`/`Main.lua` noch mit Roh-`ChatEdit_InsertLink`, aber **nicht TOC-geladen**.

Nachprüfung fand zwei Restpunkte, beide nachgezogen:

- `matMoreBtn`-Leak in `ClearRowMats` → behoben (Hide + `_matOverflow = nil`)
- Detail-Refresh ohne `fallbackCreatedItemId` → behoben (`matsFrame.fallbackCreatedItemId`)

## 9. Bewertung Patch-Release 1.1.1

**Lokal vorbereitet, noch nicht freigabereif für GitHub/WowUp**, bis Ulli die Berufs-Shift-Klicks und Enchant-Details ingame bestätigt.

Checkliste vor Publish:

1. Ingame: Itemlink (Regression)  
2. Ingame: Rezept Shift+Klick  
3. Ingame: Material Shift+Klick (Zeile + Detail)  
4. Ingame: Enchant ohne Created-Item  
5. Danach erst Tag/Release 1.1.1 und WowUp-Asset

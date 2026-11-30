# TOXIQLOOT – Abschlussbericht Phasen D → A → B → C

Datum: 2026-11-22  
Projekt: `C:\Users\Divin\WoW Addon\TOXIQLOOT\`  
Installation: `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\`  
**HARD STOP**

## Phasenbewertung

| Phase | Status | Kurz |
|---|---|---|
| **D** Scrollbalken | **PASS** (statisch) | Dünne Track+Thumb-Scrollbar in Mitte + rechts; nur bei Overflow; Mausrad bleibt |
| **A** Gegenstandsanzeige | **PASS** (statisch) / **UNKNOWN** (ingame) | Preload, QuestionMark-Fallback, gedrosseltes `OnItemInfo`, Dropchancen aus `droprate.lua` |
| **B** Berufe | **PASS** (statisch) / **UNKNOWN** (ingame) | `spellId` statt Item; ProfessionDB; Klick → Mats-/Ergebnis-Frame; Rezeptfundort wenn bekannt |
| **C** Fraktionen | **PARTIAL** | Rufstufen DE; Anzeige über Phase-A-Fix; PRICE/FactionID-Metadaten noch nicht voll im Schema |
| Gesamt | **PARTIAL** | Technisch umgesetzt und installiert; Ingame-Bestätigung ausstehend |

---

## 1. Fehlerursachen (vorher)

1. Lange Listen ohne sichtbaren Scroll-Hinweis (nur Mausrad).  
2. Asynchrones `GetItemInfo` ohne zuverlässiges Neuzeichnen → Scroll-Hack nötig; Magenta bei Icon `0`.  
3. Berufe: AtlasLoot `PROF_ITTYPE` = **Zauber-IDs**, fälschlich als Items behandelt.  
4. Fraktionen: Daten da, aber gleiche Anzeigeprobleme + englische Rufstufen-Labels.

---

## 2. Phase D – Scrollbalken

- Neu: `UI/Scrollbar.lua` (schlank, Accent-Thumb, drag, Track-Klick, hide wenn `maxOffset==0`).  
- Mitte (`midScroll`) und rechts (`contentScroll`) für Gruppen- und Itemmodus.  
- Mausrad unverändert; Thumb verschiebbar.  
- Keine Pfeil-Buttons.

---

## 3. Phase A – Gegenstandsanzeige

- `RefreshItems` preloaded bis 40 Zeilen.  
- `PaintItems` immer Placeholder-Name/Icon.  
- `OnItemInfo` mit kurzem Debounce (`C_Timer.After 0.05`).  
- Events: `GET_ITEM_INFO_RECEIVED` (+ optional `ITEM_DATA_LOAD_RESULT`).  
- `ItemIcon`: nie `0`/leer an `SetTexture`.

### Dropchancen

- Neu: `Data/DropRates.lua` aus AtlasLoot `droprate.lua` (1696 Items).  
- Anzeige in Unterzeile / Tooltip: `X,X% Dropchance` bzw. Spanne bei mehreren NPC-Quellen.  
- Keine erfundenen Werte; fehlt → keine Anzeige.  
- Händler/Craft: typisch ohne Rate (nur wenn in Droprate-Datei vorhanden).

---

## 4. Phase B – Berufe

- Konverter schreibt für `PROF_ITTYPE` **`spellId`**.  
- `Data/ProfessionDB.lua`: Spell → Item, Skill, Mats/Counts (AL Profession.lua, GPLv2).  
- `Services/Profession.lua`: Name/Icon/Skill/Mats.  
- UI: gelbe Zauberzeile; **Klick** öffnet Mats-Frame (Ergebnis + Reagenzien + Quellenhinweis).  
- Rezeptfundort über `recipeItemForSpell` → `GetItemSources`, sonst „Lehrer / unbekannt“.

---

## 5. Phase C – Fraktionen

- Rufgruppen-Labels DE (Ehrfürchtig, Respektvoll, …).  
- Listen nutzen denselben Anzeige-Fix wie Phase A.  
- Forever-PvP-Fraktionen unverändert vorhanden (Teil-IDs).  
- **Noch offen:** strukturierte `PRICE`/`FactionID`-Felder im Datenmodell (AtlasLoot-Metadaten).

---

## 6. Geänderte / neue Dateien

| Datei | Rolle |
|---|---|
| `UI/Scrollbar.lua` | neu |
| `UI/Main-nav2.lua` | Scrollbars, Paint, Mats, Preload |
| `Services/Items.lua` | Events/Icon |
| `Services/Nav.lua` | spellId-Zeilen |
| `Services/Filter.lua` | spell-Zeilen durchlassen |
| `Services/Profession.lua` | neu |
| `Services/DropRates.lua` | neu |
| `Data/ProfessionDB.lua` | neu |
| `Data/DropRates.lua` | neu |
| `Data/Crafting/*.lua` | spellId |
| `Data/Factions/*.lua` | DE-Rufstufen |
| `Locale/deDE.lua` | neue Strings |
| `tools/convert_atlasloot.py` | PROF→spellId |
| `tools/build_toc.py` / TOC | neue Loads |

---

## 7. Automatische Prüfungen

| Prüfung | Ergebnis |
|---|---|
| `validate_db.py` | PASS (DropRates/ProfessionDB ausgenommen) |
| `check_nav_p0.py` | PASS |
| Brace-Balance Main-nav2 | OK |
| Installation gespiegelt | ja |

---

## 8. Ingame-Tests (ausstehend)

1. Mittelliste: Scrollbar sichtbar bei >16 Instanzen; Thumb ziehbar.  
2. Rechte Boss-/Itemliste: Scrollbar bei Overflow.  
3. Instanz öffnen: Items **ohne** Mausrad-Trick.  
4. Alchemie › Fläschchen: Zaubername; Klick → Mats.  
5. Ingenieurskunst + ein weiterer Beruf.  
6. Argentumdämmerung › Rufstufe: Items sichtbar; DE-Labels.  
7. Dropchance-Zeile bei bekanntem Boss-Loot (z. B. Todesminen).

---

## 9. Bekannte Lücken

- Suche indexiert noch keine Berufs-Zauber.  
- PRICE/Währung bei Fraktionen nicht als strukturierte Felder.  
- Theramore/Darkspear weiter Teilmenge.  
- Dropchancen sind NPC-bezogen in der Quelle; UI zeigt Item-Aggregat ohne Boss-NPC-Zuordnung.  
- Kein Ingame-PASS.

**HARD STOP. Keine Veröffentlichung.**

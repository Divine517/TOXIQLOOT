# TOXIQLOOT vs Forever Leveling BiS – Gegenüberstellung

**Datum:** 2026-11-29  
**Zweck:** Nur Analyse / Bericht – **keine Umsetzung**  
**Quellen:** CurseForge-Projektseite + Gallery-Screenshots (lokal gespiegelt unter `docs/_ref_forever_leveling_bis_2026_11_29/`), installiertes Addon `E:\…\AddOns\ForeverLevelingBiS\` (v1.7.2), TOXIQLOOT Theme/UI + Ingame-Screenshot Berufe

**Referenz-Bilder (CurseForge Gallery):**
| Datei | Inhalt |
|---|---|
| [01-intro.png](https://media.forgecdn.net/attachments/2238/447/01-intro-png.png) | BiS-Hauptfenster (Best in Slot) |
| [03-dungeon.png](https://media.forgecdn.net/attachments/2238/449/03-dungeon-png.png) | Dungeon Loot |
| [11-crafting.png](https://media.forgecdn.net/attachments/2238/457/11-crafting-png.png) | Crafting Patterns |
| [12-wishlist.png](https://media.forgecdn.net/attachments/2238/458/12-wishlist-png.png) | Wishlist |
| [15-settings.png](https://media.forgecdn.net/attachments/2238/461/15-settings-png.png) | Settings |
| [17-themes.png](https://media.forgecdn.net/attachments/2238/463/17-themes-png.png) | Themes Modern / Classic / Elwynn |

---

## 1. Was jedes Addon ist

| | **Forever Leveling BiS** | **TOXIQLOOT** |
|---|---|---|
| **Produktidee** | Leveling-**BiS-Berater**: Was ist *für dich* jetzt besser? | **Loot-Browser** (AtlasLoot-Nachfolger): Was droppt / craftet wo überhaupt? |
| **Kernfrage** | „Upgrade vs. was ich trage?“ | „Welche Items gibt es in dieser Gruppe?“ |
| **Öffnen** | `/bis`, Minimap | `/tox`, Minimap |
| **Autor / Lizenz** | Timearc / Thunder – **All Rights Reserved** | Divine517 / Gilde TOXIQ – **GPL-2.0-only** |
| **Version (Stand)** | v1.7.2-forever, Interface 16001 | lokal 1.1.2, Interface 16001 |
| **Datenlogik** | Stat-Weights, Score, Gain, Spec/Level-Filter; Wowhead-Forever-Daten laut Beschreibung | Offline-Katalog (Spyglass/AL/ATT/Everloot u. a.), keine Scores |

**Fazit Produkt:** Gleiche *Optik*-Familie, **komplett andere Aufgabe**. TOXIQLOOT ist kein BiS-Klon und soll keiner sein (steht so in `AGENTS.md` / `THIRD_PARTY.md`).

---

## 2. Visuelle Vorlage (Modern Theme)

TOXIQLOOT sagt das selbst:

```1:1:UI/Theme.lua
--[[ Modern palette inspired by Forever Leveling BiS Modern (look only; no BiS code). ]]
```

### Palette – praktisch 1:1 übernommen (Werte)

| Token | Forever Leveling BiS `Theme.lua` | TOXIQLOOT `Theme.lua` |
|---|---|---|
| WINDOW | `{0.059, 0.067, 0.082}` | gleich |
| TRACK | `{0.035, 0.039, 0.05}` | gleich |
| BOX / CARD-Basis | `{0.082, 0.094, 0.118}` | `T.CARD` gleich |
| SURFACE | `{0.125, 0.141, 0.173}` | gleich |
| RAISED | `{0.165, 0.184, 0.224}` | gleich |
| BORDER | `{0.2, 0.22, 0.26}` | gleich |
| TITLE (Gold weich) | `{0.91, 0.77, 0.35}` | gleich |
| GAIN / ACCENT (Mint) | `{0.2, 1, 0.6}` → `|cff33ff99` | `T.ACCENT` gleich |
| DIM | `{0.6, 0.63, 0.68}` | gleich |

**Was das heißt:** Wer beide Fenster nebeneinander sieht, erkennt sofort dieselbe „Modern Dark + Mint/Gold“-Familie. Das war Absicht (Vorlage), kein Zufall.

### Was BiS zusätzlich hat (Optik)

- Drei Themes: **Modern**, **Classic**, **Elwynn Forest** (Skin mit Zone-Art)
- Accent wählbar: Gold oder Klassenfarbe
- Opacity / Scale / Font-Size in Settings
- Gain-**Chips** (grüne/rote Kästchen mit +Score)
- Emblem/Icon in der Titelleiste

### Was TOXIQLOOT optisch übernimmt / nicht übernimmt

| Übernommen / ähnlich | Nicht übernommen |
|---|---|
| Flat dark WINDOW/TRACK/SURFACE | Theme-Switcher Classic/Elwynn |
| Mint-Akzent-Streifen an Auswahl | Gain-Chips / Score-Spalten |
| Weiche Gold-Titel | Spec/Level-Dropdown-Leiste oben |
| Schmale Scrollbars, Kartenflächen | Character-Panel „My gear“ |

---

## 3. Layout & Navigation

### Forever Leveling BiS (aus 01-intro / 03-dungeon / 11-crafting)

```
[ Titel + My gear | Stat weights | Settings ]
[ Class | Race | Spec | Level | Weapons | Look ahead ]   ← Charakter-Kontext
[ Best in slot | Dungeon loot | Crafting | Quests ]      ← horizontale Haupt-Tabs
+------------------+----------------------------------+
| Kontext-Liste    | Ergebnisliste (Scores, Gains)    |
| (Slots / Dungs / | gruppiert nach Quelle            |
|  Berufe)         |                                  |
+------------------+----------------------------------+
```

- **2-Spalten** + starke **Top-Filterleiste**
- Alles dreht sich um **„for you“** (Upgrades, vs worn, Skill rot/grün)

### TOXIQLOOT (Nav3, Ingame-Screenshot Berufe)

```
[ TOXIQLOOT | Suche | Fraktion | X ]
+--------+-------------+---------------------------+
| Haupt- | Mid-Baum    | Item-/Rezeptliste         |
| kats   | (Instanz /  | (+ optional Mats-Fenster) |
|        |  Beruf /    |                           |
|        |  Gruppe)    |                           |
+--------+-------------+---------------------------+
```

- **3-Spalten Explorer** (Windows-/Web-Navigation) – fachlich näher an **AtlasLoot** als an BiS
- Kein Spec/Level-Kontext; Browse der gesamten DB
- Detail: eigenes **Mats-Nebenfenster** (nicht in BiS-Crafting so gebaut)

**Fazit Layout:** Hautfarbe = BiS Modern; Skelett = AtlasLoot/Explorer.

---

## 4. Feature-Matrix (gegenüberstellen)

| Bereich | Forever Leveling BiS | TOXIQLOOT |
|---|---|---|
| Dungeon-Loot | Nur Upgrades für Spec/Level, Gain, Boss-Quests, Pin | Vollständige Boss-Listen, Drop%, Quellen expand |
| Raids | bewusst oft ausgeblendet (noch nicht offen / nicht Fokus) | Eigene Kategorie Schlachtzüge |
| Crafting | 5 Berufe, „For me / All“, Slot-Filter, Skill vs worn | 13 Berufe + Specs + Herstellbare Sets, volle Rezeptkataloge |
| Quests / TomTom | Kernfeature | nicht vorhanden |
| BiS-Scores / Weights | Kernfeature + API für andere Addons | nicht vorhanden |
| Wishlist / AH-Suche | ja | Favoriten (Sterne), keine AH-Suche |
| Welt / BoE | als BiS-Quellen | eigene Welt-/BoE-Nav (u. a. Stufe 40+) |
| Fraktionen / PvP / Sammlungen | als Quellenfilter | eigene Browse-Kategorien |
| Chat-Link Items | Itemnamen als Hyperlink-Optik in Listen | Shift-Link vorhanden; Mats-Produkt aktuell Spell-first (bekannter Bug) |
| Mehrsprachigkeit | viele Locales | deDE-fokussiert |
| Themes | 3 | 1 (Modern-inspiriert) |

---

## 5. Crafting-Vergleich (relevant für TOXIQ)

**BiS Crafting (11-crafting.png):**  
Beruf links → Slot-Zähler → Liste „patterns your skill …“ nach Quelle (Vendor / Trainer / Dungeon), Spalten Skill / For you / vs worn. Ziel: *Welche Patterns lohnen sich für mich?*

**TOXIQLOOT Berufe:**  
Beruf → Kategorie (Einhandwaffe etc.) → alle Rezepte der Gruppe, Skillstufe/A–Z, Fundort, Mat-Icons, Klick öffnet Detailfenster. Ziel: *Was gibt es, woher, welche Mats?*

Überlappung nur optisch + „Beruf existiert“. Inhaltlich komplementär, nicht konkurrierend als Kopie.

---

## 6. Nähe-Score (subjektiv, Report)

| Dimension | Ähnlichkeit | Kommentar |
|---|---:|---|
| Farbpalette Modern | **~95 %** | RGB-Werte deckungsgleich |
| Widget-Feeling (flach, Streifen, Gold-Titel) | **~70–80 %** | erkennbar verwandt |
| Informationsarchitektur | **~20–30 %** | BiS = Advisor; TOXIQ = Browser |
| Feature-Set | **~15 %** | kaum gemeinsame Kernfeatures |
| Code / Assets | **0 % (Soll)** | ARR vs GPL; Projektregeln: keine Übernahme |

---

## 7. Stärken / Lücken relativ zur Vorlage

**TOXIQLOOT wirkt „wie BiS“, weil:** dunkles Flat-UI, Mint `|cff33ff99`, Gold-Titel, schlichte Buttons, gleiche WINDOW/TRACK-Stufen.

**TOXIQLOOT ist kein BiS, weil:** keine Scores, kein Spec-Kontext, keine Quest-Pins, kein „vs worn“, anderes Nav-Modell.

**Wo die Vorlage TOXIQLOOT „strenger“ wirkt (nur Beobachtung, kein Auftrag):**
- BiS-Listen lesen sich wie eine Tabelle mit klaren Spalten (Skill, Gain, Rank)
- TOXIQ-Rezeptzeilen sind dichter (Name + Skill + Fundort + Mats in einer Zeile)
- BiS hat Display-Settings (Opacity/Accent/Theme); TOXIQ eher fest verdrahtetes Modern

**Wo TOXIQLOOT die Vorlage bewusst verlassen muss:**
- Vollkatalog AtlasLoot-Scope (Raids, alle Berufe, Weltbosse, BoE-Nav …)
- Offline-Browse ohne Charakter-Score
- GPL und eigene Datenpipeline

---

## 8. Rechtliches / Projektregeln (kurz)

- Forever Leveling BiS: **All Rights Reserved** – keine Code-/Grafik-Kopie.
- TOXIQLOOT dokumentiert ausdrücklich: nur optische Anregung (`THIRD_PARTY.md`, `AGENTS.md`).
- Vergleich hier: öffentliche Gallery + lokal installierte Dateien zur Palette/UI-Struktur – **keine** Übernahme.

---

## 9. Gesamturteil

Forever Leveling BiS war und ist die **visuelle DNA** von TOXIQLOOT (Modern-Theme).  
Fachlich ist TOXIQLOOT der **AtlasLoot-Nachfolger für Forever**, BiS der **Leveling-Gear-Advisor**.  

Wer beide nutzt, soll sie als **Pärchen** lesen: BiS sagt „zieh das an“, TOXIQLOOT sagt „das existiert hier / so craftest du es“.  
Optisch nah, produktmäßig klar getrennt – und so soll es laut Projektregeln auch bleiben.

---

*Ende Bericht – nichts umgesetzt.*

# TOXIQLOOT – Reparatur Navigation 3.0

**Datum:** 22.11.2026
**Bearbeitet von:** Claude, Modell `claude-opus-5-5-medium` (Opus 5.5)
**Grundlage:** `docs/TOXIQLOOT-FEHLERANALYSE-NACH-VETERAN-2026-11-22.md`
**Ergebnis:** Statisch und in einer Offline-Laufzeitsimulation (echte Lua-5.1-Engine, WoW-API-Attrappen) fehlerfrei. **Ingame: UNKNOWN.**

---

## 1. Bestätigte Fehler und Ursachen

| # | Fehler | Ursache | Status |
|---|---|---|---|
| A1 | `PaintMiddle` ruft `ensureMid(vis)` auf, Funktion existiert nicht | Generator hat Nav2-API falsch nachgebaut (richtig: `ensureMidBtn(i)`) | behoben |
| A2 | `PaintMiddle` indiziert `midRows`, existiert nicht | richtig: `midBtns` | behoben |
| A3 | **zusätzlich gefunden:** `midScroll:SetRange()` / `midScroll:SetOffset()` existieren nicht | `UI/Scrollbar.lua` kennt nur `SetScroll(offset, maxOffset, visible)` | behoben |
| B | Erneuter Klick auf geöffneten Eintrag klappt nicht zu | `SelectEntry` setzte `expandedEntryId` wieder, nachdem der Klick es auf `nil` gesetzt hatte | behoben |
| C1 | Inhalte rechts fehlten | Folge von A: `SelectEntry` ruft `PaintMiddle` **vor** `SelectGroup(nil)` auf → Absturz, die Items wurden nie geladen. Auch `ShowCategoryRoot` stürzte ab → Mittelspalte blieb leer | behoben (durch A) |
| C2 | **zusätzlich gefunden, schwer:** alle 34 aktiven Instanz-Dateien `Data/Dungeons/*_spyglass_v3.lua` hatten Lua-Syntaxfehler | Zeile `npcNote = "…",,` – doppeltes Komma ist in Lua ungültig; WoW lädt die ganze Datei nicht. Folge: Kategorie „Instanzen“ leer (vorher 74 statt 108 Einträge, 5227 statt 6947 Items) | behoben |
| C3 | **zusätzlich gefunden, klein (auch in Nav2):** Rezeptzeilen bekamen nie die vorgesehene Höhe 58 px | `currentItemRowH()` las `state`, bevor `local state` deklariert war → immer globales `nil` → immer 46 px | behoben |
| D | Gruppen „Category 2592 … 2598“ | Spyglass `AddCategories` und die Spyglass-Namenstabelle (`locales/enUS/crafting.lua`, Quelle wago TradeSkillCategory) haben bei 2592–2598 eine Lücke (2591 „Camping“ → 2599 „Miscellaneous“). Kein echter Name nachweisbar | ehrliches Label gesetzt |

Gegenprobe: Dieselbe Simulation gegen den alten Stand meldet `attempt to call global 'ensureMid' (a nil value)` und 34 Ladefehler – die Fehler sind damit reproduziert, nicht nur vermutet.

---

## 2. Geänderte / neue Dateien

**Bearbeitet (expliziter Reparaturauftrag):**

- `UI/Main-nav3-dyn.lua`
- `Data/Crafting/Alchemy_effects_v1.lua`, `Blacksmithing_effects_v1.lua`, `Cooking_effects_v1.lua`, `Enchanting_effects_v1.lua`, `Engineering_effects_v1.lua`, `Leatherworking_effects_v1.lua`, `Tailoring_effects_v1.lua` – je **eine Zeile** (`name`)
- `TOXIQLOOT.toc`, `TOXIQLOOT_Forever.toc` – nur die 34 Zeilen `Data\Dungeons\…_spyglass_v3.lua` → `…_spyglass_v3fix.lua`

**Neu:**

- `Data/Dungeons/*_spyglass_v3fix.lua` (34 Dateien) – byte-identisch zu v3, nur 224× `",,` → `",` in `npcNote`-Zeilen. Originale v3 unverändert. `npcTrust`/Boss-% unverändert (kein verified reaktiviert).
- `tools/fix_dungeon_double_comma_v3fix_2026_11_22.py` – erzeugt die v3fix-Dateien und stellt die TOC um (überschreibt nichts)
- `tools/smoke_nav3_repair_2026_11_22.lua` + `.py` – Offline-Simulation (lädt alle TOC-Dateien, klickt die Navigation durch)
- dieser Bericht

---

## 3. Geänderte Funktionen in `UI/Main-nav3-dyn.lua`

| Funktion | Änderung |
|---|---|
| `isTreeEntry(e)` (neu, lokal) | eine Stelle für „Baum-Kategorie“ = crafting / dungeons / raids |
| `onMidClick(self)` (neu, lokal) | **einziger** Klick-Handler der Mittelspalte; vorher war die Logik doppelt (Seed-Schleife + `ensureMidBtn`). Eintrag: Toggle auf/zu. Ist der Eintrag schon gewählt und rechts sind Items → nur Baum neu zeichnen, Inhalt bleibt. Sonst `SelectEntry`. Gruppe: ggf. Eintrag wählen, dann `SelectGroup` |
| `ensureMidBtn(i)` + Seed in `UI:Create` | nutzen `onMidClick` |
| `UI:BuildMiddleRows()` (neu) | flache Liste: Einträge + Untergruppen des einen aufgeklappten Baum-Eintrags; nutzt `ns:GetEntryGroups` (gleiche Zählung wie rechts), Gruppen ohne `id` oder ohne Items werden ausgelassen; Favoriten/Suche → leer |
| `UI:PaintMiddle()` | neu nach Nav2-Muster: `midBtns` / `ensureMidBtn`, Offset-Clamping, `midScroll:SetScroll(off, max, vis)`; Statusfarben wie Nav2; Marker `+` / `-` (ASCII statt ▶/▼, weil die WoW-Standardschrift diese Glyphen evtl. nicht hat) |
| `UI:SelectEntry()` | setzt `expandedEntryId` **nicht mehr**; Baum-Eintrag → `SelectGroup(nil)` = alle Gruppen rechts; sonst Nav2 `SetRightMode("groups")` |
| `UI:SelectGroup()` / `UI:GoBack()` | rufen am Ende `PaintMiddle()` (Hervorhebung der Untergruppe stimmt auch bei Wiederherstellung/Zurück) |
| `saveMem()` / `UI:SelectCategory()` | Aufklapp-Zustand wird pro Kategorie gespeichert und wiederhergestellt; beim Wechsel wird kein fremder Eintrag „mitgeschleppt“ |
| `state` | vorwärts deklariert (Fix C3) |

Verhalten jetzt:

- Eintrag anklicken (zu) → aufklappen + rechts alle Items des Eintrags
- Gleichen Eintrag nochmal → zuklappen, Auswahl und rechte Liste bleiben
- Untergruppe anklicken → rechts nur deren Rezepte/Beute
- Fraktionen / PvP / Sammlungen / Welt → unverändert Nav2: rechts Gruppenliste, dann Items, „Zurück“
- Favoriten / Suche → Mittelspalte leer, rechts Items

---

## 4. Prüfungen

| Prüfung | Ergebnis |
|---|---|
| `ensureMid(`, `midRows`, `SetRange`, `SetOffset`, Auto-Expand in `SelectEntry` | 0 Treffer (Projekt und Install) |
| Lua-5.1-Syntax aller 163 TOC-Dateien (`lupa`, `loadstring`) | 0 Fehler (vorher 34) |
| TOC: alle Dateien vorhanden | 163/163 |
| Simulation: Laden + Events + Navigation (152 Checks) | **152/152 bestanden**, Projekt **und** Install |
| Einträge geladen | 108 (vorher 74), 6947 Items (vorher 5227) |
| Instanzen / Schlachtzüge / Berufe | 34 / 10 / 13 Einträge, Auf-/Zuklappen, Gruppe, Speicher ok |
| Fraktionen / PvP / Sammlungen / Welt | 9 / 14 / 27 / 1 Einträge, Gruppen-Modus wie Nav2 ok |
| Rezeptzahlen `*_effects_v1` (`spellId`-Zeilen) | unverändert, Summe 2533; Simulation liefert ebenfalls 2533 Rezeptzeilen |
| Install = Projekt (SHA-256, alle TOC-Dateien + 2 TOCs) | 0 Abweichungen |

Simulation erneut ausführen (benötigt `lupa`, hier temporär unter `%TEMP%\tlq_lupa` installiert):
`py tools\smoke_nav3_repair_2026_11_22.py "<AddOn-Ordner>" "%TEMP%\tlq_lupa"`

---

## 5. Install

- Backup vor Sync: `_backup_repair_nav3_2026-11-22/_install_before_fix_sync/` (10 Dateien: 2 TOCs, `UI/Main-nav3-dyn.lua`, 7 Crafting-Dateien – Originalstand aus dem Install)
- Kopiert nach `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\`: 44 Dateien (10 geänderte + 34 neue v3fix). Keine SavedVariables, keine anderen Addons angefasst.

---

## 6. Was UNKNOWN bleibt

- **Ingame-Verhalten insgesamt** – die Simulation ersetzt Frames/Fonts/Tooltips durch Attrappen; Optik, Schriftbreiten, Clipping und echte Item-/Spell-Daten sind nicht geprüft.
- Ob die echte Bezeichnung von Kategorie 2592–2598 im Client existiert (evtl. leerer Name in TradeSkillCategory). Nicht in den lokalen Quellen.
- Die alten v3-Dateien liegen noch im Install-Ordner, sind aber nicht mehr in der TOC (wirkungslos).
- Die Ursache des `,,` im Generator `merge_spyglass_loot_v2`/v3-Remap ist nicht korrigiert – ein erneuter Lauf würde den Fehler wieder erzeugen.
- Tree-Einträge: „Zurück“ zeigt rechts die Gruppenliste (Nav2-Verhalten) – funktioniert, ist aber doppelt zur Mittelspalte.

---

## 7. Ingame-Prüfanleitung für Ulli

1. WoW Forever starten (oder `/reload`). Chat muss zeigen: „TOXIQLOOT … geladen – **108** Eintraege“. Keine Lua-Fehlermeldung.
2. `/tox` öffnen → **Instanzen**: Mitte zeigt Liste mit `+` vor jedem Namen (z. B. Die Todesminen).
3. Eintrag anklicken → `-` und darunter eingerückt die Bosse; rechts erscheint Beute („Alle Gruppen“).
4. Denselben Eintrag nochmal anklicken → klappt zu, rechts bleibt die Beute stehen.
5. Wieder aufklappen, einen Boss anklicken → rechts nur dessen Beute, Boss in der Mitte hervorgehoben.
6. **Berufe** → z. B. Kochkunst aufklappen → Gruppe „Weitere Rezepte (ohne Kategoriebezeichnung)“ anklicken → 7 Rezepte mit gelber Fundort-Zeile (Zeilen jetzt etwas höher).
7. **Schlachtzüge** → Geschmolzener Kern → Lucifron → Beute.
8. **Fraktionen**, **PvP**, **Sammlungen**, **Welt**: Eintrag → rechts Gruppenliste → Gruppe → Items → „Zurück“.
9. Kategorie wechseln und zurück → vorherige Auswahl und Aufklapp-Zustand sind wieder da.
10. Favoriten und Suche (Text eingeben, Enter) kurz testen.
11. Falls ein Fehler erscheint: Meldung abschreiben/Screenshot, zusätzlich `/tox debug` ausführen und die Chat-Zeile mitschicken.

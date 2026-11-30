# TOXIQLOOT 1.1.2 – drei Ingame-Fehler: Quellen-Aufklapper, Material-Scroll, Schließen

Stand: 24.11.2026 · Version bleibt lokal **1.1.2** · nicht veröffentlicht / nicht gepusht.
Unverändert: Loot-, Preis- und Everloot-Rohdaten, Navigation 3.0, Chatlinks (CHATLINK vor jedem Panel), Kaufpreise.

Offline-Smoke: `py tools/smoke_ingame_fixes_quellen_scroll_close.py [addon_root] [lupa_dir]`

---

## Fehler 1 – Quellen aufklappen fehlt / unbrauchbar

### Ursache
- Aufklappen war nur bei reinen Item-Zeilen möglich, angedeutet durch ein blasses `▶` im Namen (`|cff666666`), kein eigenes Bedienelement.
- Rezeptzeilen (`spellId`): `OnClick` öffnete `ShowProfessionMats` und kehrte zurück, bevor irgendein Aufklappen möglich war.
- `BuildItemView` übersprang `spellId`-Zeilen ausdrücklich (`not r.spellId`).
- Der gelbe Fundort war nur ein FontString – „2 Quellen“ / Quellenarten waren nicht nachvollziehbar.

### Geänderte Dateien
- `UI/Main-nav3-dyn.lua`

### Konkrete Korrektur
- Neuer Zustand `state.expandedSpellId` (exklusiv zu `state.expandedItemId`: Setzen des einen löscht das andere).
- `attachExpandBtn` / `setExpandGlyph`: eigener heller Aufklapp-Button (`▶`/`▼`, grün hinterlegt) links vom Icon auf **jeder** Item- und Rezeptzeile; der Ring wurde von x=8 auf x=28 verschoben. Fehlen dem Font die Glyphen, wird auf `UI-PlusButton-Up` / `UI-MinusButton-Up` ausgewichen. Tooltip: „Quellen aufklappen“ (bzw. „Quellen zuklappen“). Shift-Klick auf den Button verlinkt weiterhin im Chat.
- `UI:ToggleRowExpand(row)`: zentraler Umschalter für Item- und Rezeptzeilen.
- Rezept-Linksklick öffnet weiter `ShowProfessionMats` (Detailpanel bleibt); nur der Button klappt die Quellen unter der Zeile auf. Item-Linksklick klappt weiterhin auf; Rechts/Alt = Favorit; CHATLINK unverändert zuerst.
- `BuildItemView` bei aufgeklapptem Rezept: zuerst „Rezeptquellen (N)“ mit allen Zeilen aus `ns:GetRecipeSourceLines(spellId)`, danach „Hergestellt: …“ + `ns:GetItemAcquisitionView(createdItemId, { maxNpc = 10 })` und – falls > 0 und verschieden – „Rezeptgegenstand: …“ + Acquisition-View. Item-Zeilen wie bisher.
- `RefreshItems` und `SelectCategory` löschen beide Expand-Zustände.
- `UI:ScrollExpandedIntoView()`: passt `state.itemOff` so an, dass die aufgeklappte Zeile und bis zu 4 Unterzeilen sichtbar sind; `PaintItems` aktualisiert `contentScroll`.
- Paint: Button sichtbar bei Item-/Rezeptzeilen, versteckt bei Quellen-Unterzeilen und leeren Zeilen; das blasse Namenspräfix wurde entfernt. Überschriften in den Unterzeilen sind goldgelb.

### Prüfergebnis (offline)
- Lua-5.1-Compile (lupa) von `Main-nav3-dyn.lua`: OK.
- Smoke B1: alle Struktur-/Reihenfolge-Prüfungen bestanden (Button, Platzierung, Tooltip, CHATLINK-Reihenfolge, Rezept-Klick → Mats, Spell-Expand-Pfad, Clear-Stellen, Scroll-Anpassung, Paint).
- Älterer Smoke `tools/smoke_rezeptdetails_quellen_1_1_2.py` an `ToggleRowExpand` / `expandedSpellId` angepasst.

### Offene Ingame-Abnahme
- Rendert `▶`/`▼` im Forever-Font, oder greift die Plus/Minus-Textur?
- Rezept (z. B. mit „2 Quellen“) per Button aufklappen: Rezeptquellen + Hergestellt + Rezeptgegenstand sichtbar, Detailpanel öffnet dabei nicht.
- Rezept-Linksklick öffnet weiter das Materialfenster; Shift-Klick verlinkt.
- Aufklappen der letzten sichtbaren Zeile scrollt die Liste nach.
- Kategorie-/Gruppenwechsel klappt alles zu.

---

## Fehler 2 – Materialfenster: Höhe / Scrollen

### Ursache
- Der ScrollFrame hatte kein Mausrad – es gab keine Möglichkeit zu scrollen.
- Die Höhe war hart auf 420 px begrenzt; längere Inhalte (viele Materialien + Quellen) wurden abgeschnitten.

### Geänderte Dateien
- `UI/Main-nav3-dyn.lua`

### Konkrete Korrektur
- `EnsureMatsFrame`: `EnableMouseWheel(true)` + `OnMouseWheel` auf `matsFrame` und `matsFrame.scroll`; Schritt 28 px, geklemmt auf `0 … GetVerticalScrollRange()` (`matsScrollTo`, inkl. `UpdateScrollChildRect`).
- `ShowProfessionMats`: Höhe dynamisch – `contentH` aus dem Layout, Maximum `matsMaxHeight` = 75 % der Bildschirmhöhe (UIParent-Höhe, über effektive Skalierung umgerechnet), Minimum 220. Das Fenster wächst zuerst, erst darüber wird gescrollt; die Scroll-Range reicht bis zur letzten Zeile.
- Scroll auf 0 bei Rezeptwechsel und bei jedem expliziten Öffnen. Stille Aktualisierungen desselben Rezepts (Item-Infos nachgeladen) behalten die Position (geklemmt), damit das Fenster beim Lesen nicht nach oben springt.
- Zeilennamen `SetWordWrap(false)`; abgeschnittene Textzeilen zeigen den vollen Text im Tooltip.
- Ziehen, gespeicherte Position (`ns.db.matsFrame`) und `SetClampedToScreen(true)` unverändert.
- Gemeinsamer Pfad für alle 13 Berufe (keine berufsspezifische Logik).

### Prüfergebnis (offline)
- Smoke B2: alle Prüfungen bestanden (Mausrad auf beiden Frames, 28 px, Klemmung, 75 %/220/Skalierung, 420-Deckel entfernt, Reset bei Rezeptwechsel, kein Word-Wrap, Drag/Position/Clamp, Parent UIParent).

### Offene Ingame-Abnahme
- Rezept mit vielen Materialien und Quellen: Fenster wächst bis ca. 75 % Bildschirmhöhe, Mausrad erreicht die letzte Zeile.
- Rezeptwechsel startet oben.
- Verschobenes Fenster bleibt nach /reload an seiner Position und am Bildschirm geklemmt.
- Stichprobe über mehrere Berufe (z. B. Alchemie, Ingenieurskunst, Verzauberkunst, Kochen).

---

## Fehler 3 – Materialfenster bleibt offen, wenn das Hauptfenster schließt

### Ursache
- `matsFrame` ist an `UIParent` gehängt (Position ist UIParent-relativ); weder X, Esc, Toggle, Slash noch Minimap haben es beim Schließen des Hauptfensters versteckt.

### Geänderte Dateien
- `UI/Main-nav3-dyn.lua`

### Konkrete Korrektur
- `UI:Create`: `frame:HookScript("OnHide", …)` versteckt `matsFrame` – deckt X, Esc (`UISpecialFrames`), Toggle, Slash und Minimap ab, da alle das Hauptfenster verstecken.
- Toggle-Wrapper: ist das Hauptfenster nach dem Umschalten versteckt, wird `matsFrame` zusätzlich versteckt.
- X im Materialfenster versteckt weiterhin nur das Materialfenster.
- Kein Umhängen an das Hauptfenster; gespeicherte Position bleibt erhalten.

### Prüfergebnis (offline)
- Smoke B3: alle Prüfungen bestanden (OnHide-Hook, UISpecialFrames, Toggle-Wrapper, Mats-X).

### Offene Ingame-Abnahme
- Materialfenster offen → Hauptfenster per X, Esc, `/toxiqloot` (bzw. Slash-Toggle) und Minimap schließen: Materialfenster verschwindet jedes Mal.
- Materialfenster-X schließt nur das Materialfenster.

---

## Gesamt

| Prüfung | Ergebnis |
|---|---|
| `smoke_ingame_fixes_quellen_scroll_close.py` (Repo) | 53/53 bestanden |
| `smoke_ingame_fixes_quellen_scroll_close.py` (Spielordner) | 53/53 bestanden |
| `smoke_kaufpreise_v3_2026_11_23.py` | 24 Checks, 0 Fehler |
| `smoke_ui_preise_icon_2026_11_22.py` | 12 Checks, 0 Fehler |
| `smoke_rezeptdetails_quellen_1_1_2.py` | 1 veralteter String-Check (siehe Fehler 1) |

Sync: `UI/Main-nav3-dyn.lua` nach `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\UI\` kopiert (Hash identisch).

# Fehleranalyse – nach Veteran-Master-Stand

**Datum:** 22.11.2026  
**Frage:** Sind in der zuletzt umgesetzten Arbeit Fehler?  
**Antwort:** **Ja.** Mehrere konkrete Fehler sind nachweisbar (statisch). Ingame nicht erneut getestet.

---

## 1. Kritisch – Navigation 3.0 stürzt in `PaintMiddle` ab

**Datei:** `UI/Main-nav3-dyn.lua`

Die neue `PaintMiddle`-Funktion verwendet Variablen/Funktionen, die in dieser UI **nicht existieren**:

| Verwendet in PaintMiddle | Tatsächlich im File |
|---|---|
| `ensureMid(vis)` | existiert **nicht** (richtig: `ensureMidBtn`) |
| `midRows` | existiert **nicht** (richtig: `midBtns`) |

**Folge:** Beim Zeichnen der mittleren Spalte (nach Kategorie-/Eintragswahl) Lua-Fehler  
`attempt to call global/nil 'ensureMid'` bzw. Index auf `nil` (`midRows`).  
**Navigation 3.0 ist damit produktiv kaputt**, obwohl die TOC darauf zeigt.

**Ursache:** Generator `tools/build_main_nav3_from_nav2_2026_11_22.py` hat die Nav2-API falsch nachgebaut (`midRows`/`ensureMid` statt `midBtns`/`ensureMidBtn`).

---

## 2. Hoch – Aufklappen lässt sich nicht schließen

**Datei:** `UI/Main-nav3-dyn.lua` (Mid-`OnClick` + `SelectEntry`)

Ablauf bei Klick auf bereits geöffnete Beruf/Instanz:

1. Click setzt `expandedEntryId = nil` (soll zuklappen).
2. Danach ruft er `SelectEntry` auf.
3. `SelectEntry` enthält: `if not state.expandedEntryId then state.expandedEntryId = entryId end`

**Folge:** Zuklappen wird sofort wieder rückgängig gemacht. Expand-Toggle ist fehlerhaft.

---

## 3. Mittel – Berufsgruppen ohne echten Namen („Category 259x“)

In mehreren `*_effects_v1.lua` fehlt die Spyglass-Kategoriebezeichnung in `AddCategories`; der Rebuild schreibt dann Roh-IDs:

| Datei | Fehlerhafte Gruppe |
|---|---|
| `Cooking_effects_v1.lua` | `Category 2594` |
| `Alchemy_effects_v1.lua` | `Category 2592` |
| `Blacksmithing_effects_v1.lua` | `Category 2593` |
| `Enchanting_effects_v1.lua` | `Category 2595` |
| `Engineering_effects_v1.lua` | `Category 2596` |
| `Leatherworking_effects_v1.lua` | `Category 2597` |
| `Tailoring_effects_v1.lua` | `Category 2598` |

**Folge:** Spieler sieht sinnlose englische Platzhalter statt fachlicher Labels. Dateninhalt der Rezepte ist vorhanden, die **Benennung** ist falsch/unbrauchbar.

---

## 4. Mittel – Fachliche Überzeichnung im Abschlussbericht

Bericht `TOXIQLOOT-VETERAN-STRUKTUR-ABSCHLUSS-2026-11-22.md` bewertet Navigation 3.0 als „implementiert / PARTIAL“.

Nach dieser Analyse: Nav3 ist **nicht lauffähig** (Punkt 1). Korrektes Urteil wäre eher **FAIL** bis zum Fix von `PaintMiddle`.

Kochkunst „PASS nach Wirkung“ ist nur für die **bekannten** Spyglass-Primärkategorien fair; `Category 2594` widerspricht der Vorgabe „fachlich verständliche Kategorien“.

---

## 5. Niedrig / Hinweise (kein Sofort-Crash)

| Thema | Bewertung |
|---|---|
| `Main-nav3-expand.lua` ungenutzt | toter Rest, nicht in TOC – kein Runtime-Fehler |
| Spyglass-NPC-Remap (z. B. Aku'mai 4829) | Mapping selbst plausibel; Status bleibt candidate/conflicting – **kein** Sicherheitsrückfall auf verified |
| Rezeptzahlen vorher/nachher | keine Verluste in den geprüften `*_effects_v1` vs `*_complete_v3` |
| `isBorrowed` 1170 vs 1171 | kleiner Zählwiderspruch, kein Funktionsbruch |
| Multi-Stat-Filter | weiterhin nur Primärkategorie – Lücke, aber kein Syntaxfehler |

---

## Gesamt

| Gefundene Fehler | Schwere |
|---|---|
| `PaintMiddle` → `ensureMid` / `midRows` | **Kritisch** |
| Expand lässt sich nicht schließen | **Hoch** |
| „Category 259x“-Labels | **Mittel** |
| Bericht überbewertet Nav3 | **Mittel** (Dokumentation) |

**Ja – Fehler wurden gefunden.** Der schwerwiegendste ist der Nav3-`PaintMiddle`-API-Fehler; der allein reicht, um die neue Navigation im Client unbrauchbar zu machen.

**Ingame:** weiterhin **UNKNOWN** (diese Analyse ist statisch).

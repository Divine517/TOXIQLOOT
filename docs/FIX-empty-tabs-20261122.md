# Fix: leere Reiter trotz voller DB (2026-11-22)

## Ursache
SavedVariables `TOXIQLOOTDB.filters.quality = 0` (nur graue Gegenstaende).

Der Qualitaets-Button zyklierte `ALL → 0 → …`. Ein Klick reichte, um fast alle Lootlisten auszufiltern. `/tox stats` blieb korrekt (Registry unberuehrt); die UI zeigte 0 Items.

Beleg: `WTF\Account\TODESPHOENIX\SavedVariables\TOXIQLOOT.lua`

## Korrektur
- Filter-Sanitizing + Einmal-Reset von quality=0 (allein aktiv) beim Laden
- Qualitaetszyklus startet nicht mehr bei Grau: `ALL → 1 → 2 → 3 → 4 → 0`
- Wenn Filter alle Items einer Liste ausblendet → Auto-Reset + Chat-Hinweis
- Auto-Auswahl: erster Eintrag **mit** Items in der Kategorie
- `/tox debug` – raw/filtered/shown Counts
- `/tox resetfilters`

## Ingame
Nach `/reload`: Instanzen oeffnen, Items pruefen. Optional `/tox debug`.
Ingame-PASS erst nach User-Test.

# TOXIQLOOT – Beruf/Item-Zuordnung: Architektur-Nachtrag (2026-11-25)

Ergänzung zum Audit v2 (`TOXIQLOOT-BERUF-ITEM-ZUORDNUNG-AUDIT-2026-11-25-v2.md`), aus Code-Mapping (Explore).

## Zwei Wahrheiten im Client

| Frage | Quelle | Folge |
|---|---|---|
| In welchem Beruf **erscheint** das Rezept in der Nav? | `*_effects_v1.lua` → `entry.id` (`Registry` / `Nav`) | Kein Filter gegen `ProfessionDB.prof` |
| Welcher Beruf steht in **Skill-/Badgetext**? | `ProfessionDB.prof` via `ns:GetProfessionSpell` → `ProfessionSkillText` | Unabhängig vom Entry |

Deshalb wirken die 6 Schmiede-Panzer unter Lederverarbeitung besonders falsch: Liste = Leder, Untertitel kann „Schmiedekunst …“ zeigen.

## Lookup-Reihenfolge (Inkonsistenz)

- **`ns:GetProfessionSpell`** (`Services/Profession.lua`): zuerst Classic `ProfessionDB.spells`, dann Forever.
- **`DM:GetProfessionSpell`** (`Services/DataModel.lua`): zuerst Forever, dann Classic.

UI/Sortierung nutzen überwiegend `ns:GetProfessionSpell`. Forever-Overlay „gewinnt“ dort also **nicht**, wenn dieselbe `spellId` schon in Classic steht (u. a. Enchant `14810`: Effects-Item Forever, DB-Item Classic).

## Spyglass-Generator

In `tools/rebuild_professions_spyglass_effects_v1_2026_11_22.py` ist der SkillLine-Filter faktisch wirkungslos (`skillLine == skill or True`). Falsch eingeordnete Spyglass-Kategorien landen ungeprüft im Entry – erklärt die LW-Mail-Fälle.

## Aktiv vs. Legacy

TOC lädt nur `*_effects_v1.lua` + ProfessionDB*. Ältere `*.lua` / `*_complete*.lua` liegen ungeladen auf Disk; CraftableSets-Builder liest Legacy-`Blacksmithing.lua` usw. nur offline für Forever-Set-Gruppen.

## Empfohlene Fixes (noch nicht umgesetzt)

1. Die 6 Spells aus `Leatherworking_effects_v1` entfernen (in Schmiede belassen).
2. Generator-Filter `or True` entfernen und Effects neu bauen.
3. Lookup-Reihenfolge Classic/Forever vereinheitlichen (eine Policy).
4. 398 Effects-Zeilen ohne ProfessionDB: Forever-DB nachziehen oder UI kennzeichnen.

# TOXIQLOOT Navigation 2.0 – Abschlussbericht

**Datum:** 2026-11-22  
**Status:** **PARTIAL** (statisch geprüft, Ingame UNKNOWN)

## 1. Fehlerursachen
| Problem | Ursache |
|---|---|
| Leere Listen bei Ragefire/Ingenieurskunst | SavedVariables-Filter **Q:1** blendete Nicht-Weiss aus |
| Mehrfach „Armor“ grün | Identische `groupId = "armor"` für mehrere Gruppen |
| Umständliche Navigation | Mid-Spalte wurde durch Bossliste ersetzt |
| EN-Labels Engineering/Armor/… | Konverter las `AL["Armor"].." - "..ALIL["Head"]` nicht |

## 2. Navigationslogik (Explorer)
- **Links:** Hauptkategorien (dauerhaft)
- **Mitte:** Einträge der Kategorie (dauerhaft, Level-sortiert) – wird **nicht** durch Bosse ersetzt
- **Rechts:** Untergruppen (Bosse/Rezeptgruppen) → Klick → Gegenstände; **Zurück** nur rechts eine Ebene hoch

## 3. Filter
- Einmal-Reset aller Qualitätsfilter (`_filterFix = 2`) → Standard **Alle Qualitäten**
- Aktiver Filter klar als `Qualität: N` beschriftet

## 4. Deutsch
- UI-Locale `Locale/deDE.lua`
- Berufe/Gruppen neu konvertiert: Ingenieurskunst, Alchemie, Rüstung – Kopf, Feuerwerk, …
- Boss-/Itemnamen weiter vom Client (`GetItemInfo`)

## 5. Geänderte Dateien
- `UI/Main-nav2.lua` (aktiv in TOC; `Main.lua` Altstand)
- `Locale/deDE.lua`
- `Core/Settings.lua` (Filter-Migration)
- `tools/convert_atlasloot.py`, `tools/build_toc.py`
- `Data/**` (gezielter Reconvert wegen Gruppennamen/IDs)
- TOC → `Main-nav2.lua` + Locale

## 6. Automatisierte Prüfungen
- validate_db: 0 errors, 5880 unique
- Engineering: 16 unique group ids (keine Armor-Duplikat-IDs)
- TOC lädt Main-nav2 + Locale
- Install synchronisiert nach Forever AddOns

## 7. Ingame-Tests (User, `/reload`)
A Instanzen → Ragefire → Boss → Beute → Zurück (Mid bleibt Instanzliste)  
B Instanzwechsel Todesminen / Schattenfang  
C Berufe → Alchemie → Heiltränke (keine Dungeon-Items)  
D Kategoriewechsel ohne Vermischung  
E Qualitätsfilter „Alle Qualitäten“ zeigt Loot  
F Deutsche Labels + Umlaute

## 8. Einschränkungen
- Manche AL-Keys ohne DE-Map bleiben EN (z. B. Parts, Projectile)
- Shared Sets weiter nicht konvertiert
- Ingame-PASS ausstehend

**HARD STOP.**

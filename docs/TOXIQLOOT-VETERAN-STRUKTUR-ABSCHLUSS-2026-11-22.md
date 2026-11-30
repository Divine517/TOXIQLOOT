# TOXIQLOOT – Veteran-Struktur Abschlussbericht

**Datum:** 22.11.2026  
**Auftraggeber:** Ulli  
**Projekt:** `C:\Users\Divin\WoW Addon\TOXIQLOOT\`  
**Install:** `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\`  
**Arbeitszeit (nachvollziehbar):** aktive Entwicklungs-/Prüfarbeit in dieser Master-Sitzung ca. 2–3 Stunden (kein künstliches 8h-Auffüllen; Budget nicht ausgeschöpft).

---

## Phase 1 – Absicherung (PASS)

| Prüfung | Ergebnis |
|---|---|
| Projekt vs. Install vor Fix | **Install veraltet:** Spyglass noch als `verified` + `forever_confirmed`; kein Candidates-File; alte Safe mit Spyglass-Fallback |
| Sicherung | `_backup_veteran_master_2026-11-22\` (+ Install-Snapshot der kritischen Bindings) |
| Install-Absicherung | Safe/Verified-Clear/Candidates/TOC/Scholomance-Soft-Strip synchronisiert; später Vollsync nach Statik |
| Unsichere Forever-% | **0** (Safe verweigert Spyglass) |
| SavedVariables / andere Addons | unberührt |

### Spyglass-ID-Typen (kritischer Fund)

| Feld | Bedeutung |
|---|---|
| Spyglass `id` / `AddBossLoot(id)` | **interne Boss-/DB-ID**, keine Creature-NPC-ID |
| Spyglass contribute `npc` | echte Creature-NPC-ID (wenn vorhanden) |

**Beweis BFD Aku'mai:** `id=2910`, `npc=4829` (`.contribute/data/dungeons/blackfathom_deeps.json`).

Contribute-Scan: **292/292** Einträge mit `npc`-Feld haben `id ≠ npc`.  
Kandidaten v3: **223** auf Contribute-NPC gemappt, **1** ohne Mapping; weiterhin **0 verified**.

Dateien: `docs/_qa_spyglass_id_types_2026-11-22.json`, `Data/BossNpcBindings_Spyglass_Candidates_v3.lua`, `Data/Dungeons/*_spyglass_v3.lua`.

---

## A. AtlasLoot-Strukturanalyse

Quelle: `docs/_phase2_atlasloot_fachstruktur_2026-11-22.md` (Otari).

| Hauptbereich | AtlasLoot (Otari) | TOXIQLOOT | Verbesserung / Offen |
|---|---|---|---|
| Dungeons/Raids | kombiniert, oft Direkt-Boss | getrennt `dungeons`/`raids` | getrennt belassen |
| Crafting | Skill-Rang + Slot/Funktion | bisher ItemClass/`essen` | **Forever SpellEffect-Kategorien** (Spyglass) |
| Kochkunst | nur Skill-Seiten | jetzt Stat-/Effektgruppen | Multi-Stat-Tags nur primär (Spyglass) |
| Enchanting | Slot-Gruppen | Slot-Gruppen Forever | Effekt-Zweitfilter noch ausbaubar |
| PvP / Fraktionen / Sets | eigene Menüs | vorhanden | Feinschliff offen |
| World/Rares/Events | detailliert | `world` partiell | Offen |

---

## B. Berufsübersicht

Quellenbasis: Spyglass `db/generated/recipes/*.lua` (Wago SkillLineAbility/**SpellEffect**, Build 1.60.1.70938, MIT).  
Module: `Data/Crafting/*_effects_v1.lua` (keine Rezeptverluste vs. `*_complete_v3`).

| Beruf | Rezepte vorher | Rezepte nachher | Kategorien | Stat-/Effektfilter | Quellen | Status |
|---|---:|---:|---|---|---|---|
| Kochkunst | 133 | 133 | 17 (Stärke/Agi/Int/Ausdauer/AP/Spell Power/…) | Primärkategorie Forever | ProfessionRecipeSources_v1 | **PASS** |
| Alchemie | 202 | 202 | 13 (Heilung&Mana, Elixiere, Flasks, Öle, Transmutation, …) | Verwendungszweck | dito | **PASS** |
| Schmiedekunst | 512 | 512 | 34 (Forever SkillLine-Slots/Typen) | Slot/Typ | dito | **PASS** |
| Schneiderei | 471 | 471 | 18 | Slot/Typ | dito | **PASS** |
| Lederverarbeitung | 593 | 593 | 26 | Slot/Typ | dito | **PASS** |
| Verzauberkunst | 262 | 262 | 21 (Kopf…Umhang, Waffen, Öle, …) | Slot | dito | **PARTIAL** (Effekt-Zweitachse offen) |
| Ingenieurskunst | 275 | 275 | 17 | Einsatz/Typ | dito | **PASS** |
| Erste Hilfe | 32 | 32 | 4 | Fachgruppen | dito | **PASS** |
| Bergbau | 18 | 18 | 3 | Sammel | dito | **PASS** |
| Kräuterkunde | 3 | 3 | 1 | Sammel | dito | **PASS** |
| Angeln | 3 | 3 | 1 | Sammel | dito | **PASS** |
| Kürschnerei | 3 | 3 | 1 | Sammel | dito | **PASS** |
| Gifte | 20 | 26 | 1 | Spyglass-Liste (+6) | dito | **PASS** |

Tags-Index: `ProfessionEffectTags_v1.lua` (primäre Kategorie je Spell).

---

## C. Kochkunst im Detail

| Kategorie (DE) | Spyglass-EN (SpellEffect) | Beispiel |
|---|---|---|
| Stärke | Strength Food | Forever SkillLine-Kategorie |
| Beweglichkeit | Agility Food | |
| Intelligenz | Intellect Food | |
| Ausdauer | Stamina Food | |
| Zauberschaden | Spell Damage Food | |
| Angriffskraft | Attack Power Food | |
| Kampfwerte | Combat Prowess Food | |
| Rüstung | Armor Food | |
| Alltagsgerichte / Getränke / Angler / Winterhauch / Lager | Everyday / Drinks / … | |
| Wirkung unbekannt | tox-only Rest | 3 Spells ohne Spyglass-Kategorie |

**Beleg:** Spyglass-Generator-Kommentar „from wago.tools … SpellEffect“. **Nicht** aus Rezeptnamen geraten.

**Kombinierte Effekte:** Client liefert **eine** Primärkategorie je Rezept. Mehrfachfilter über zusätzliche SpellEffect-Zerlegung = noch offen (`ProfessionEffectTags` vorbereitet).  
Unklare Rezepte → Gruppe `Wirkung unbekannt`.

---

## D. Navigation 3.0

| Punkt | Stand |
|---|---|
| Implementiert | **Ja** – `UI/Main-nav3-dyn.lua` (TOC aktiv) |
| Funktionsweise | Col1 Kategorien; Col2 aufklappbare Einträge (▶/▼) mit Untergruppen; Col3 Items/Rezepte direkt |
| Geprüfte Pfade | Statisch: Crafting/Dungeons/Raids expandieren; Ingame **UNKNOWN** |
| Scroll | Mid/Right-Scrollbar aus Nav2 übernommen |
| Bekannte Probleme | Ingame-Feinschliff ausstehend; Fraktionen/PvP ohne Expand-Baum (bewusst) |

---

## E. Datenqualität

| Thema | Status |
|---|---|
| 224 Bossbindungen | 0 verified; candidates/conflicting; v3 mit echten NPCs wo Contribute `npc` existiert |
| 977 Spyglass-Item-Kandidaten | erhalten; Soft 11 entfernt; keine Forever-% |
| Everloot | 2331 Zeilen erhalten; Boss-% nur über verified → 0 |
| Rezeptquellen | 1867 Export; ~1661 nutzbar; `isBorrowed`: JSON 1170 / Lua **1171** (Lua maßgeblich) |
| Herkunft | Spyglass MIT, LibProfessionDB/Tradebook MIT, Everloot CC BY-SA |

---

## F. Geänderte / neue Dateien (Auswahl)

- `Services/BossNpcBindings_Safe.lua` (Install synchronisiert)
- `Data/BossNpcBindings_Spyglass_Candidates_v3.lua`
- `Data/Dungeons/*_spyglass_v3.lua` (34)
- `Data/Crafting/*_effects_v1.lua` (13 Berufe)
- `Data/Crafting/ProfessionEffectTags_v1.lua`
- `UI/Main-nav3-dyn.lua`
- `TOXIQLOOT.toc` / `TOXIQLOOT_Forever.toc`
- Docs/QA-JSONs unter `docs/_qa_*` und `_phase2_atlasloot_*`
- Backup: `_backup_veteran_master_2026-11-22\`

---

## G. Vorher/Nachher (konkret)

| Bereich | Vorher | Nachher |
|---|---|---|
| Install Boss-%-Risiko | Spyglass `verified` + Safe-Fallback | geleert + Safe verweigert Spyglass |
| Spyglass-IDs | Boss-DB-IDs als `npcId` | Contribute-NPC gemappt, `spyglassBossId` getrennt |
| Kochkunst | `essen` / `sonstiges` | 17 Effekt-/Nutzengruppen |
| Enchanting | ItemClass-Mix | 21 Slot-/Produktgruppen Forever |
| Navigation | Gruppen erst rechts | Expand-Baum in der Mitte (Nav3) |
| Rezeptquellen | ~288 Fundorte | + LibProfessionDB/Tradebook-Labels |

---

## H. Tests

| Art | Inhalt |
|---|---|
| Statisch geprüft | TOC-Pfade existieren; 0 verified; Rezeptzahlen vorher=nachher; Spyglass id≠npc; Install synchron |
| Fachlich an Daten geprüft | Cooking/Alchemy/Enchanting Kategorien aus SpellEffect-Datei; BFD 2910→4829 |
| Im WoW-Client | **UNKNOWN** |
| Noch nicht geprüft | Multi-Stat-Zweitfilter; Nav3 Scroll-/Highlight-Feinschliff ingame; leere Raids inhaltlich |

### Kurze Ingame-Prüfanleitung (für Ulli)

1. `/reload` nach Install-Sync.  
2. Berufe → Kochkunst aufklappen → „Stärke“ / „Beweglichkeit“ wählen → Rezepte rechts.  
3. Instanz → Boss in Mid wählen → Beute rechts; Dropchance bei Bossen **Unbekannt** (kein verified NPC).  
4. Ein Rezept mit Quelle öffnen → Vanilla-Hinweis wenn `isBorrowed`.  
5. Fenstergröße / Scroll Mid+Right prüfen.

---

## I. Gesamtbewertung

| Ziel | Urteil |
|---|---|
| Phase 1 Absicherung | **PASS** |
| AtlasLoot-Fachanalyse | **PASS** |
| Berufsstruktur veteranentauglich | **PASS** (Enchanting Effekt-Zweitachse **PARTIAL**) |
| Kochkunst nach Wirkung | **PASS** (Primärkategorie) |
| Navigation 3.0 | **PARTIAL** (implementiert, Ingame UNKNOWN) |
| Bossdaten-Sicherheit | **PASS** |
| Install synchronisiert | **PASS** (statisch) |
| Ingame-Abnahme | **UNKNOWN** |
| PvP/Fraktionen/Welt Feinschliff | **PARTIAL** / offen |
| Multi-Stat-Filter aus Roh-SpellEffect | **BLOCKED**/offen (nur Primärkategorie verfügbar) |

---

## Fortsetzung

Nächste sinnvolle Schritte: Ingame-Abnahme Nav3 + Kochkunst; SpellEffect-Rohdaten für echte Mehrfach-Stat-Tags; Enchanting Effekt-Index; leere Raid-Module dokumentieren ohne erfundene Beute.

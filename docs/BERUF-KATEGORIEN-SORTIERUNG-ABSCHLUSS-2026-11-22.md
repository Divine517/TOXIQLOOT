# TOXIQLOOT – Abschlussbericht: Berufskategorien, DE-Namen, Fertigkeitssortierung

Datum: 2026-11-22  
Client: **1.60.1.71037**  
**HARD STOP**

---

## 1. Ursache falsche Waffen-/2H-Zuordnung

**Nachgewiesen:** In `classify_enchant` griff die Regel `weapon` / `enchant weapon` **vor** der 2H-Erkennung.  
Namen wie `Enchant 2H Weapon - …` enthalten „weapon“ und landeten in der allgemeinen Waffengruppe.

**Fix:** Neue Klassifikation in `tools/rebuild_enchanting_categories_de.py`:
1. explizit **2H / Zweihand** zuerst (`\b2h\b`, zweihand, two-handed)
2. dann explizit **1H / Einhand** (nur wenn klar)
3. dann allgemeine **Waffenverzauberungen** (nicht pauschal Einhand)
4. übrige Slots (Umhang, Brust, …)

---

## 2. Kategorien (Verzauberkunst)

| Gruppe | Inhalt (Counts) |
|---|---:|
| Öle | 8 |
| Zauberstäbe | 11 |
| Waffenverzauberungen | 27 |
| Zweihandwaffenverzauberungen | 18 |
| Einhandwaffenverzauberungen | 0 (Gruppe weggelassen) |
| Umhang / Brust / Stiefel / Handschuhe / Schild / Armschienen | … |
| Sonstiges | Rest |

Datei: `Data/Crafting/Enchanting_complete.lua`

---

## 3. Deutsche Bezeichnungen

| Quelle | Verwendung |
|---|---|
| Wago `SpellName` **deDE** Build 1.60.1.71037 | `Data/SpellNames_deDE.lua` (~2123 Crafting-Zauber) |
| `Services/ProfessionNames_deDE.lua` | bevorzugt DE vor Client/EN |
| `Data/CraftingGroupLabels_deDE.lua` + UI | deutsche Gruppennamen (Anzeige) |

Keine erfundenen Übersetzungen: fehlt deDE, bleibt Originalname.

---

## 4. Mindestfertigkeit / Sortierung

- `Services/ProfessionSort.lua` wrappt `CollectEntryItems`
- Sort: `minSkill` aufsteigend (ProfessionDB ∪ Forever)
- Unbekannt **ans Ende** (nicht als 0)
- Gleichstand: Anzeigename, dann spellId
- Gilt für alle Rezeptlisten mit `spellId` (alle Berufe mit Rezeptzeilen)
- Item-only-Listen (z. B. Angeln-Gegenstände) werden nicht fälschlich nach Skill sortiert, wenn keine Spells da sind

---

## 5. Tests

| Prüfung | Status |
|---|---|
| `smoke_enchant_categories_sort.py` | **PASS** (27 Waffen / 18 Zweihand, 0 Kontamination) |
| deDE-Beispiel `7745` | EN `Enchant 2H…` → DE `Zweihandwaffe - Schwacher Einschlag` |
| TOC Services/Data geladen | **PASS** |
| Ingame Anzeige DE + Sort | **UNKNOWN** |

---

## 6. Offen

- „Sonstiges“ enthält ggf. noch schlecht benannte Forever-Rezepte (Namen ohne Slot-Stichwort) → manuell nachziehen bei Bedarf
- Andere Berufs-Gruppennamen: Mapping-Tabelle, nicht jedes Modul neu geschrieben
- Ingame-Bestätigung ausstehend

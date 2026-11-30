# TOXIQLOOT – Gesamtanalyse & Datenbank-Abgleich

**Datum:** 2026-11-22  
**Client/Build:** Forever **1.60.1.71037** (Wago DB2 + lokale Module)  
**Anlass:** Screenshot Lederverarbeitung › Armschienen + Nachfrage nach vollständigem Abgleich  
**Install:** gespiegelt unter `_forever_\Interface\AddOns\TOXIQLOOT\`

---

## Kurzfazit

| Schicht | Status |
|---|---|
| TOC lädt Absicherungen (Icons, ClientSafe, RecipeSource, Sort) | **PASS** |
| Berufsrezepte vs Wago recipe-like | **PASS** (0 fehlend bei ALC/LW/ENC u. a.) |
| Produkt-Item für Icons (created item) | **PASS** ~98 % · Rest Spell-Icon/W |
| Muster-Fundort (Ort/Fraktion/Boss) | **PARTIAL** · ~288/2520 Spells auflösbar |
| Muster-Dropchance % | **PARTIAL/FAIL** · klassische DropRates treffen Forever-Muster kaum |
| Instanz-/Raid-Loot-Daten | **PASS** / Forever-Raids **FAIL** (0 Items) |
| Ingame (Icons/Fundort sichtbar) | **UNKNOWN** (nach `/reload` prüfen) |

Keine 100 %-Behauptung. AtlasLoot ≠ alleinige Wahrheit; Abgleich mit Wago + TOXIQLOOT-Lootmodulen.

---

## 1. Was der aktuelle Screenshot zeigt

Pfad: **Berufe › Lederverarbeitung › Rüstung – Armschienen** (45 Gegenstände).

| Beobachtung | Erklärung laut Abgleich |
|---|---|
| Oben korrekte Itemicons | `Profession_IconPreferItem` → created `itemId` aus ProfessionDB |
| Unten wieder **W-Icons** | Spell **ohne** ProfessionDB-Zeile / ohne Create-Item → Spell-Texture (W) |
| Keine gelbe Fundort-Zeile bei vielen Zeilen | Trainer-Rezepte oder Muster-Item **nicht** in Loot-/DropRates-Daten |
| Beispiel `#22923` Armschienen der schnellen Flucht | created **18508**, Muster **18516** → Fundort *sollte*: `Düsterbruch (Nord) › Knot Thimblejack's Cache` |
| Beispiel `#24846` Feuerspuckerarmschienen | Muster **20506** → `Zirkel des Cenarius › Freundlich` (Fraktion, kein Mob) |
| Beispiel `#24840` Sandpirscherarmschienen | **weder** Classic- noch Forever-ProfessionDB · Wago-EN-Name „Poison Cloud“ · **Datenlücke/ID-Konflikt** |
| Beispiel `#1306530` Gelassene Handgelenksschützer | Forever-PDB vorhanden, Muster **279305**, aber **kein** Eintrag in Lootmodulen/DropRates → Fundort leer |

**Wichtig:** Viele Endgame-Muster sind **Fraktions-/Händler-Quellen**, keine Mob-Drops. Dann ist `Fraktion › Rufstufe` der korrekte Fundort – nicht „Mob X · %“.

---

## 2. Abgleich Quellen

| Quelle | Rolle | Status |
|---|---|---|
| Wago SkillLineAbility / SpellReagents / SpellEffect 71037 | recipe-like Spells, Create-Item | **PASS** lokal gecacht |
| `ProfessionDB.lua` + `ProfessionDB_Forever.lua` | minSkill, mats, created itemId, recipeItem | **PASS** geladen |
| `SpellNames_deDE.lua` | Anzeigenamen | **PASS** (~2514) |
| `DropRates.lua` (AL droprate) | NPC + % je Item | **PARTIAL** · ~1696 Items, kaum Forever-Muster-IDs |
| Dungeon/Raid/Fraktion/PvP/Collections-Module | Muster als `itemId` in Boss-/Vendor-Gruppen | **PARTIAL** · Fundort-Text für ~225+ Muster-Items |
| AtlasLoot Runtime | bewusst **keine** Abhängigkeit | ok |

---

## 3. Bereichsübersicht (TOC-geladene Module)

| Bereich | Entries | Unique Items | Unique Spells | Leere Gruppen | Status |
|---|---:|---:|---:|---:|---|
| Instanzen | 34 | 1780 | 0 | 1 | **PASS** |
| Schlachtzüge | 10 | 981 | 0 | 22 | **PARTIAL** |
| Berufe | 13 | 67 | **2520** | 0 | **PASS** Module |
| Fraktionen | 9 | 156 | 0 | 0 | **PARTIAL** (kein PRICE) |
| PvP | 14 | 1153 | 0 | 0 | **PARTIAL** |
| Sammlungen | 27 | 1166 | 0 | 0 | **PASS** Dateien |
| Welt | 1 | 62 | 0 | 0 | **PARTIAL** (nur Weltbosse) |

### Schlachtzüge – leer

| Datei | Items | Status |
|---|---:|---|
| BarrowDeepsRaid.lua | 0 | **FAIL** Daten |
| MountHyjal.lua | 0 | **FAIL** Daten |
| OnyxiasLairNew.lua | 0 | **FAIL** Daten |

(AL-Platzhalter; keine erfundenen Bossdrops.)

### PvP

| Modul | Items | Status |
|---|---:|---|
| ForeverArmor_complete | 487 | **PASS** |
| ForeverWeapons_complete | 36 | **PASS** |
| Theramore/Darkspear_complete | 21 / 13 | **PARTIAL** vs Guide ~51 |
| ForeverMounts / Insignia | 0 / 0 | **FAIL** / incomplete |

---

## 4. Berufe – Wago vs TOXIQLOOT

Filter: SkillLineAbility ∩ (Reagenzien ∨ Create-Item ∨ bereits im Modul).

| Beruf | Wago recipe-like | Im Modul | Fehlend | Status |
|---|---:|---:|---:|---|
| Alchemie | 202 | 202 | **0** | **PASS** |
| Lederverarbeitung | 592 | 592 | **0** | **PASS** |
| Verzauberkunst | 262 | 262 | **0** | **PASS** |
| Schmiedekunst / Schneiderei / Ingenieur / … | (vollständig gemerged laut Rebuild) | | **0** typisch | **PASS** |

---

## 5. Icons (Produkt vs Spell)

| Kennzahl | Wert |
|---|---:|
| Craft-Spells gesamt | 2520 |
| Mit created Item (Classic∪Forever∪Wago) | **2468** (~98 %) |
| Ohne Create-Item (v. a. reine Enchants) | 52 |

**Logik:** `Profession_IconPreferItem.lua` – zuerst Itemicon des Produkts, sonst Spell-Texture.  
**W im Screenshot:** Spells ohne PDB-Produkt (z. B. `#24840`) oder Client liefert W als Spell-Icon.

---

## 6. Fundort (Muster-Drop) – Abgleich

Ziel (Freigabe): **wo / welcher Mob oder Quelle / höchste Dropchance** – nur Rezepte.

| Kennzahl | Wert | Bemerkung |
|---|---:|---|
| Spells mit `recipeItemForSpell` (Forever-Map) | **1673** | Classic-Map allein 783 |
| Davon Fundort über Lootmodul und/oder DropRates | **~288** | Rest Trainer/unbekannt/nicht verknüpft |
| Lederverarbeitung Fundort möglich | **69 / 593** | |
| Fundort **mit %** aus DropRates | praktisch **0** bei Forever-Muster-IDs | DropRates = klassische NPC-Tabelle |

### Auflösungspipeline (ist)

```
spellId → recipeItemId (ProfessionDB)
       → GetItemSources(recipeItem)  → „Instanz › Boss“ / „Fraktion › Ruf“
       → DropRates.byItem            → max % (wenn vorhanden)
```

### Pro Beruf (Fundort „any“)

| Beruf | Spells | Mit Muster-Item | Fundort auflösbar |
|---|---:|---:|---:|
| Alchemy | 202 | 76 | 16 |
| Blacksmithing | 512 | 353 | 72 |
| Leatherworking | 593 | 434 | 69 |
| Tailoring | (siehe JSON) | | |
| Engineering | 275 | 172 | 37 |
| Enchanting | 262 | 195 | 35 |
| Cooking | 133 | 113 | 5 |

**Lücken:** Trainer-Rezepte (kein Muster-Item), Forever-Muster ohne Eintrag in Lootmodulen, Drop% nur für klassische Pattern-IDs in `DropRates.lua`.

---

## 7. Screenshot-Stichproben (Abgleich)

| spellId | Anzeige (Screenshot) | createdItem | recipeItem | Erwarteter Fundort-Text | Icon |
|---|---|---:|---:|---|---|
| 22923 | Armschienen der schnellen Flucht | 18508 | 18516 | Düsterbruch (Nord) › Knot Thimblejack's Cache | Item |
| 28224 | Eisschuppenarmschienen | 22665 | 22698 | Hydraxianer › Respektvoll | Item |
| 24846 | Feuerspuckerarmschienen | 20481 | 20506 | Zirkel des Cenarius › Freundlich | Item |
| 28221 | Polararmschienen | 22663 | 22695 | Hydraxianer › Respektvoll | Item |
| 24123 | Urzeitliche Fledermaushautarmschienen | 19687 | 19771 | Stamm der Zandalari › Freundlich | Item |
| 1306530 | Gelassene Handgelenksschützer | 279256 | 279305 | *(keine Quelle in DB)* | Item |
| 24840 | Sandpirscherarmschienen | — | — | *(nicht in ProfessionDB)* | **W** |

Wenn nach `/reload` bei 22923/24846 **keine** gelbe Zeile erscheint → UI/Reload-Problem melden (Code+TOC sind vorhanden).

---

## 8. Technische Absicherungen (geladen?)

| Datei | TOC Projekt | TOC Install | Zweck |
|---|---|---|---|
| Items_ClientSafe.lua | ja | ja | GetItemInfo nil → kein Paint-Crash |
| Profession_IconPreferItem.lua | ja | ja | Produkt-Icon vor Spell-W |
| RecipeSource.lua | ja | ja | Fundort Muster |
| ProfessionSort.lua | ja | ja | minSkill-Sortierung |

---

## 9. Offene Datenprobleme (priorisiert)

1. **Drop% für Forever-Muster** – `DropRates.lua` deckt klassische Pattern; Forever-IDs fehlen → Fundort oft ohne %.  
2. **NPC-Namen zu DropRates-NPC-IDs** – Tabelle hat IDs, keine Namens-DB verdrahtet.  
3. **Orphans wie `#24840`** – in Modul, nicht in ProfessionDB → Icon/Fundort/Mats unzuverlässig.  
4. **Forever-Raids** Hyjal/Barrow/OnyxiaNeu – 0 Loot.  
5. **PvP Mounts/Insignia** – 0.  
6. **PRICE/FactionID** – Schema fehlt.  
7. **Weltbeute** – nur Weltbosse.

---

## 10. Empfohlene nächste Schritte (keine Umsetzung hier)

1. Ingame `/reload` → Armschienen: Fundort bei 22923/Zandalari/Cenarius prüfen.  
2. ProfessionDB-Lücken für sichtbare Spells ohne PDB-Zeile (24840) aus Wago Create-Item nachziehen.  
3. DropRates um Forever-Pattern erweitern **nur** mit verifizierten Quellen.  
4. Optional: NPC-ID→Name-Map für Zeilen mit % ohne Bossnamen.

---

## 11. Rohdaten

Maschineller Dump: `docs/_analysis_dump_2026_11_22.json`

**Gesamtstatus Datenqualität:** **PARTIAL**  
**Gesamtstatus Technik (Code vorhanden):** **PASS**  
**Ingame-Bestätigung:** **UNKNOWN**

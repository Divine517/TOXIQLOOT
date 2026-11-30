# TOXIQLOOT – Analyse: Fensterhöhe / Resize / Forever-Verzauberkunst

Datum: 2026-11-22
Quellen: 3 Ingame-Screenshots + Code (`UI/Main-nav2.lua`) + `Data/Crafting/Enchanting.lua` + Wago DB2 build `1.60.1.71037`
**Nur Analyse – keine Umsetzung in diesem Schritt**

---

## Kurzfazit

| # | Feedback | Bewertung | Gewollt? |
|---|---|---|---|
| 1 | Ganze Fensterhöhe nutzen | **berechtigt / FAIL** | Nein – feste Zeilenanzahl |
| 2 | Automatisch bei Resize anpassen | **berechtigt / FAIL** | Nein – kein Relayout |
| 3 | Forever-Rezepte fehlen in Verzauberkunst | **teilweise berechtigt** | Daten nur in Extra-Gruppen; Wago hat deutlich mehr |

---

## 1–2. Fensterhöhe und Resize

### Beobachtung (Screenshots)
- Nach Vergrößern: großer **Leerraum** unter Mid-/Content-Listen.
- Nach Verkleinern/Vergrößern: Itemzeilen **laufen unten aus dem Frame** (über Unitframes), obwohl Scrollbar sichtbar ist.
- Panes (Left/Mid/Content) scheinen mit dem Outer-Frame mitzuwachsen; die **Listen selbst nicht**.

### Technische Ursache (bestätigt im Code)

| Konstante / Mechanik | Ist-Zustand |
|---|---|
| `local ROWS = 11` | **fest** – immer 11 Itemzeilen à 42px ab Y=-78 |
| `local GROUPS = 12` | **fest** – Gruppenliste |
| Mid-Buttons | **fest 16** Stück |
| `OnSizeChanged` | **fehlt** (`nicht vorhanden`)
| Resize-Ende | speichert nur `width`/`height` in SavedVariables – **kein Relayout** |
| `ApplyLayout` | setzt Position/Größe/Scale – **keine Zeilen-Neuberechnung** |
| Clipping | Item-Buttons ohne `SetClipsChildren` am Content → Overflow sichtbar |

**Fazit Layout:** Die rechte Liste füllt die Höhe nicht, weil die sichtbare Zeilenzahl nicht aus `content:GetHeight()` berechnet wird. Resize aktualisiert die Outer-Größe, aber nicht ROWS/Positionen/Scrollbar-Viewport.

### Erwartetes Verhalten
1. Bei jeder Größenänderung: verfügbare Höhe → `visibleRows = floor((h - header - filter - padding) / rowH)`.
2. Item-/Gruppen-/Mid-Widgets dynamisch erzeugen oder ein-/ausblenden.
3. Content clippt Kinder; Scrollbar bleibt im Pane.
4. Gleiches für Mid- und Gruppenliste.

---

## 3. Forever-Rezepte Verzauberkunst

### Was der Screenshot zeigt
Gruppe **„Waffe – Verbesserungen“** mit **21** Classic-Zauberzeilen (z. B. #20029 Eisiger Hauch). Das ist die **klassische** Waffen-Gruppe – **keine** Forever-Gruppe.

### Was in TOXIQLOOT Enchanting.lua liegt

| Gruppe | Forever? | Spell-Anzahl |
|---|---|---|
| Oil | nein | 7 |
| Zauberstäbe | nein | 4 |
| Sonstiges | nein | 8 |
| Waffe – Verbesserungen | nein | 21 |
| 2H Weapon – Verbesserungen | nein | 10 |
| Umhang – Verbesserungen | nein | 18 |
| Brust – Verbesserungen | nein | 18 |
| Füße – Verbesserungen | nein | 11 |
| Hände – Verbesserungen | nein | 18 |
| Schild – Verbesserungen | nein | 11 |
| Handgelenke – Verbesserungen | nein | 25 |
| Forever Enchanting 1-75 | ja | 1 |
| Forever Enchanting 76-150 | ja | 13 |
| Forever Enchanting 151-225 | ja | 19 |
| Forever Enchanting 226-300 | ja | 28 |

- **Gesamt Unique Spells in Modul:** 212
- **Davon Forever-Gruppen:** 61 Spells (1+13+19+28 in vier Gruppen)
- ProfessionDB-Auflösung Forever-Gruppen: classic=33 overlay=61 fehlend=0

Die Forever-Rezepte sind also **nicht „gar nicht importiert“**, sondern in eigenen Gruppen:
`Forever Enchanting 1-75` … `226-300` – erreichbar über Gruppenliste (scrollen), nicht unter „Waffe – Verbesserungen“.

### Abgleich Wago Forever Client (SkillLine 333 = Enchanting)

| Metrik | Wert |
|---|---|
| Spells in Wago SkillLine 333 | 273 |
| Davon in Enchanting.lua | 212 |
| **Fehlend im Modul** | **61** |
| … davon Forever-Range (≥1e6) | **44** |
| … davon Classic-Range | 17 |

### Sample fehlende Forever-Enchant-Spells (nicht in Enchanting.lua)

- `1213593` – Speedstone
- `1213595` – Tear of the Dreamer
- `1213598` – Lodestone of Retaliation
- `1213600` – Enchanted Stopwatch
- `1213603` – Ruby-Encrusted Broach
- `1213607` – Scroll: Wrath of the Swarm
- `1213610` – Enchanted Repellent
- `1213616` – Enchant Chest - Living Stats
- `1213622` – Enchant Gloves - Holy Power
- `1213626` – Enchant Gloves - Arcane Power
- `1213628` – Enchanted Prayer Tome
- `1213633` – Enchanted Totem
- `1213635` – Enchanted Mushroom
- `1216005` – Libram of Righteousness
- `1216007` – Libram of the Exorcist
- `1216010` – Libram of Sanctity
- `1216014` – Totem of Pyroclastic Thunder
- `1216016` – Totem of Thunderous Strikes
- `1216018` – Totem of Flowing Magma
- `1216020` – Idol of Sidereal Wrath
- `1216022` – Idol of Feline Ferocity
- `1216024` – Idol of Ursin Power
- `1217189` – Enchant Bracer - Spell Power
- `1217203` – Enchant Bracer - Agility
- `1219577` – Enchant Off-Hand - Superior Intellect
- `1219578` – Enchant Off-Hand - Excellent Spirit
- `1219579` – Enchant Off-Hand - Wisdom
- `1219580` – Enchant 2H Weapon - Spellblasting
- `1219581` – Enchant Shield - Excellent Stamina
- `1219587` – Enchant Cloak - Agility
- … +14 weitere

**Hinweis:** Nicht jeder SkillLineAbility-Eintrag ist ein Spieler-Rezept (manche Class/Passiv/Intern). Vor Integration filtern (TradeSkillCategory, AcquireMethod, Reagenzien). Trotzdem: die Lücke Forever-Range **101** vs. Modul **~61** ist real.

### UX-Wahrnehmung „fehlen“
1. User öffnet klassische Gruppe „Waffe – Verbesserungen“ → sieht nur Classic → urteilt „Forever fehlt“.
2. Forever-Gruppen existieren separat, DE-Namen noch englisch („Forever Enchanting …“).
3. Zusätzlich fehlen **viele** Wago-Forever-Spells komplett in der Modul-DB.

---

## Empfohlene Fix-Reihenfolge (falls Freigabe)

1. **P0 Layout:** `OnSizeChanged` → dynamische `ROWS`/`GROUPS`/Mid-Count aus Pane-Höhe; Clip am Content; nach Resize sofort `Paint*`.
2. **P1 Enchant-Daten:** Wago SkillLine 333 Forever-Spells gegen Enchanting.lua diffen; fehlende verifizierte Rezepte in Forever-Gruppen (oder nach Slot) ergänzen; DE-Gruppennamen.
3. **P2 UX:** Forever-Rezepte ggf. zusätzlich in Slot-Gruppen spiegeln *oder* Forever-Tab/Badge in der Gruppenliste, damit sie nicht „versteckt“ wirken.

---

## Ingame vs. statisch

| Aussage | Art |
|---|---|
| Leerraum / Overflow nach Resize | Ingame bestätigt (Screenshots) |
| Feste ROWS=11 / kein OnSizeChanged | Code bestätigt |
| Screenshot = Classic Waffen-Gruppe 21 Items | Ingame + Daten bestätigt |
| Forever-Gruppen existieren in Enchanting.lua | statisch bestätigt |
| ~101 Forever-Range Spells fehlen im Modul vs Wago | statisch bestätigt |

**Kein PASS für Layout-Resize. Forever-Enchant: PARTIAL (Gruppen da, Abdeckung unvollständig).**


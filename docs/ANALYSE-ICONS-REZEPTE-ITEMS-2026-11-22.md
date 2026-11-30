# Analyse: Icons für Rezepte und Gegenstände

**Datum:** 2026-11-22  
**Anlass:** Screenshot Ingenieurskunst › Schusswaffen – Haupticons = gelbes **W**, Materialicons korrekt  
**Beispielzeile:** `Raues Schießeisen` · spellId **#3925** · Skill 50–110

---

## Kurzfazit

| Beobachtung | Bewertung |
|---|---|
| Materialicons rechts | **PASS** – `ItemIcon(matItemId)` über `C_Item` |
| Rezept-Haupticon links | **FAIL** – Zaubertextur (W-Logo) statt Itemicon der hergestellten Waffe |
| Namens-/Skillanzeige | **PASS** (Client/`SpellNames_deDE` + ProfessionDB) |
| Datenlage spell→item | **PASS** für ~98 % der Craft-Spells (z. B. 3925 → itemId **4362**) |
| Ursache | Priorität in `ProfessionSpellIcon`: Spell-Texture **vor** created `itemId` |
| Absicherung | `Services/Profession_IconPreferItem.lua` (Item zuerst) · Ingame **UNKNOWN** |

---

## 1. Was der Screenshot zeigt

Pfad: Berufe → Ingenieurskunst → Schusswaffen (23 Gegenstände).

Jede Zeile:

| Slot | Inhalt | Status auf Screenshot |
|---|---|---|
| Links groß | Rezept-/Produkt-Icon | einheitlich **W** |
| Text | deutscher Name + `Ingenieurskunst min–green #spellId` | ok |
| Rechts klein | Reagenzien mit Stückzahl | **korrekte Itemicons** |

Die `#`-Nummern sind **Zauber-IDs** (Craft-Spells), keine Item-IDs.  
Beispiel: `#3925` ist der Spell „Raues Schießeisen“, Produkt laut ProfessionDB/`SpellEffect` = Item **4362**.

---

## 2. Technische Icon-Pfade

### Berufszeile (`spellId`) – bisher

```text
PaintItems
  → ProfessionSpellIcon(spellId)
       1. C_Spell.GetSpellTexture / GetSpellTexture   ← liefert oft W
       2. nur falls leer: ItemIcon(ProfessionDB.itemId)
  → PaintRowMats → ItemIcon(matId)                    ← funktioniert
```

Solange Schritt 1 eine „gültige“ Textur (W) liefert, wird das **hergestellte Item nie** als Icon genutzt.

### Itemzeile (Instanzen/PvP/…)

```text
PaintItems → ItemIcon(itemId) → C_Item.GetItemIconByID / GetItemInfo
```

Unabhängig vom Rezept-Bug; zuvor zusätzlich Crash-Risiko bei `GetItemInfo == nil` (siehe `Items_ClientSafe.lua`).

### Materialien

```text
ProfessionMats(spellId).mats[].itemId → ItemIcon
```

Deshalb wirken die rechten Icons „richtig“, während links das Spell-Icon greift.

---

## 3. Verifikation Beispiel #3925

| Quelle | Wert |
|---|---|
| `ProfessionDB.lua` | `[3925] = { itemId = 4362, prof = 9, minSkill = 50, … mats = {4361, 4359, 4399} }` |
| Wago `SpellEffect` 1.60.1.71037 | Effect 24 (create item), `EffectItemType = 4362` |
| Erwartetes Icon | Item **4362** (Schießeisen), nicht Spell-Default |

---

## 4. Abdeckung: created Item für Craft-Spells

Alle `spellId` in `Data/Crafting/*_complete.lua` (n = **2520**), Auflösung Classic PDB → Forever PDB → Wago Effect 24:

| Kategorie | Anzahl | Anteil |
|---|---:|---:|
| Mit bekanntem hergestelltem Item | **2468** | **98 %** |
| Ohne Create-Item (v. a. Verzauberungen) | **52** | 2 % |
| davon Classic-PDB | 2050 | |
| Forever-Overlay | 31 | |
| nur Wago-Create | 387 | |

| Beruf (Stichprobe) | Spells | mit Item | ohne |
|---|---:|---:|---:|
| Ingenieurskunst | 275 | **272** | 3 |
| Verzauberkunst | 262 | 214 | **48** (reine Enchants) |

**Folge:** Für Ingenieur/Schmied/Alchemie/… reicht „Icon = created item“.  
Für viele **Verzauberungen** bleibt Spell-Texture nötig (kein Item).

---

## 5. Alle Item-/Rezept-Klassen (Icon-Strategie)

| Listenart | ID-Typ | Richtiges Icon | Aktuell | Ziel |
|---|---|---|---|---|
| Berufsrezepte mit Produkt | spellId + DB.itemId | **Itemicon des Produkts** | Spell/W | Item zuerst |
| Reine Enchants / Off-Hand-Enchants | spellId, kein itemId | Spell-Texture / Trade-Icon | Spell | Spell belassen |
| Instanz-/Raid-/PvP-Loot | itemId | Itemicon | Itemicon (+ ClientSafe) | unverändert |
| Fraktionen / Sammlungen / Welt | itemId | Itemicon | Itemicon | unverändert |
| Angeln/Kräuter (item-Gruppen) | itemId | Itemicon | Itemicon | unverändert |
| Materialchips in Rezeptzeile | mat itemId | Itemicon | **PASS** | unverändert |

---

## 6. Empfohlene Priorität (umgesetzt)

Neue Datei `Services/Profession_IconPreferItem.lua` (nach `Profession.lua` im TOC):

1. Wenn `ProfessionDB`/`Forever` ein `itemId` hat → `ItemIcon(itemId)` (nach Request)  
2. Sonst Spell-Texture (`C_Spell` / `GetSpellTexture`)  
3. Sonst Trade-Fallback  

Dadurch: Schusswaffen, Tränke, Rüstungsteile zeigen das **Produkt**; Enchants ohne Create-Item behalten Spell-Icons.

---

## 7. Abgrenzung zu anderen Problemen

| Thema | Beziehung zu W-Icons |
|---|---|
| Instanz-Loot leer (`GetItemInfo` nil) | anderes Problem (`Items_ClientSafe`) |
| Berufs-Kategorien / Sonstiges | kein Icon-Bug |
| deDE-Namen | unabhängig (Namen waren schon ok) |

---

## 8. Prüfplan Ingame

1. `/reload`  
2. Berufe → Ingenieurskunst → Schusswaffen: Haupticons = Waffen/Geräte, nicht W  
3. Materialien rechts weiterhin korrekt  
4. Verzauberkunst → Waffenverzauberungen: Spell-Icons ok (kein Create-Item)  
5. Instanzen → Bossloot: Itemicons nach ClientSafe  

| Prüfpunkt | Auto | Ingame |
|---|---|---|
| 3925 → item 4362 in PDB | **PASS** | — |
| 2468/2520 Spells mit Create-Item | **PASS** | — |
| Priorität Item vor Spell im Code | **PASS** (Datei + TOC) | — |
| Icons sichtbar ohne W | — | **UNKNOWN** |

---

## 9. Geänderte Dateien

- `Services/Profession_IconPreferItem.lua` (neu)  
- `tools/build_toc.py` / `TOXIQLOOT.toc`  
- dieser Bericht  

**HARD STOP Analyse+Absicherung.** Nach `/reload` Screenshot-Vergleich empfohlen.

# Phase 2 – AtlasLoot als fachliche Vorlage für TOXIQLOOT (WoW Forever)

**Datum:** 2026-11-22  
**Primärquelle:** `C:\Users\Divin\WoW Addon\_research\AtlasLoot-Otari\` (TOC: TurtleWOW / Otari 4.2.1)  
**Sekundärquellen (nur Kataloghinweis):** `AtlasLootClassic-Holiest`, `AtlasLootClassic-Hoizame` unter `_research\` – Modul-TOCs vorhanden; **keine** Detailauswertung der Crafting-Lua in diesem Dokument  
**TOXIQLOOT-Abgleich:** `Services\Nav.lua`, `UI\Main-nav2*.lua`, `Data\Crafting\*_complete_v3.lua`  
**Regel:** Nur belegte Aussagen. Unsicher = **UNKNOWN**. Keine Addon-Codeänderungen.

---

## 1. Hauptkategorien AtlasLoot (Otari) – was in den Lua-Modulen wirklich existiert

### 1.1 Top-Level `MAINMENU` (`Database\Menus.lua`)

Belegt in `AtlasLoot_Data.MENUS.MAINMENU`:

| Slot | Menu-ID | Locale-Label |
|------|---------|--------------|
| 1 | `DUNGEONSMENU1` | Dungeons & Raids |
| 3 | `WORLDBOSSMENU` | World Bosses |
| 5 | `PVPMENU` | PvP Rewards |
| 7 | `SETMENU` | Sets |
| 9 | `REPMENU` | Factions |
| 11 | `WORLDEVENTMENU` | World Events |
| 13 | `CRAFTINGMENU` | Crafting |
| 15 | `RARESPAWNSMENU1` | Rare Spawns |

**Nicht** als eigene Top-Level-Einträge belegt: getrennte „Instances“ vs. „Raids“, „World“ (außer World Bosses / World Events / Rare Spawns), „Collections“ als Label. Sets decken Pets/Mounts/World Epics/Tabards ab (`SETMENU`).

### 1.2 Datenmodule (TOC + Dateien)

Otari lädt u. a. (`AtlasLoot.toc`):

- `Database\Instances.lua` – Instanz-/Raid-Loottabellen  
- `Database\WorldBosses.lua`  
- `Database\PvP.lua`  
- `Database\Sets.lua`  
- `Database\Factions.lua`  
- `Database\WorldEvents.lua`  
- `Database\Crafting.lua`  
- `Database\Menus.lua`, `TableRegister.lua`, `ButtonRegistry.lua`, …

### 1.3 Dungeons & Raids (kombiniert)

- `DUNGEONSMENU1` / `DUNGEONSMENU2`: Level-Prefix `[min-max]` (weiß) für Dungeons; Raids in `DUNGEONSMENU2` mit `RED.."[RAID]|r"`.  
- Einstieg springt oft **direkt zum ersten Boss** der Instanz (z. B. `RFCTaragaman`, `ZGJeklik`), nicht zu einer leeren Instanz-Übersicht.  
- `AtlasLoot_TableNames` annotiert Tabellen mit Level-/`[RAID]`- und Zonentext (`TableRegister.lua`).

### 1.4 Weitere Hauptzweige (kurz)

| Zweig | Struktur (belegt) |
|-------|-------------------|
| World Bosses | Einzelne Boss-Tabellen (Azuregos, Dragons of Nightmare, Kazzak, …) |
| PvP | BG-Rep-Menüs (WSG/AB/AV/Blood Ring) + Accessories / Armor Sets / Weapons / Mounts |
| Sets | PRE60, ZG/AQ20/AQ40, Kara, TMH, T0–T3, Legendaries, Rare Pets/Mounts, World Epics, Tabards |
| Factions | Reputation-Vendors inkl. Alliance/Horde-Färbung |
| World Events | Jahreszeiten + Abyssal, Elemental Invasion, Gurubashi, Scourge, Fishing Extravaganza |
| Rare Spawns | Mehrseitige NPC-Listen mit Level + Zone |
| Crafting | siehe Abschnitt 2 |

### 1.5 TOXIQLOOT-Gegenüberstellung (Top-Nav)

`Services\Nav.lua` → `CATEGORY_ORDER`:

`dungeons`, `raids`, `crafting`, `factions`, `pvp`, `collections`, `world`, `favourites`, `search`

| AtlasLoot Otari | TOXIQLOOT | Bemerkung |
|-----------------|-----------|-----------|
| Dungeons & Raids (1 Menü) | `dungeons` + `raids` getrennt | TOXIQLOOT klarer für Forever-Raider |
| World Bosses / Events / Rares | teils `world` / UNKNOWN-Mapping | Exacte Zuordnung Rare Spawns → TOXIQLOOT: **UNKNOWN** ohne Daten-Scan |
| Sets (+ Pets/Mounts/…) | `collections` | Label anders, Idee verwandt |
| Crafting | `crafting` („Berufe“) | deckungsgleich als Kategorie |
| WishList / Bookmarks / Search | `favourites` / `search` | funktional verwandt (`Core\WishList.lua`, `Search.lua`) |

---

## 2. Berufsgliederung AtlasLoot (`Database\Crafting.lua` + `CRAFTINGMENU`)

### 2.1 Crafting-Hauptmenü

`CRAFTINGMENU` Einträge (belegt):

| Ziel | Label |
|------|-------|
| `ALCHEMYMENU` | Alchemy |
| `ENCHANTINGMENU` | Enchanting |
| `ENGINEERINGMENU` | Engineering |
| `LEATHERWORKINGMENU` | Leatherworking |
| `SMITHINGMENU` | Blacksmithing |
| `TAILORINGMENU` | Tailoring |
| `JEWELCRAFTMENU` | Jewelcrafting |
| `Herbalism1` | Herbalism (direkt Tabelle) |
| `Mining1` | Mining (direkt) |
| `CookingApprentice1` | Cooking (**kein** Submenü – Direktstart Skill-Seite) |
| `FirstAid1` | First Aid |
| `SurvivalApprentice1` | Survival |
| `Gardening1` | Gardening |
| `Poisons1` | Poisons |
| `CRAFTSET` | Crafted Sets |
| `CraftedWeapons1` | Crafted Epic Weapons |

**Nicht** als Crafting-Menüeintrag belegt: Skinning, Fishing (Fishing nur als World-Event „Stranglethorn Fishing Extravaganza“).  
TOXIQLOOT hat zusätzlich `Skinning`, `Fishing` (`Data\Crafting\*_complete_v3.lua`).

### 2.2 Duales Prinzip: Skill-Rang + Fach-/Slot-Gruppen

Viele Produktionsberufe haben **zwei** parallele Navigationsachsen im Submenü:

1. **Skill-Rang:** Apprentice → Journeyman → Expert → Artisan (`*Apprentice1`, `*Journeyman1`, …; Mehrseiten `*2`, `*3`, … in `Crafting.lua`)  
2. **Fachliche / Slot- / Spezialisierungs-Gruppen**

#### Alchemy (`ALCHEMYMENU`)

| Gruppen-ID | Bedeutung |
|------------|-----------|
| `AlchemyApprentice1` … `AlchemyArtisan1` (+ Artisan2/3 in Daten) | Skill-Rang |
| `AlchemyFlasks1` | Flasks |
| `AlchemyProtectionPots1` | Protection Potions |
| `AlchemyHealingAndMana1` | Health and Mana Potions |
| `AlchemyTransmutes1` | Transmutes |
| `AlchemyDefensive1` | Defensive Potions |
| `AlchemyOffensive1` (+ Offensive2) | Offensive Potions |
| `AlchemyMisc1` | Miscellaneous |

→ **Einziges Berufsmuster mit klarer Buff-/Rollen-Taxonomie** (nicht nur Slot/Skill).

#### Enchanting (`ENCHANTINGMENU`)

| Gruppen-ID | Bedeutung |
|------------|-----------|
| `EnchantingApprentice1` … `EnchantingArtisan1` (+ Journeyman2, Expert2, Artisan2/3) | Skill-Rang |
| `EnchantingCloak1` | Cloak |
| `EnchantingChest1` | Chest |
| `EnchantingBracer1` | Bracers |
| `EnchantingGlove1` | Gloves |
| `EnchantingBoots1` | Boots |
| `Enchanting2HWeapon1` | 2H Weapon |
| `EnchantingWeapon1` | Weapon |
| `EnchantingShield1` | Shield |
| `EnchantingMisc1` | Misc |

Slot-Tabellen listen Enchant-Namen mit Effekt im String (z. B. `Enchant Cloak - Lesser Agility`) – **kein** separates Effekt-Menü.

#### Blacksmithing (`SMITHINGMENU`)

Skill-Rang + Slots: Helm/Shoulders/Chest/Bracers/Gloves/Belt/Pants/Boots/Buckles + Waffen Axes/Swords/Maces/Fist/Daggers + Misc + Specs `Armorsmith1`, `Weaponsmith1`, `Axesmith1`, `Hammersmith1`, `Swordsmith1`.

#### Leatherworking

Skill-Rang + Slots (inkl. Cloak/Bags/Misc) + Specs `Dragonscale1`, `Elemental1`, `Tribal1`.

#### Tailoring

Skill-Rang + Slots (inkl. Shirt/Bags/Misc). **Keine** Spec-Einträge im Menü belegt.

#### Engineering

Skill-Rang + `Equipment` / `Trinkets` / `Explosives` / `Weapons` / `Parts` / `Misc` + `Gnomish1` / `Goblin1`.

#### Jewelcrafting

Skill-Rang + Gemstones/Rings/Amulets/Head/Bracers/Off Hand/Staff/Trinkets/Misc + Gemology/Goldsmithing.

#### Cooking

Nur Datengruppen: `CookingApprentice1`, `CookingJourneyman1`, `CookingExpert1`, `CookingArtisan1`.  
**Keine** Buff-/Stat-/Typ-Gruppen in Menü oder Tabellen-IDs belegt.

#### First Aid / Gathering / Sonstige

| ID | Anmerkung |
|----|-----------|
| `FirstAid1` | Eine Tabelle; interne Header `#sk1#`/`#sk2#` … (Skill-Abschnitte) |
| `Mining1`, `Smelting1` | Mining-Menü startet `Mining1`; Smelting existiert in Daten |
| `Herbalism1`, `Herbalism2` | Herbalism |
| `SurvivalApprentice1` … `SurvivalArtisan1` | Survival (Otari/Turtle) |
| `Gardening1` | Gardening |
| `Poisons1` | Poisons |

### 2.3 TOXIQLOOT Crafting Ist-Stand (`*_complete_v3.lua`) – Gruppen-IDs

| Beruf | Gruppen (id / name) |
|-------|---------------------|
| Alchemy | `flaeschchen`, `transmutationen`, `heil_und_manatraenke`, `schutztraenke`, `attributelixiere`, `elixiere`, `nutztraenke`, `oele_und_sonstiges`, `sonstiges` |
| Enchanting | Slot-/Produkt: `oele`, `zauberstaebe`, `verzauberungsruten`, `waffenverzauberungen`, `zweihandwaffenverzauberungen`, `nebenhandverzauberungen`, `halskettenverzauberungen`, `umhangverzauberungen`, `brustverzauberungen`, `stiefelverzauberungen`, `handschuhverzauberungen`, `schildverzauberungen`, `armschienenverzauberungen`, `buchbaende`, `totems`, `goetzen`, `siegel_und_schriftrollen`, `verzauberte_materialien`, `schmuck_und_relikte` |
| Cooking | nur `essen`, `sonstiges` |
| Blacksmithing | Waffen-Subklassen + Rüstungs-Slots + `schilde`, `verbesserungen`, `materialien` |
| Tailoring / LW | Rüstung nach Slot + Taschen/Stoffe/Materialien/… |
| Engineering | Schusswaffen, Verbesserungen, Munition, Sprengstoffe, Feuerwerk, Geräte, Bauteile, Haustiere |
| FirstAid | `verbaende_und_gifte`, `heiltraenke`, `sonstiges` |
| Mining | `schmelzen`, `sonstiges` |
| Herbalism / Skinning / Fishing | überwiegend `sonstiges` |

→ TOXIQLOOT nutzt **keine** Apprentice/Journeyman-Seiten als Primärnavigation (Abweichung von AtlasLoot Skill-Achse; fachlich eher AtlasLoot-Slot-/Typ-Achse).

---

## 3. Sortier- und Navigationsprinzipien (Core/UI)

Quellen: `Core\AtlasLoot.lua`, `Menus.lua` (`AtlasLoot_HewdropDown*`), `WishList.lua`, `Search.lua`, `Bookmarks.lua`.

| Prinzip | Beleg |
|---------|--------|
| Hierarchie | Hewdrop-Hauptmenü → Submenü → Loot-Tabelle (`ShowItemsFrame`) |
| Fixe Slot-Positionen | Menüzeilen nutzen nummerierte Button-Slots (1,3,5…), nicht reine Listenreihenfolge |
| Level-/Raid-Sortierung Instanzen | Visuell über `[level]` / `[RAID]` im Label; Menüreihenfolge aufsteigend Level |
| Seitennavigation | `Next_Page` / `Prev_Page` / `Back_Page`; WishList/Search in 30er-Seiten |
| Submenü-Kontext | `AtlasLoot_HewdropDown_SubTables` aktiviert Dropdown wenn Elternkontext passt |
| Suche | Namenssuche (Option Partial Match); Ergebnis wie WishList kategorisiert |
| WishList / Bookmarks | Persistenz `AtlasLootCharDB`; Sort `WishListSortCheck` |
| Stat-/Slot-/Klassen-**Filter-UI** | In Otari-Core **nicht** als generischer Loot-Filter belegt (nur Texttoken/Klassenfarben in Sets) |

### TOXIQLOOT Nav (Abgleich)

`UI\Main-nav2.lua` / `Main-nav2-dyn-*.lua`: 3-Pane – Kategorie | Entry | Groups/Items.  
`Nav.lua`: Entries einer Kategorie nach `level` sortiert.  
Filterleiste: Quality-Filter + Reset belegt (`filterQuality`); **Stat-/Effekt-/Slot-Filter für Crafting: in den geprüften Main-nav-Dateien nicht als eigene Filterachsen belegt** (UNKNOWN, ob anderswo).

---

## 4. Was taugt als Referenz vs. was verbessern (Raider-Sicht Forever)

### 4.1 Übernehmen / beibehalten (Referenz taugt)

1. **Klare Kategorie-Landkarte** (Dungeon/Raid/PvP/Rep/Sets/Crafting/Events).  
2. **Dualachse Crafting** bei Alchemy: Skill *oder* Verwendungszweck – Verwendungszweck ist raider-relevant.  
3. **Enchanting nach Slot** – Otari und TOXIQLOOT v3 bereits aligned.  
4. **BS/LW/Tailoring nach Slot + Waffentyp** – TOXIQLOOT v3 bereits in dieser Richtung.  
5. **Engineering nach Funktion** (Explosives/Parts/…) statt nur Skill.  
6. **Instanzen level-sortiert**; Raids sichtbar getrennt (TOXIQLOOT macht das mit zwei Kategorien besser als Otari-Kombi-Menü).

### 4.2 Verbessern / nicht 1:1 kopieren

| Thema | AtlasLoot Otari | Empfehlung TOXIQLOOT |
|-------|-----------------|----------------------|
| Cooking | Nur Skill-Rang | **Buff/Stat-Taxonomie** (siehe §5) – Skill nur Sekundärsort |
| Enchanting | Slot ok, kein Effekt-Index | **Slot + Effekt-Filter/Untergruppen** |
| Alchemy Otari „Defensive/Offensive“ | grob | TOXIQLOOT-Feinteilung (Fläschchen/Attribute/Schutz/…) beibehalten/schärfen |
| Dungeons+Raids ein Menü | Otari | Getrennt lassen (`dungeons`/`raids`) |
| Turtle/Otari-Inhalte | Survival, Gardening, JC, Custom Dungeons | Nur übernehmen wenn Forever-Daten existieren; sonst nicht |
| Skinning/Fishing | fehlen im Crafting-Menü | TOXIQLOOT behalten; Gathering sinnvoll gliedern |
| Stat/Slot/Effekt-Filter global | fehlt | Phase-3-Mehrwert für Raider (Loot + Crafting) |
| Boss-Direktlink ohne Instanz-Hub | Otari Menü | TOXIQLOOT Entry→Groups→Items ist übersichtlicher |

### 4.3 UNKNOWN

- Ob AtlasLootClassic-Holiest/Hoizame Forever-näher strukturieren (nicht ausgewertet).  
- Ob alle Otari-Custom-Rezepte (hohe Spell-IDs in Cooking/Enchant) auf Forever existieren.  
- Vollständige Effekt-Taxonomie Forever-Enchant-Tooltips ohne Client-Dump.

---

## 5. Empfohlene Zielkategorien je Beruf (Phase 3)

Legende: **A** = an AtlasLoot anlehnen · **T** = TOXIQLOOT-Ist ausbauen · **N** = neu (Raider-Lücke)

### 5.1 Kochkunst (Priorität Phase 3) – nach Buff/Stat (**N**, AtlasLoot deckt das nicht)

Ist: `essen` / `sonstiges`.  
Zielgruppen (IDs vorschlagsweise):

| id | name (DE) | Raider-Zweck |
|----|-----------|--------------|
| `buff_staerke` | Stärke / AP-nah | Warrior/Rogue/Feral physisch |
| `buff_beweglichkeit` | Beweglichkeit | Hunter/Rogue/Feral |
| `buff_intelligenz` | Intelligenz | Caster |
| `buff_spirit` | Willenskraft | Heal/Mana-Regen |
| `buff_ausdauer` | Ausdauer | Survival / Tank Food |
| `buff_krit` | Kritisch | DPS Food |
| `buff_hit` / `buff_spellhit` | Treffer / Zaubertreffer | wenn Forever-Foods existieren; sonst weglassen |
| `buff_spellpower` | Zauberschaden/-heilung | Caster Food |
| `buff_mp5_spiritregen` | Mana alle 5 Sek. / Spirit-Food | Heal |
| `buff_widerstand` | Widerstände | Niche / Resist-Fight |
| `buff_sonstige` | Sonstige Buffs | z. B. Well Fed generisch, Spezialeffekte |
| `konsum_ohne_buff` | Sättigung ohne Kampf-Buff | Leveling/Füllstoff |
| `getraenke` | Getränke | falls trennbar |
| `sonstiges` | Sonstiges | Rest → 0 anstreben |

Sekundär (optional UI): Sortierung innerhalb Gruppe nach `minSkill` (bestehend) oder Buff-Stärke (**UNKNOWN** ohne Tooltip-DB).

**Nicht** als Primärnavigation: Apprentice/Journeyman (AtlasLoot-Cooking) – für Raider nutzlos.

### 5.2 Verzauberkunst – Slot + Effekt (**A** Slot / **N** Effekt)

**Slot-Achse beibehalten** (TOXIQLOOT + AtlasLoot):

Umhang, Brust, Armschienen, Handschuhe, Stiefel, Waffe, 2H, Schild, (+ Forever-Extras: Hals, Nebenhand, Öle, Stäbe, Ruten, Relikte …).

**Effekt-Untergruppen oder Filter-Tags** (pro Slot oder global):

| Effekt-Tag | Beispiele aus AtlasLoot-Namen (Otari Slot-Tabellen) |
|------------|-----------------------------------------------------|
| `eff_agility` | Cloak/Bracer/Boots Agility |
| `eff_strength` | Bracer Strength, Weapon Strength |
| `eff_intellect` | Bracer Intellect, 2H Intellect |
| `eff_spirit` | Bracer/Shield/2H Spirit |
| `eff_stamina` | Bracer/Boots/Shield Stamina |
| `eff_stats` | Chest Stats / Greater Stats |
| `eff_health` / `eff_mana` | Chest Health/Mana |
| `eff_defense` / `eff_protection` | Cloak Defense, Shield Protection |
| `eff_resistance` | Fire/Nature/Shadow/Arcane Resistance |
| `eff_threat` / `eff_subtlety` | Cloak Subtlety, Threat-Enchants |
| `eff_weapon_dps` | Striking / Impact / Crusader-ähnlich |
| `eff_spellpower` / `eff_healing` | Bracer Spell Power (Otari), Healing Weapon |
| `eff_skill` | Gloves Mining/Herbalism/Fishing |
| `eff_misc` | Rest |

Phase-3-UX: primär **Slot wählen**, sekundär **Effekt-Chip/Filter** (nicht 20 neue Top-Gruppen ohne Slot).

### 5.3 Übrige Berufe (kurz)

| Beruf | Phase-3-Ziel |
|-------|--------------|
| Alchemy | **T**: Fläschchen / Schutz / Heil+Mana / Attribute / Offensiv-Elixiere / Transmutes – Otari-Muster + TOXIQLOOT-Feinheit; Skill-Seiten optional ausblenden |
| Blacksmithing | **T**: Slot + Waffenklasse beibehalten; Spec-Filter Armorsmith/Weaponsmith wenn Forever speichert |
| Leatherworking | **T**: Slot; Spec Dragonscale/Elemental/Tribal als Filter |
| Tailoring | **T**: Slot; Sets ggf. unter Collections verlinken |
| Engineering | **T**: Funktionsgruppen; Gnom/Goblin als Filter |
| First Aid | **T**: Verbände vs. Gegengift vs. Heil – Ist ok |
| Mining / Herbalism / Skinning / Fishing | Gathering nach Materialstufe oder Zone (**UNKNOWN** beste Forever-Achse); Otari: Mining/Herbalism flach |
| Jewelcrafting / Survival / Gardening | Nur wenn Forever-Daten; Otari hat sie, Forever-Abdeckung **UNKNOWN** |

---

## 6. Quellenverzeichnis (gelesen/gegreppt)

- `_research\AtlasLoot-Otari\Database\Menus.lua`  
- `_research\AtlasLoot-Otari\Database\Crafting.lua`  
- `_research\AtlasLoot-Otari\Database\TableRegister.lua` (Anfang)  
- `_research\AtlasLoot-Otari\Core\AtlasLoot.lua`, `WishList.lua`, `Search.lua`  
- `_research\AtlasLoot-Otari\AtlasLoot.toc`  
- `TOXIQLOOT\Services\Nav.lua`  
- `TOXIQLOOT\UI\Main-nav2.lua`, `Main-nav2-dyn-boss.lua` (Filterleiste)  
- `TOXIQLOOT\Data\Crafting\*_complete_v3.lua` (Gruppen-IDs)  
- Hinweis: `docs\AUFTRAG-BERUFE-VOLLSTAENDIGE-NEUORDNUNG-2026-11-22.md` nennt Kochkunst-Gruppenausbau bereits als Folgeziel – konsistent mit §5.1  

---

## 7. Kurzfazit

AtlasLoot-Otari liefert eine **bewährte Kategorie- und Slot-Taxonomie**, aber **keine** raider-taugliche Koch-Buff-Gliederung und **keinen** Enchant-Effekt-Index. TOXIQLOOT ist bei Enchanting/BS/LW/Tailoring/Alchemy bereits näher am Nutzfall; Phase 3 sollte vor allem **Cooking nach Buff/Stat** und **Enchanting Slot→Effekt** schließen, plus optionale globale Stat/Slot-Filter für Loot.

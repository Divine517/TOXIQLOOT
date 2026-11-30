# TOXIQLOOT – Fraktionsintegration (Abschluss)

Datum: 2026-11-22 · Umsetzung: Claude Opus 5.5 (Cursor) · Backup: `_backup_fraktionen_2026-11-22`
Status Ingame: **UNKNOWN** (nur Offline-Smokes mit gemockter WoW-API; kein Ingame-Test).

## A. Konzept (bestätigt, umgesetzt)

Kontextbezogener Fraktionsblick, **kein** globaler Alles-Filter.

- Titelleisten-Toggle links neben X: `Auto → Allianz → Horde → Beide → Auto`.
- Auto = `UnitFactionGroup("player")` bei **jedem** Aufruf (pcall; Twink-Wechsel greift sofort). Fehlt die API / Fehler / `Neutral` → wie „Beide“. Button zeigt `Auto · A` bzw. `Auto · H`.
- Persistenz: `TOXIQLOOTDB.factionView` = `auto|Alliance|Horde|both`, Default `auto`. **Nicht** unter `filters` (kein `filters.faction`).
- Wirkt:
  - Item-Listen (ausblenden, nicht dimmen) nur in `pvp`, `collections`, `factions` per Item-Tag.
  - Gruppen mit belegter Fraktion (Alcaz, Krol'Dok, Wintersäbler) überall: Gruppe verschwindet aus Mid-Baum und rechter Gruppenliste; ihre Items fallen aus „Alle Gruppen“ heraus. Items, die zusätzlich in einer neutralen/eigenen Gruppe liegen, bleiben dort sichtbar.
  - Gruppen, die nur durch den Fraktionspass leer würden, werden ebenfalls ausgeblendet; Zähler zeigen die sichtbare Anzahl.
  - Rezepte: nie ausgeblendet; im Fundort wird der passende NPC zuerst gewählt, „+N weitere“ bleibt.
- Wirkt nicht: Dungeon-/Raid-Bossbeute ohne Gruppen-Tag, Weltbosse, Berufe als solche, neutrale Ruf-Fraktionen, Suche, Favoriten.
- Unbekannt ≠ gegnerisch: ohne Tag immer sichtbar, ohne NpcFaction-Eintrag kein Fraktionslabel (nie „neutral“).
- Markierung: in „Beide“ `[A]`/`[H]` vor der Quellzeile jedes getaggten Items; in Allianz/Horde nur bei sichtbar gebliebenen Gegenfraktions-Items (Kategorien ohne Item-Filter, z. B. Raids). Eigene Items bleiben unmarkiert.

## B. Daten und Abdeckung

Generator: `tools/build_faction_tags_2026_11_22.py` (neu; `convert_atlasloot.py` unverändert). Bericht: `docs/_faction_tags_report_2026-11-22.json`.

### `Data/FactionTags_v1.lua` (AtlasLoot Classic Forever, GPLv2)

Quellen: `AtlasLootClassic_DungeonsAndRaids/data.lua` + `forever.lua`, `_Factions/data.lua`, `_PvP/data.lua`, `_Collections/data.lua` (lokal, GPLv2 → kompatibel mit GPL-2.0-only). Set-IDs über `AtlasLootClassic/Data/ItemSet.lua` (CLASSIC) aufgelöst.

Regel: Tag nur, wenn jede Fraktions-Fundstelle übereinstimmt – Item steht in `[ALLIANCE_DIFF]` bzw. `[HORDE_DIFF]` einer Seite mit getrennten Listen und nie in der Liste der anderen Fraktion, oder trägt `ATLASLOOT_IT_ALLIANCE/_HORDE`. Seiten mit `GetItemsFromDiff = ALLIANCE_DIFF` (ZG-/AQ-/Tier-Sets: nur Paladin/Schamane-Slot unterschiedlich) sind Klassen-Splits, **keine** Fraktionsitems → kein Tag. `[NORMAL_DIFF]`-Fundstellen widerlegen keinen Tag.

| Kennzahl | Wert |
|---|---|
| AtlasLoot eindeutig getaggt | 626 (A 316 / H 310) |
| AtlasLoot A+H-Konflikt (z. B. AV-Ehrfürchtig-Items, Tränke) → kein Tag | 44 |
| Fundstellen in Klassen-Split-Seiten (kein Tag) | 342 |
| **In TOXIQLOOT vorhanden → geschrieben** | **614 (A 310 / H 304)** |
| Gruppen-Tags `byEntryGroup` | 8 |

| TOXIQLOOT-Eintrag | A | H |
|---|---|---|
| pvp/ClassSets | 96 | 96 |
| pvp/ArathiBasin | 68 | 68 |
| pvp/WarsongGulch | 47 | 47 |
| pvp/Weapons | 21 | 21 |
| pvp/Armor | 18 | 18 |
| pvp/AlteracValley | 14 | 14 |
| pvp/Insignia | 8 | 8 |
| pvp/PvPMounts | 5 | 5 |
| collections/Mounts | 28 | 23 |
| collections/Tabards | 11 | 10 |
| factions/WintersaberTrainers | 1 | 0 |
| pvp/Forever_Theramore, Forever_Darkspear | 0 | 0 (keine AtlasLoot-Belege → bewusst ungetaggt) |
| collections/AQSets, ZGSets | 0 | 0 (nur Klassen-Split) |

Sichtbare Zeilen je Kategorie (Summe aller Einträge, „Alle Gruppen“):

| Kategorie | Beide | Allianz | Horde |
|---|---|---|---|
| pvp | 1188 | 911 | 911 |
| collections | 1235 | 1202 | 1196 |
| factions | 162 | 162 | 161 |
| dungeons (ohne Alcaz/Krol'Dok) | 3138 | 3138 | 3138 |
| raids | 1434 | 1434 | 1434 |
| crafting (Rezepte) | 2533 | 2533 | 2533 |
| world | 125 | 125 | 125 |

Gruppen-Tags:

| Schlüssel | Tag |
|---|---|
| TheAlcazPrison/a_bit_of_wet_work_alliance_quest | A |
| TheAlcazPrison/a_bit_of_wet_work_horde_quest | H |
| TheAlcazPrison/a_little_payback_horde_quest | H |
| TheAlcazPrison/blood_red_bandanas_horde_quest | H |
| TheAlcazPrison/thrall_needs_to_know_horde_quest | H |
| TheKrolDokStronghold/alliance_only_quest_rewards | A |
| TheKrolDokStronghold/horde_only_quest_rewards | H |
| WintersaberTrainers/exalted | A (AtlasLoot Factions: nur `ALLIANCE_DIFF` + `ATLASLOOT_IT_ALLIANCE`) |

### `Data/NpcFaction_v1.lua` (Tradebook MIT, bereits in TOXIQLOOT)

Nur NPC-IDs mit Händler-/Lehrerrolle (`v`, `u`, `ts`, `t`) aus `RecipeSourceDetails_v1.lua` – keine Mobs/Dropper. A/H nur, wenn die uiMapID aus `NpcNames_RecipeSources.lua` eine Hauptstadt oder Startzone ist (Allianz 1453/1455/1457/1429/1426/1438, Horde 1454/1456/1458/1411/1412/1420). B nur, wo Tradebook RankTrainers ausdrücklich „both factions“ sagt. `CAMP_FACTION` (Tradebook `Sources.lua`) beschreibt nur die Ruf-Fraktion des Lagers, keine NPC-ID → kein Zusatznutzen gegenüber der Zonenregel, nicht verwendet. Keine ForeverDB.

| Kennzahl | Wert |
|---|---|
| Händler-/Lehrer-IDs gesamt | 382 |
| davon mit uiMapID | 172 |
| A / H / B | 50 / 59 / 1 |
| unbekannt (kein Eintrag) | 272 |
| Fundort-Texte mit Fraktionslabel (Beide / Allianz / Horde) | 172 / 102 / 309 |
| Rezepte mit A- und H-Quelle derselben Art | 360 – passender NPC zuerst in 360/360 je Sicht |

## C. Dateien

Neu:
- `Services/Faction.lua` – View/Resolve/Cycle, `ItemPassesFaction`, `GroupPassesFaction`, `NpcAccess`, `NpcFactionRank`, Marker; Wrapper um `ns.FilterRows` (Fraktionspass nach bestehenden Filtern) und `ns.GetEntryGroups` (Gruppenlisten).
- `Data/FactionTags_v1.lua`, `Data/NpcFaction_v1.lua`
- `tools/build_faction_tags_2026_11_22.py`, `tools/smoke_fraktionen_2026_11_22.py`
- `docs/_faction_tags_report_2026-11-22.json`, dieser Bericht

Minimal geändert (vom Auftrag ausdrücklich freigegeben):
- `UI/Main-nav3-dyn.lua` +63/−0: Toggle-Button in `UI:Create` (nach X), angehängt `UI:ApplyFactionView`, Label-Refresh nach `UI:Toggle`, `[A]/[H]`-Marker als Nach-Hook auf `UI:PaintItems`.
- `Services/RecipeSource_Details.lua` +29/−7: `pickNpc` rangiert erst nach Fraktion (passend/beide > unbekannt > Gegenfraktion), dann wie bisher; `npcLine` hängt „· Allianz/· Horde/· beide Fraktionen“ nur bei NpcFaction-Eintrag an. Bei Platzmangel fällt zuerst das Label weg (die angezeigte Zone ist ohnehin Hauptstadt/Startzone), dann die Zone.
- `Core/Settings.lua` +1: Default `factionView = "auto"`.
- `TOXIQLOOT.toc`, `TOXIQLOOT_Forever.toc` +4: `Services\Faction.lua` nach `Core\Settings.lua`; beide Data-Dateien am Ende.

## D. Nav3-Integrität

- Backup-Nav3 (`_backup_fraktionen_2026-11-22`) ist byte-identisch zur Ingame-PASS-Referenz `_backup_rezeptquellen_2026-11-22` (SHA-256 `BD3D49ED…7E86`).
- Neu: `6205408A…A3B0`. Unified Diff: 2 Hunks, **+63 / −0** (nach Zeile 543 in `Create`, nach Dateiende). Keine Zeile von `ensureMidBtn`, `BuildMiddleRows`, `PaintMiddle`, `SelectEntry`, `SelectGroup`, `RefreshItems`, `PaintItems`, Spalten/Layout geändert.
- Filterung läuft ausschließlich über Service-Wrapper; Nav3 ruft unverändert `ns:FilterRows` / `ns:GetEntryGroups`.

## E. Smokes (lupa / Lua 5.1, `%TEMP%\tlq_lupa`)

| Smoke | Projekt | Install |
|---|---|---|
| `smoke_fraktionen_2026_11_22.py` | loadErrors=0, 96/96 | loadErrors=0, 96/96 |
| └ Nav3-Smoke mit Auto→Allianz | 152/152 | 152/152 |
| └ Nav3-Smoke mit Auto→Horde | 152/152 | 152/152 |
| `smoke_nav3_repair_2026_11_22.py` | 152/152 | 152/152 |
| `smoke_rezeptquellen_2026_11_22.py` | 2532/2532 (fundortNew=2094, withZone=562 wie vorher, maxLen 90) | 2532/2532 |

Geprüft u. a.: Default `auto`, Auto ohne API/Fehler/Neutral → beide, Twink-Wechsel zur Laufzeit, Zyklusreihenfolge, `factionView` übersteht `SanitizeFilters`, kein ungetaggtes Item in pvp/collections/factions versteckt, dungeons/raids/crafting/world in allen Sichten identisch, kein Fundort-Verlust, kein „neutral“, Fraktionslabel nur mit NpcFaction, Toggle-Klicks + Refresh, Mid-Baum ohne Horde-Gruppen in Allianz, ausgeblendete ausgewählte Gruppe fällt auf „Alle Gruppen“ zurück.

Install-Sync (SHA-256 Projekt = Install): `TOXIQLOOT.toc`/`_Forever.toc` `D95945CE…`, `Core/Settings.lua` `8CEE2A66…`, `Services/RecipeSource_Details.lua` `C9A50542…`, `UI/Main-nav3-dyn.lua` `6205408A…`, `Services/Faction.lua` `24DF33DB…`, `Data/FactionTags_v1.lua` `4ADA239C…`, `Data/NpcFaction_v1.lua` `9442ED0B…` (+ beide neuen Tools). Install war vor dem Sync identisch mit dem Backup.

## F. Stichproben

| Fall | Ergebnis |
|---|---|
| Allianz-Händler | NPC 340 Kendor Kabonka (m=1453 Sturmwind) → A |
| Horde-Händler | NPC 3881 Grimtak (m=1411 Durotar) → H; Rezept 6413 in Allianz-Sicht weiterhin sichtbar: „Händler: Grimtak (#3881, …) · Horde · Forever-geprüft“ |
| Beide | NPC 2836 Brikk Keencraft (Beutebucht, Tradebook „both factions“) → B |
| Unbekannt | NPC 2480 Bro'kin → kein Eintrag; Rezept 3454: „Händler: Bro'kin (#2480) · Forever-geprüft“ ohne Label |
| PvP Stormpike vs Frostwolf | AV Allianz: 19030 Sturmlanzen-Schlachtross + 19032 Wappenrock sichtbar, 19029/19031 weg; Horde umgekehrt; Beide 50 Zeilen (je Seite 36); 19312 (beide Listen) immer sichtbar. Waffen: 18827 Großmarschall vs 18828 Kriegsfürst |
| Rezept multi-source | 2153 Handgenähte Lederhose (Lehrer, 29 Quellen): Beide/Allianz „Adele Fielder (#1632, Elwynn)“, Horde „Una (#3007, Donnerfels) · Horde“, jeweils „+28 weitere“ |
| Wintersäbler | Horde: 0 Gruppen/0 Zeilen (Eintrag bleibt in der Liste); Allianz: 1 Gruppe, 13086 sichtbar |
| Alcaz | Allianz 7 von 11 Gruppen (4 Horde-Quests weg), Horde 10 (Wet Work Allianz weg); 279826/279829 liegen in beiden Wet-Work-Gruppen → in beiden Sichten sichtbar; 279825 nur Allianz, 279448 nur Horde; alle Bossgruppen bleiben |
| Krol'Dok | Allianz/Horde je 8 von 9 Gruppen |

## G. Offen / Grenzen

- **Ingame: UNKNOWN.** Zu prüfen: Button-Position/Breite neben X, Tooltip-Umbruch, Label `Auto · A/H` nach Login, Refresh beim Umschalten mit offener Gruppe.
- Forever-PvP (Theramore/Darkspear, ForeverArmor/Weapons) bleibt ungetaggt: AtlasLoot führt sie für beide Fraktionen identisch bzw. ohne Beleg.
- NpcFaction deckt nur Hauptstädte/Startzonen ab (110 von 382 Händlern/Lehrern); Neutralzonen und Zonen wie Westfall/Brachland bleiben „unbekannt“ (gewollt konservativ).
- Wintersäbler-Eintrag bleibt für Horde in der Mitte sichtbar, rechts „Keine Untergruppen“ (kein Eintrags-Filter vorgesehen).
- Bestehende Sicherung in `RefreshItems`: Wenn Qualitäts-/Slotfilter **plus** Fraktion alles leeren, setzt Nav3 die Filter zurück und zeigt die ungefilterte Basis (inkl. Gegenfraktion) bis zum nächsten Refresh. Nicht geändert, um Nav3-Kern unangetastet zu lassen.
- Suche und Favoriten werden nicht nach Fraktion gefiltert.

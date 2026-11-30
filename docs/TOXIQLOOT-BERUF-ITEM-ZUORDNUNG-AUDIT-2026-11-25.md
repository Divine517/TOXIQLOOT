# TOXIQLOOT – Beruf ↔ Item-Zuordnung Audit (2026-11-25)

Vollständiger Abgleich aller Craft-`itemId`s aus `ProfessionDB` / `ProfessionDB_Forever` gegen die aktiven TOC-Berufsdaten `*_effects_v1.lua`.

## Kurzfazit

- ProfessionDB: **2129** Spells, **2071** eindeutige Item-IDs (itemId > 0).
- Effects_v1: **2533** Rezeptzeilen, **2526** eindeutige Spells.
- **Schwere Abweichungen Entry↔DB-Beruf:** 6
- **Effects-itemId ≠ DB-itemId:** 1
- **Spell fehlt in ProfessionDB:** 398
- **Gleiches Item, mehrere Berufe in DB:** 8
- **Spell in mehreren Berufs-Entries:** 7

## Entry → Mehrheits-`prof` (aus ProfessionDB)

| Entry | prof | Deutung |
|---|---:|---|
| Alchemy | 4 | Cooking |
| Blacksmithing | 2 | Blacksmithing |
| Cooking | 6 | Herbalism |
| Enchanting | 10 | Enchanting |
| Engineering | 9 | Engineering |
| FirstAid | 1 | Alchemy |
| Leatherworking | 3 | Leatherworking |
| Mining | 7 | Engineering |
| RoguePoisons | 13 | Skinning |
| Tailoring | 8 | Tailoring |

## Effects je Beruf

| Entry | Zeilen | Spells | Items | Spells in DB-prof aber nicht in Effects* |
|---|---:|---:|---:|---:|
| Alchemy | 202 | 202 | 185 | 0 |
| Blacksmithing | 512 | 512 | 449 | 0 |
| Cooking | 133 | 133 | 130 | 0 |
| Enchanting | 262 | 262 | 213 | 0 |
| Engineering | 275 | 275 | 249 | 0 |
| FirstAid | 32 | 32 | 32 | 0 |
| Fishing | 3 | 3 | 3 | 0 |
| Herbalism | 3 | 3 | 3 | 0 |
| Leatherworking | 593 | 593 | 515 | 0 |
| Mining | 18 | 18 | 17 | 0 |
| RoguePoisons | 26 | 26 | 26 | 0 |
| Skinning | 3 | 3 | 3 | 0 |
| Tailoring | 471 | 471 | 421 | 0 |

\* „nicht in Effects“ heißt: Spell existiert in ProfessionDB mit dem Mehrheits-`prof` dieses Entry, kommt aber in der TOC-Effects-Datei nicht vor. Das kann absichtlich sein (andere Kategoriequellen) oder eine Lücke.

## A) Spell in Effects, aber nicht in ProfessionDB

Anzahl: **398** (erste 80 gezeigt)

| Entry | Gruppe | spellId | itemId |
|---|---|---|---|
| Alchemy | camping | 1230564 | 279956 |
| Alchemy | camping | 1263005 | 279970 |
| Alchemy | camping | 1263078 | 279990 |
| Alchemy | reagents | 22430 | 17967 |
| Alchemy | reagents | 1249630 | 249409 |
| Alchemy | reagents | 1249631 | 249430 |
| Alchemy | reagents | 1249632 | 249431 |
| Alchemy | reagents | 1249633 | 249410 |
| Alchemy | potions | 1251741 | 250944 |
| Alchemy | potions | 1251729 | 250932 |
| Alchemy | potions | 1251735 | 250938 |
| Alchemy | potions | 1251742 | 250945 |
| Alchemy | potions | 1251730 | 250933 |
| Alchemy | potions | 1251736 | 250939 |
| Alchemy | potions | 1251743 | 250946 |
| Alchemy | potions | 1251731 | 250934 |
| Alchemy | potions | 1251737 | 250940 |
| Alchemy | potions | 1251744 | 250947 |
| Alchemy | potions | 1251732 | 250935 |
| Alchemy | potions | 1251738 | 250941 |
| Alchemy | potions | 1251745 | 250948 |
| Alchemy | potions | 1251733 | 250936 |
| Alchemy | potions | 1251739 | 250942 |
| Alchemy | potions | 1251751 | 250953 |
| Alchemy | potions | 1251749 | 250951 |
| Alchemy | potions | 1251748 | 250950 |
| Alchemy | potions | 1251747 | 250949 |
| Alchemy | potions | 1251752 | 250954 |
| Alchemy | potions | 1251753 | 250955 |
| Alchemy | potions | 1251734 | 250937 |
| Alchemy | potions | 17579 | 13460 |
| Alchemy | potions | 1251740 | 250943 |
| Alchemy | elixirs | 1245246 | 247754 |
| Alchemy | elixirs | 1245250 | 247755 |
| Alchemy | elixirs | 1250791 | 250342 |
| Alchemy | elixirs | 1250793 | 250344 |
| Alchemy | elixirs | 1250788 | 250339 |
| Alchemy | elixirs | 1250779 | 250330 |
| Alchemy | elixirs | 1250794 | 250345 |
| Alchemy | elixirs | 1250789 | 250340 |
| Alchemy | elixirs | 1250780 | 250331 |
| Alchemy | elixirs | 1250801 | 250353 |
| Alchemy | elixirs | 1250795 | 250346 |
| Alchemy | elixirs | 1250802 | 250354 |
| Alchemy | elixirs | 1250781 | 250332 |
| Alchemy | elixirs | 1250783 | 250334 |
| Alchemy | elixirs | 1250798 | 250349 |
| Alchemy | elixirs | 1250796 | 250347 |
| Alchemy | elixirs | 1250790 | 250341 |
| Alchemy | elixirs | 1250782 | 250333 |
| Alchemy | elixirs | 1250784 | 250335 |
| Alchemy | elixirs | 1244421 | 246948 |
| Alchemy | elixirs | 1250778 | 250329 |
| Alchemy | elixirs | 1250777 | 250328 |
| Alchemy | elixirs | 1250787 | 250338 |
| Alchemy | elixirs | 1250797 | 250348 |
| Alchemy | elixirs | 1250799 | 250350 |
| Alchemy | elixirs | 1250786 | 250337 |
| Alchemy | elixirs | 1250785 | 250336 |
| Alchemy | elixirs | 1250792 | 250343 |
| Alchemy | elixirs | 1250800 | 250351 |
| Alchemy | flasks | 1293559 | 274273 |
| Alchemy | flasks | 1293560 | 274274 |
| Alchemy | flasks | 1293561 | 274275 |
| Alchemy | flasks | 1293562 | 274276 |
| Alchemy | category_2592 | 439960 | 217398 |
| Alchemy | category_2592 | 426607 | 210708 |
| Alchemy | greater_transmutations | 1317279 | 251290 |
| Alchemy | recovery_potions | 1244645 | 247239 |
| Alchemy | recovery_potions | 1244646 | 247240 |
| Alchemy | recovery_potions | 1244647 | 247241 |
| Alchemy | recovery_potions | 1244648 | 247242 |
| Alchemy | recovery_potions | 1231583 | 241650 |
| Alchemy | draughts | 11447 | 8827 |
| Alchemy | draughts | 1250776 | 250327 |
| Alchemy | unbekannt_wirkung | 2365 | None |
| Alchemy | unbekannt_wirkung | 435969 | None |
| Alchemy | unbekannt_wirkung | 435971 | None |
| Alchemy | unbekannt_wirkung | 446226 | None |
| Alchemy | unbekannt_wirkung | 446851 | None |

## B) Effects-Entry-Beruf ≠ ProfessionDB.prof (falsche Zuordnung / Overlay)

Anzahl: **6**

| Entry | Gruppe | spellId | itemId | DB-prof | DB-Beruf | erwartet | DB-item |
|---|---|---|---|---|---|---|---|
| Leatherworking | mail_helmets | 16728 | 12636 | 2 | Blacksmithing | 3 | 12636 |
| Leatherworking | mail_chestguards | 16650 | 12624 | 2 | Blacksmithing | 3 | 12624 |
| Leatherworking | mail_chestguards | 16746 | 12641 | 2 | Blacksmithing | 3 | 12641 |
| Leatherworking | mail_gauntlets | 16661 | 12632 | 2 | Blacksmithing | 3 | 12632 |
| Leatherworking | mail_belts | 23628 | 19043 | 2 | Blacksmithing | 3 | 19043 |
| Leatherworking | mail_boots | 23629 | 19048 | 2 | Blacksmithing | 3 | 19048 |

## C) Effects-itemId ≠ ProfessionDB.itemId

Anzahl: **1**

| Entry | spellId | Effects-item | DB-item | DB-prof |
|---|---|---|---|---|
| Enchanting | 14810 | 217287 | 11290 | 10 |

## D) DB itemId=0 (kein Create-Item), Effects hat trotzdem itemId

_Keine Treffer._

## E) Item-IDs mit mehreren `prof` in ProfessionDB

Anzahl: **8** (jede ID gelistet)

| itemId | prof-Werte |
|---:|---|
| 118 | 1, 4 |
| 858 | 1, 4 |
| 929 | 1, 4 |
| 1710 | 1, 4 |
| 3577 | 4, 7 |
| 3928 | 1, 4 |
| 6037 | 4, 7 |
| 13446 | 1, 4 |

## F) Spells, die in mehreren Berufs-Entries vorkommen

Anzahl: **7**

| spellId | Entries |
|---:|---|
| 16650 | Blacksmithing, Leatherworking |
| 16661 | Blacksmithing, Leatherworking |
| 16728 | Blacksmithing, Leatherworking |
| 16746 | Blacksmithing, Leatherworking |
| 23628 | Blacksmithing, Leatherworking |
| 23629 | Blacksmithing, Leatherworking |
| 461692 | Leatherworking, Tailoring |

## G) Forever-Overlay ändert `prof` gegenüber Classic

_Keine Treffer._

## Rohdaten

- Vollständige JSON (alle Item-IDs, volle Mismatch-Listen): `docs/_audit_profession_item_assignment_20261125.json`
- Eindeutige Craft-Item-IDs gesamt: **2071** (Feld `allCraftItemIds` in JSON)

## Methode

1. Alle `P[spell]` / `F[spell]` aus ProfessionDB + Forever parsen (`itemId`, `prof`).
2. Alle Rezeptzeilen aus den 13 TOC-`*_effects_v1.lua` parsen.
3. Pro Entry Mehrheits-`prof` aus DB bestimmen; jede Zeile dagegen prüfen.
4. Item-IDs: Effects vs DB; Mehrfach-`prof` pro Item; Spell in mehreren Entries.
5. Keine IDs erfunden – nur vorhandene Dateiinhalte.

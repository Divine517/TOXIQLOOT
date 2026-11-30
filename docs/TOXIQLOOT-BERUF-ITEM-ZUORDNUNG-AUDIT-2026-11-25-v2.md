# TOXIQLOOT – Beruf ↔ Item-Zuordnung (Audit v2, 2026-11-25)

## Kurzfazit

ProfessionDB kennt **2129** Spells und **2071** Craft-Item-IDs. Die TOC-Effects listen **2533** Rezeptzeilen / **2231** Item-IDs.

### Was wirklich falsch zugeordnet wirkt

1. **6 Rezepte** stehen unter dem falschen Beruf in `*_effects_v1` (ProfessionDB.prof ≠ Entry). Das sind vor allem **Schmiede-Panzer-Rezepte unter Lederverarbeitung**.
2. **398 Rezeptzeilen** (Unique Items ohne DB: **161**) haben **keinen** ProfessionDB-Eintrag → Mats/Skill/Beruf aus DB fehlen; Zuordnung nur über den Effects-Entry.
3. **15 Items** und **7 Spells** erscheinen in **mehreren** Berufs-Entries (Doppelung/Kategorie-Schnitt).
4. **8 Items** haben in der DB selbst **mehrere** `prof`-Werte (oft Tränke Erste-Hilfe↔Alchemie oder Barren Alchemie↔Bergbau) – Daten-Doppel, nicht zwingend UI-Bug.
5. Effects-`itemId` weicht von DB nur in **1** Fall(en) ab.

> Dein Eindruck „viel falsch“ trifft **teilweise** zu: die klaren Falschplatzierungen sind wenige, aber sichtbar (LW↔BS). Der größere Berg ist **Abdeckungs-Lücke** (Forever-Effects ohne ProfessionDB) und **Doppelplatzierung**, nicht flächendeckend vertauschte Berufe.

## Berufscodes (Addon)

| prof | Name | Entry |
|---:|---|---|
| 1 | Erste Hilfe | FirstAid |
| 2 | Schmiedekunst | Blacksmithing |
| 3 | Lederverarbeitung | Leatherworking |
| 4 | Alchemie | Alchemy |
| 5 | Kräuterkunde | Herbalism |
| 6 | Kochkunst | Cooking |
| 7 | Bergbau | Mining |
| 8 | Schneiderei | Tailoring |
| 9 | Ingenieurskunst | Engineering |
| 10 | Verzauberkunst | Enchanting |
| 11 | Angeln | Fishing |
| 12 | Kürschnerei | Skinning |
| 13 | Schurken-Gifte | RoguePoisons |

## Je Beruf

| Entry | Zeilen | mit DB | ohne DB | Falsch-prof | Items | DB-Spells nicht in Effects |
|---|---:|---:|---:|---:|---:|---:|
| Alchemy | 202 | 112 | 90 | 0 | 185 | 0 |
| Blacksmithing | 512 | 434 | 78 | 0 | 449 | 0 |
| Cooking | 133 | 124 | 9 | 0 | 130 | 0 |
| Enchanting | 262 | 262 | 0 | 0 | 213 | 0 |
| Engineering | 275 | 234 | 41 | 0 | 249 | 0 |
| FirstAid | 32 | 27 | 5 | 0 | 32 | 0 |
| Fishing | 3 | 0 | 3 | 0 | 3 | 0 |
| Herbalism | 3 | 0 | 3 | 0 | 3 | 0 |
| Leatherworking | 593 | 508 | 85 | 6 | 515 | 0 |
| Mining | 18 | 12 | 6 | 0 | 17 | 0 |
| RoguePoisons | 26 | 20 | 6 | 0 | 26 | 0 |
| Skinning | 3 | 0 | 3 | 0 | 3 | 0 |
| Tailoring | 471 | 402 | 69 | 0 | 421 | 0 |

## A) Falsch unter Beruf gehängt (spell.prof ≠ Entry)

**6** Treffer.

| Entry (UI) | Gruppe | spellId | itemId | DB-Beruf | gehört zu Entry |
|---|---|---|---|---|---|
| Leatherworking | mail_helmets | 16728 | 12636 | Schmiedekunst | Blacksmithing |
| Leatherworking | mail_chestguards | 16650 | 12624 | Schmiedekunst | Blacksmithing |
| Leatherworking | mail_chestguards | 16746 | 12641 | Schmiedekunst | Blacksmithing |
| Leatherworking | mail_gauntlets | 16661 | 12632 | Schmiedekunst | Blacksmithing |
| Leatherworking | mail_belts | 23628 | 19043 | Schmiedekunst | Blacksmithing |
| Leatherworking | mail_boots | 23629 | 19048 | Schmiedekunst | Blacksmithing |

## B) Item-UI-Platzierung widerspricht DB-prof des Items

**6** Treffer.

| itemId | gezeigt unter | DB-Berufe | DB-Spells |
|---|---|---|---|
| 12624 | Leatherworking | ['Schmiedekunst'] | [16650] |
| 12632 | Leatherworking | ['Schmiedekunst'] | [16661] |
| 12636 | Leatherworking | ['Schmiedekunst'] | [16728] |
| 12641 | Leatherworking | ['Schmiedekunst'] | [16746] |
| 19043 | Leatherworking | ['Schmiedekunst'] | [23628] |
| 19048 | Leatherworking | ['Schmiedekunst'] | [23629] |

## C) Effects-itemId ≠ ProfessionDB.itemId

**1** Treffer.

| Entry | spellId | Effects | DB | DB-prof |
|---|---|---|---|---|
| Enchanting | 14810 | 217287 | 11290 | 10 |

## D) Spells in mehreren Entries

**7** Spells:

| spellId | Entries |
|---:|---|
| 16650 | Blacksmithing, Leatherworking |
| 16661 | Blacksmithing, Leatherworking |
| 16728 | Blacksmithing, Leatherworking |
| 16746 | Blacksmithing, Leatherworking |
| 23628 | Blacksmithing, Leatherworking |
| 23629 | Blacksmithing, Leatherworking |
| 461692 | Leatherworking, Tailoring |

## E) Items in mehreren Entries (UI)

**15** Items (voll in JSON):

| itemId | Entries |
|---:|---|
| 118 | Alchemy, FirstAid |
| 858 | Alchemy, FirstAid |
| 929 | Alchemy, FirstAid |
| 1710 | Alchemy, FirstAid |
| 3577 | Alchemy, Mining |
| 3928 | Alchemy, FirstAid |
| 6037 | Alchemy, Mining |
| 12624 | Blacksmithing, Leatherworking |
| 12632 | Blacksmithing, Leatherworking |
| 12636 | Blacksmithing, Leatherworking |
| 12641 | Blacksmithing, Leatherworking |
| 13446 | Alchemy, FirstAid |
| 18258 | Leatherworking, Tailoring |
| 19043 | Blacksmithing, Leatherworking |
| 19048 | Blacksmithing, Leatherworking |

## F) Items mit mehreren prof in ProfessionDB

| itemId | profs | Namen |
|---:|---|---|
| 118 | [1, 4] | Erste Hilfe, Alchemie |
| 858 | [1, 4] | Erste Hilfe, Alchemie |
| 929 | [1, 4] | Erste Hilfe, Alchemie |
| 1710 | [1, 4] | Erste Hilfe, Alchemie |
| 3577 | [4, 7] | Alchemie, Bergbau |
| 3928 | [1, 4] | Erste Hilfe, Alchemie |
| 6037 | [4, 7] | Alchemie, Bergbau |
| 13446 | [1, 4] | Erste Hilfe, Alchemie |

## G) Effects ohne ProfessionDB (Abdeckungslücke)

**398** Zeilen / **161** Item-IDs. Nach Entry:

- Alchemy: 90
- Leatherworking: 85
- Blacksmithing: 78
- Tailoring: 69
- Engineering: 41
- Cooking: 9
- Mining: 6
- RoguePoisons: 6
- FirstAid: 5
- Fishing: 3
- Herbalism: 3
- Skinning: 3

Diese Forever-/Spyglass-Rezepte erscheinen in der UI unter dem jeweiligen Beruf, haben aber **keine** `prof`/`mats`-Zeile in ProfessionDB – der Audit kann die Berufszugehörigkeit hier nicht gegen die DB gegenprüfen.

Beispiele (erste 40):

| Entry | Gruppe | spellId | itemId |
|---|---|---:|---:|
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

## Rohdaten / Vollständigkeit

- JSON (alle Listen + alle Item-IDs): `docs/_audit_profession_item_assignment_20261125_v2.json`
- Flat-Liste aller gesehenen Item-IDs (DB ∪ UI): `docs/_audit_profession_all_item_ids_20261125.txt` (2232 IDs)
- DB-Craft-Items: **2071** | UI-Items: **2231** | nur UI ohne DB: **161** | nur DB ohne UI-Effects: **1**

## Methode

1. Jeden `P[spell]`/`F[spell]` mit `itemId`+`prof` lesen.
2. Jede Rezeptzeile in den 13 TOC-`*_effects_v1.lua` lesen; Item = Effects-itemId oder DB-itemId.
3. Erwarteter Beruf = feste Entry→prof-Tabelle (wie `Profession.lua`).
4. Flag: spell.prof ≠ Entry; Item unter Entry dessen prof nicht in DB-profs des Items liegt; Doppelungen; DB-Lücken.
5. Keine IDs erfunden.

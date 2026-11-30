# TOXIQLOOT – Beruf-Audit nach Forever-Overlay v2 (2026-11-26)

Read-only Audit nach Rebuild von `ProfessionDB_Forever.lua` (Wago 1.60.1.71037 v2).
Parser: nested-brace-safe für `P[]` / `F[]` (mats/counts-Tabellen).

## Kurzfazit

- Classic `P[]`: **2050**, Forever `F[]`: **2525**, Effects-Zeilen: **2533** (unique spells: **2526**).
- Effects-Spells mit `classic.prof ≠ forever.prof`: **6** unique (12 occurrence-rows wegen Dual-Listing); non-LW unique: **6** (dieselben 6 LW-Mail-Spells unter Blacksmithing-Effects).
- Forever.prof ≠ erwarteter Effects-Datei-Beruf: **7** unique (7 rows).
- 6 LW-Fokus-Spells (16650/16661/16728/16746/23628/23629): **PASS** (forever.prof==3, primary mat kein Metall/Thorium).

## Berufscodes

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

## Per-Profession-Matrix

| prof | Entry | Effects spells | mit Forever | nur Classic | weder |
|---:|---|---:|---:|---:|---:|
| 1 | FirstAid | 32 | 32 | 0 | 0 |
| 2 | Blacksmithing | 512 | 512 | 0 | 0 |
| 3 | Leatherworking | 593 | 592 | 1 | 0 |
| 4 | Alchemy | 202 | 202 | 0 | 0 |
| 5 | Herbalism | 3 | 3 | 0 | 0 |
| 6 | Cooking | 133 | 133 | 0 | 0 |
| 7 | Mining | 18 | 18 | 0 | 0 |
| 8 | Tailoring | 471 | 471 | 0 | 0 |
| 9 | Engineering | 275 | 275 | 0 | 0 |
| 10 | Enchanting | 262 | 262 | 0 | 0 |
| 11 | Fishing | 3 | 3 | 0 | 0 |
| 12 | Skinning | 3 | 3 | 0 | 0 |
| 13 | RoguePoisons | 26 | 26 | 0 | 0 |

### Nur Classic / weder (Spell-IDs)

- **Leatherworking**: only_classic=[1294289]; neither=[]

## classic.prof ≠ forever.prof (Effects-Spells)

| Pair | Count | SpellIds |
|---|---:|---|
| `classic2->forever3` | 6 | 16650, 16661, 16728, 16746, 23628, 23629 |

### Non-LW entry mismatches (vollständig)

Alle Treffer sind die 6 korrigierten LW-Mail-Spells, die weiterhin auch in `Blacksmithing_effects_v1` stehen (Forever.prof=3, Classic.prof=2).

| spellId | Entry | classic.prof | forever.prof |
|---:|---|---:|---:|
| 16650 | Blacksmithing | 2 | 3 |
| 16661 | Blacksmithing | 2 | 3 |
| 16728 | Blacksmithing | 2 | 3 |
| 16746 | Blacksmithing | 2 | 3 |
| 23628 | Blacksmithing | 2 | 3 |
| 23629 | Blacksmithing | 2 | 3 |

- The 6 LW mail spells appear in both Blacksmithing and Leatherworking effects; occurrence rows can be 2x unique spell counts.
- classic.prof≠forever.prof for those 6 is intentional Forever correction (BS→LW).
- forever.prof≠Blacksmithing file expected_prof for those 6 is the same dual-list issue.
- 461692 is listed under Leatherworking effects but Forever assigns Tailoring (prof 8).
- LW only_classic spell 1294289 has Classic P[] but no Forever F[] row.

## Forever.prof ≠ Effects-Datei-Beruf

| spellId | Effects file / Entry | expected | forever.prof | classic.prof |
|---:|---|---:|---:|---:|
| 16650 | Blacksmithing | 2 | 3 | 2 |
| 16661 | Blacksmithing | 2 | 3 | 2 |
| 16728 | Blacksmithing | 2 | 3 | 2 |
| 16746 | Blacksmithing | 2 | 3 | 2 |
| 23628 | Blacksmithing | 2 | 3 | 2 |
| 23629 | Blacksmithing | 2 | 3 | 2 |
| 461692 | Leatherworking | 3 | 8 | None |

## LW-Fokus-Spells (16650, 16661, 16728, 16746, 23628, 23629)

| spellId | classic.prof | forever.prof | forever primary mat | thorium primary? | metal primary? | PASS |
|---:|---:|---:|---:|:---:|:---:|:---:|
| 16650 | 2 | 3 | 8170 | no | no | yes |
| 16661 | 2 | 3 | 8170 | no | no | yes |
| 16728 | 2 | 3 | 8170 | no | no | yes |
| 16746 | 2 | 3 | 249427 | no | no | yes |
| 23628 | 2 | 3 | 8170 | no | no | yes |
| 23629 | 2 | 3 | 8170 | no | no | yes |

**Gesamt: alle 6 PASS.**

## Artefakte

- JSON: `docs/_profession_audit_post_forever_v2_20261126.json`
- Script: `tools/_audit_profession_post_forever_v2_20261126.py`


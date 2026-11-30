# WoW Forever Datamining – Research-Kurzfassung

Stand: 2026-11-22  
Quelle: [Forever datamining research](72e6fcc5-4943-4714-b257-a26860369326) (Analyse only)

## Verifiziert
- Lokaler Client: **1.60.1.71037** (`wowf`), CASC unter `E:\BattleNet\World of Warcraft\Data\`
- wago.tools Forever-CSVs für denselben Build verfügbar
- Drop/Vendor/Trainer oft **nicht** im Client
- Wowhead: nur manuelle Verifikation, kein Bulk

## Empfohlene Pipeline (umgesetzt)
Wago `SkillLineAbility` + `SpellReagents` + `SpellEffect` → `Data/ProfessionDB_Forever.lua`

## Follow-up nach Research
Overlay von Build `1.60.1.70790` auf **`1.60.1.71037`** angehoben (`tools/build_professiondb_forever_71037.py`), damit es dem lokalen Client entspricht.

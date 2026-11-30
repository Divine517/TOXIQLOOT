# Limitations

**Local workspace version:** TOC `1.1.2` (Interface 16001). Public GitHub/WowUp release may still be **1.1.0** — do not treat this file as a published release note.

## Data / content

- Forever raid placeholders (`MountHyjal`, `BarrowDeepsRaid`, `OnyxiasLairNew`) and empty ForeverMounts/Insignia remain `incomplete` (0 items by design; matches AtlasLoot data.lua).
- Orphan AtlasLoot `forever.lua` is intentionally not converted.
- Shared set tables (`KEYS`, `T1_SET`, …) still skipped by converter.
- Many boss names remain English (AtlasLoot AL keys / source strings); item names come from the Forever client.
- Dungeon DE titles use documented fallbacks where AtlasLoot only has `C_Map.GetAreaInfo(id)`.
- German item names come from client `GetItemInfo`, not embedded translations.
- Soft filters keep uncached items visible (avoids empty false negatives).
- Modern UI is new; not feature-parity for every AtlasLoot Options panel.
- Wowhead bulk sync not performed (policy / ToS). Single-page Forever EN+DE checks only.

## What is shipped (do not claim the opposite)

- **Drop rates:** Everloot-observed rates are loaded (`Data/LootSources_Everloot.lua`, CC BY-SA 4.0). Small samples are not “confirmed %”. Classic `Data/DropRates.lua` is fallback only.
- **Vendor prices:** `Data/VendorBuyPrices_v3.lua` (Tradebook / Spyglass / ATT / ItemSparse with vendor proof).
- **Crafting UI:** `Data/Crafting/*_effects_v1.lua` (not legacy `*_complete.lua`). Materials/badge use **Forever-first** `ProfessionDB_Forever` over Classic `ProfessionDB`.
- **Craftable sets:** `CraftableSets_v1` (82 sets) inject into collections + profession mid-nav.
- **Profession specs:** `ProfessionSpecs_v1` adds LW/BS specialization mid-nav groups where Wago/ItemSparse evidence exists. Mid-nav is still one level (not nested folders).
- **Catch-alls:** residual “Wirkung unbekannt” only for spells with no TradeSkillCategory (very few after 2026-11-26 rebuild). Some Wago categories are labeled “Saison der Entdeckungen” from client category names — review Forever relevance ingame.

## Open / PARTIAL

- A few effects spells still lack rich Spyglass tags (`ProfessionEffectTags_v1` not fully rebuilt).
- Spec → recipe mapping is evidence-based for LW/BS; other professions have no equivalent mid-nav specs yet.
- Ingame acceptance by Divine517 is still required before any release.

--[[ TOXIQLOOT Bergbau – Forever SkillLine categories (v2 rebuild, 2026-11-26).
  Spyglass db/generated/recipes (MIT, wago 1.60.1.70938) + Wago SkillLineAbility/
  TradeSkillCategory 1.60.1.71037 for spells Spyglass does not export.
  tools/rebuild_professions_spyglass_effects_v2_2026_11_26.py
  One profession per spellId (Spyglass/SkillLineAbility SkillLine).
  Multi-stat tags: ProfessionEffectTags_v1.lua
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Mining",
  category = "crafting",
  name = "Bergbau",
  status = "confirmed",
  source = "Spyglass Forever SkillLine categories + Wago SkillLineAbility/TradeSkillCategory",
  groups = {
    {
      id = "camping",
      name = "Lager / Geräte",
      status = "confirmed",
      spyglassCategoryId = 2717,
      effectLabelEn = "Camping",
      items = {
        { spellId = 1230161, status = "confirmed", itemId = 279960, minSkill = 1, effectCategoryId = 2717 },
        { spellId = 1262975, status = "confirmed", itemId = 279948, minSkill = 1, effectCategoryId = 2717 },
        { spellId = 1263071, status = "confirmed", itemId = 279952, minSkill = 1, effectCategoryId = 2717 },
      },
    },
    {
      id = "smelted_bars",
      name = "Barren",
      status = "confirmed",
      spyglassCategoryId = 2575,
      effectLabelEn = "Smelted Bars",
      items = {
        { spellId = 2657, status = "confirmed", itemId = 2840, minSkill = 1, effectCategoryId = 2575 },
        { spellId = 2658, status = "confirmed", itemId = 2842, minSkill = 1, effectCategoryId = 2575 },
        { spellId = 2659, status = "confirmed", itemId = 2841, minSkill = 1, effectCategoryId = 2575 },
        { spellId = 3304, status = "confirmed", itemId = 3576, minSkill = 1, effectCategoryId = 2575 },
        { spellId = 3307, status = "confirmed", itemId = 3575, minSkill = 1, effectCategoryId = 2575 },
        { spellId = 3308, status = "confirmed", itemId = 3577, minSkill = 1, effectCategoryId = 2575 },
        { spellId = 3569, status = "confirmed", itemId = 3859, minSkill = 1, effectCategoryId = 2575 },
        { spellId = 10097, status = "confirmed", itemId = 3860, minSkill = 1, effectCategoryId = 2575 },
        { spellId = 10098, status = "confirmed", itemId = 6037, minSkill = 1, effectCategoryId = 2575 },
        { spellId = 14891, status = "confirmed", itemId = 11371, minSkill = 1, effectCategoryId = 2575 },
        { spellId = 16153, status = "confirmed", itemId = 12359, minSkill = 1, effectCategoryId = 2575 },
        { spellId = 22967, status = "confirmed", itemId = 17771, minSkill = 1, effectCategoryId = 2575 },
        { spellId = 1249637, status = "confirmed", itemId = 249726, minSkill = 1, effectCategoryId = 2575 },
        { spellId = 1306126, status = "confirmed", itemId = 251291, minSkill = 1, effectCategoryId = 2575 },
      },
    },
    {
      id = "unbekannt_wirkung",
      name = "Wirkung unbekannt",
      status = "confirmed",
      effectLabelEn = "Unknown",
      items = {
        { spellId = 1213638, status = "confirmed", itemId = 234003, minSkill = 1 },
      },
    },
  },
})

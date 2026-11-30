--[[ TOXIQLOOT Angeln – Forever SkillLine categories (v2 rebuild, 2026-11-26).
  Spyglass db/generated/recipes (MIT, wago 1.60.1.70938) + Wago SkillLineAbility/
  TradeSkillCategory 1.60.1.71037 for spells Spyglass does not export.
  tools/rebuild_professions_spyglass_effects_v2_2026_11_26.py
  One profession per spellId (Spyglass/SkillLineAbility SkillLine).
  Multi-stat tags: ProfessionEffectTags_v1.lua
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Fishing",
  category = "crafting",
  name = "Angeln",
  status = "confirmed",
  source = "Spyglass Forever SkillLine categories + Wago SkillLineAbility/TradeSkillCategory",
  groups = {
    {
      id = "camping",
      name = "Lager / Geräte",
      status = "confirmed",
      spyglassCategoryId = 2715,
      effectLabelEn = "Camping",
      items = {
        { spellId = 1229745, status = "confirmed", itemId = 279967, minSkill = 1, effectCategoryId = 2715 },
        { spellId = 1262990, status = "confirmed", itemId = 279965, minSkill = 1, effectCategoryId = 2715 },
        { spellId = 1262998, status = "confirmed", itemId = 279966, minSkill = 1, effectCategoryId = 2715 },
      },
    },
  },
})

--[[ TOXIQLOOT Kürschnerei – Forever SkillLine categories (v2 rebuild, 2026-11-26).
  Spyglass db/generated/recipes (MIT, wago 1.60.1.70938) + Wago SkillLineAbility/
  TradeSkillCategory 1.60.1.71037 for spells Spyglass does not export.
  tools/rebuild_professions_spyglass_effects_v2_2026_11_26.py
  One profession per spellId (Spyglass/SkillLineAbility SkillLine).
  Multi-stat tags: ProfessionEffectTags_v1.lua
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Skinning",
  category = "crafting",
  name = "Kürschnerei",
  status = "confirmed",
  source = "Spyglass Forever SkillLine categories + Wago SkillLineAbility/TradeSkillCategory",
  groups = {
    {
      id = "camping",
      name = "Lager / Geräte",
      status = "confirmed",
      spyglassCategoryId = 2718,
      effectLabelEn = "Camping",
      items = {
        { spellId = 1229517, status = "confirmed", itemId = 279979, minSkill = 1, effectCategoryId = 2718 },
        { spellId = 1262982, status = "confirmed", itemId = 279938, minSkill = 1, effectCategoryId = 2718 },
        { spellId = 1262985, status = "confirmed", itemId = 279969, minSkill = 1, effectCategoryId = 2718 },
      },
    },
  },
})

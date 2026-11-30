--[[ TOXIQLOOT Gifte – Forever SkillLine categories (v2 rebuild, 2026-11-26).
  Spyglass db/generated/recipes (MIT, wago 1.60.1.70938) + Wago SkillLineAbility/
  TradeSkillCategory 1.60.1.71037 for spells Spyglass does not export.
  tools/rebuild_professions_spyglass_effects_v2_2026_11_26.py
  One profession per spellId (Spyglass/SkillLineAbility SkillLine).
  Multi-stat tags: ProfessionEffectTags_v1.lua
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "RoguePoisons",
  category = "crafting",
  name = "Gifte",
  status = "confirmed",
  source = "Spyglass Forever SkillLine categories + Wago SkillLineAbility/TradeSkillCategory",
  groups = {
    {
      id = "poisons",
      name = "Gifte",
      status = "confirmed",
      spyglassCategoryId = 2734,
      effectLabelEn = "Poisons",
      items = {
        { spellId = 2835, status = "confirmed", itemId = 2892, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 2837, status = "confirmed", itemId = 2893, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 3420, status = "confirmed", itemId = 3775, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 3421, status = "confirmed", itemId = 3776, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 5763, status = "confirmed", itemId = 5237, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 6510, status = "confirmed", itemId = 5530, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 8681, status = "confirmed", itemId = 6947, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 8687, status = "confirmed", itemId = 6949, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 8691, status = "confirmed", itemId = 6950, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 8694, status = "confirmed", itemId = 6951, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 11341, status = "confirmed", itemId = 8926, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 11342, status = "confirmed", itemId = 8927, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 11343, status = "confirmed", itemId = 8928, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 11357, status = "confirmed", itemId = 8984, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 11358, status = "confirmed", itemId = 8985, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 11400, status = "confirmed", itemId = 9186, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 13220, status = "confirmed", itemId = 10918, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 13228, status = "confirmed", itemId = 10920, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 13229, status = "confirmed", itemId = 10921, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 13230, status = "confirmed", itemId = 10922, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 25347, status = "confirmed", itemId = 20844, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 439500, status = "confirmed", itemId = 217345, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 439503, status = "confirmed", itemId = 217347, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 439505, status = "confirmed", itemId = 217346, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 458822, status = "confirmed", itemId = 226374, minSkill = 1, effectCategoryId = 2734 },
        { spellId = 1214168, status = "confirmed", itemId = 234444, minSkill = 1, effectCategoryId = 2734 },
      },
    },
  },
})

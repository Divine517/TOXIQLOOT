--[[ TOXIQLOOT Kürschnerei – Forever SpellEffect categories via Spyglass (MIT).
  Source: Spyglass db/generated/recipes (wago SkillLineAbility/SpellEffect, 1.60.1.70938).
  tools/rebuild_professions_spyglass_effects_v1_2026_11_22.py
  Primary category only (client category). Multi-stat tags: ProfessionEffectTags_v1.lua
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Skinning",
  category = "crafting",
  name = "Kürschnerei",
  status = "confirmed",
  source = "Spyglass Forever SkillLine categories (SpellEffect)",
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

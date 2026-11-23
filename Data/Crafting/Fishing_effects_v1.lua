--[[ TOXIQLOOT Angeln – Forever SpellEffect categories via Spyglass (MIT).
  Source: Spyglass db/generated/recipes (wago SkillLineAbility/SpellEffect, 1.60.1.70938).
  tools/rebuild_professions_spyglass_effects_v1_2026_11_22.py
  Primary category only (client category). Multi-stat tags: ProfessionEffectTags_v1.lua
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Fishing",
  category = "crafting",
  name = "Angeln",
  status = "confirmed",
  source = "Spyglass Forever SkillLine categories (SpellEffect)",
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

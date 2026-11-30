--[[ TOXIQLOOT Kräuterkunde – Forever SpellEffect categories via Spyglass (MIT).
  Source: Spyglass db/generated/recipes (wago SkillLineAbility/SpellEffect, 1.60.1.70938).
  tools/rebuild_professions_spyglass_effects_v1_2026_11_22.py
  Primary category only (client category). Multi-stat tags: ProfessionEffectTags_v1.lua
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Herbalism",
  category = "crafting",
  name = "Kräuterkunde",
  status = "confirmed",
  source = "Spyglass Forever SkillLine categories (SpellEffect)",
  groups = {
    {
      id = "camping",
      name = "Lager / Geräte",
      status = "confirmed",
      spyglassCategoryId = 2716,
      effectLabelEn = "Camping",
      items = {
        { spellId = 1229705, status = "confirmed", itemId = 279962, minSkill = 1, effectCategoryId = 2716 },
        { spellId = 1262980, status = "confirmed", itemId = 279964, minSkill = 1, effectCategoryId = 2716 },
        { spellId = 1263070, status = "confirmed", itemId = 279947, minSkill = 1, effectCategoryId = 2716 },
      },
    },
  },
})

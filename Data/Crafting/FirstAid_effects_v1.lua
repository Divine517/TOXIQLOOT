--[[ TOXIQLOOT Erste Hilfe – Forever SpellEffect categories via Spyglass (MIT).
  Source: Spyglass db/generated/recipes (wago SkillLineAbility/SpellEffect, 1.60.1.70938).
  tools/rebuild_professions_spyglass_effects_v1_2026_11_22.py
  Primary category only (client category). Multi-stat tags: ProfessionEffectTags_v1.lua
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "FirstAid",
  category = "crafting",
  name = "Erste Hilfe",
  status = "confirmed",
  source = "Spyglass Forever SkillLine categories (SpellEffect)",
  groups = {
    {
      id = "camping",
      name = "Lager / Geräte",
      status = "confirmed",
      spyglassCategoryId = 2535,
      effectLabelEn = "Camping",
      items = {
        { spellId = 1230117, status = "confirmed", itemId = 279968, minSkill = 1, effectCategoryId = 2535 },
        { spellId = 1262996, status = "confirmed", itemId = 279940, minSkill = 1, effectCategoryId = 2535 },
        { spellId = 1263001, status = "confirmed", itemId = 279951, minSkill = 1, effectCategoryId = 2535 },
      },
    },
    {
      id = "bandages",
      name = "Bandages",
      status = "confirmed",
      spyglassCategoryId = 2530,
      effectLabelEn = "Bandages",
      items = {
        { spellId = 3275, status = "confirmed", itemId = 1251, minSkill = 1, effectCategoryId = 2530 },
        { spellId = 3276, status = "confirmed", itemId = 2581, minSkill = 1, effectCategoryId = 2530 },
        { spellId = 3277, status = "confirmed", itemId = 3530, minSkill = 1, effectCategoryId = 2530 },
        { spellId = 3278, status = "confirmed", itemId = 3531, minSkill = 1, effectCategoryId = 2530 },
        { spellId = 7928, status = "confirmed", itemId = 6450, minSkill = 1, effectCategoryId = 2530 },
        { spellId = 10841, status = "confirmed", itemId = 8545, minSkill = 1, effectCategoryId = 2530 },
        { spellId = 18629, status = "confirmed", itemId = 14529, minSkill = 1, effectCategoryId = 2530 },
        { spellId = 18630, status = "confirmed", itemId = 14530, minSkill = 1, effectCategoryId = 2530 },
        { spellId = 30021, status = "confirmed", itemId = 23684, minSkill = 1, effectCategoryId = 2530 },
        { spellId = 7929, status = "confirmed", itemId = 6451, minSkill = 180, effectCategoryId = 2530 },
        { spellId = 10840, status = "confirmed", itemId = 8544, minSkill = 210, effectCategoryId = 2530 },
        { spellId = 470349, status = "confirmed", itemId = 232433, minSkill = 300, effectCategoryId = 2530 },
      },
    },
    {
      id = "healing_potions",
      name = "Healing Potions",
      status = "confirmed",
      spyglassCategoryId = 2531,
      effectLabelEn = "Healing Potions",
      items = {
        { spellId = 1244431, status = "confirmed", itemId = 118, minSkill = 1, effectCategoryId = 2531 },
        { spellId = 1244432, status = "confirmed", itemId = 858, minSkill = 1, effectCategoryId = 2531 },
        { spellId = 1244433, status = "confirmed", itemId = 929, minSkill = 1, effectCategoryId = 2531 },
        { spellId = 1244434, status = "confirmed", itemId = 1710, minSkill = 155, effectCategoryId = 2531 },
        { spellId = 1244435, status = "confirmed", itemId = 3928, minSkill = 215, effectCategoryId = 2531 },
        { spellId = 1244436, status = "confirmed", itemId = 13446, minSkill = 275, effectCategoryId = 2531 },
      },
    },
    {
      id = "curatives",
      name = "Curatives",
      status = "confirmed",
      spyglassCategoryId = 2533,
      effectLabelEn = "Curatives",
      items = {
        { spellId = 7934, status = "confirmed", itemId = 6452, minSkill = 1, effectCategoryId = 2533 },
        { spellId = 1259342, status = "confirmed", itemId = 255716, minSkill = 1, effectCategoryId = 2533 },
        { spellId = 1259347, status = "confirmed", itemId = 255720, minSkill = 1, effectCategoryId = 2533 },
        { spellId = 7935, status = "confirmed", itemId = 6453, minSkill = 130, effectCategoryId = 2533 },
        { spellId = 1259343, status = "confirmed", itemId = 255717, minSkill = 140, effectCategoryId = 2533 },
        { spellId = 1259348, status = "confirmed", itemId = 255721, minSkill = 200, effectCategoryId = 2533 },
        { spellId = 1259344, status = "confirmed", itemId = 255718, minSkill = 210, effectCategoryId = 2533 },
        { spellId = 1259341, status = "confirmed", itemId = 255715, minSkill = 215, effectCategoryId = 2533 },
        { spellId = 1259349, status = "confirmed", itemId = 255722, minSkill = 265, effectCategoryId = 2533 },
        { spellId = 1259345, status = "confirmed", itemId = 255719, minSkill = 280, effectCategoryId = 2533 },
        { spellId = 23787, status = "confirmed", itemId = 19440, minSkill = 300, effectCategoryId = 2533 },
      },
    },
  },
})

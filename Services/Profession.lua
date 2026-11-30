--[[ Profession spell helpers (data from ProfessionDB.lua, GPLv2-derived). ]]
local _, ns = ...

local PROF_NAMES = {
  [1] = "Erste Hilfe",
  [2] = "Schmiedekunst",
  [3] = "Lederverarbeitung",
  [4] = "Alchemie",
  [5] = "Kräuterkunde",
  [6] = "Kochkunst",
  [7] = "Bergbau",
  [8] = "Schneiderei",
  [9] = "Ingenieurskunst",
  [10] = "Verzauberkunst",
  [11] = "Angeln",
  [12] = "Kürschnerei",
  [13] = "Schurken-Gifte",
}

--- Forever-first: Forever overlay wins over Classic ProfessionDB when both exist.
--- Matches Services/DataModel.lua DM:GetProfessionSpell. Classic alone remains fallback.
function ns:GetProfessionSpell(spellId)
  spellId = tonumber(spellId)
  if not spellId then return nil end
  local fdb = ns.ProfessionDB and ns.ProfessionDB.forever and ns.ProfessionDB.forever.spells
  local forever = fdb and fdb[spellId]
  if forever then return forever end
  local db = ns.ProfessionDB and ns.ProfessionDB.spells
  return db and db[spellId] or nil
end

function ns:ProfessionSpellName(spellId)
  spellId = tonumber(spellId)
  if not spellId then return "?" end
  if C_Spell and C_Spell.GetSpellName then
    local n = C_Spell.GetSpellName(spellId)
    if n and n ~= "" then return n end
  end
  if GetSpellInfo then
    local n = GetSpellInfo(spellId)
    if n and n ~= "" then return n end
  end
  local row = self:GetProfessionSpell(spellId)
  if row and row.itemId then
    local iname = self:ItemName(row.itemId)
    if iname and not iname:find("^Item ") then
      return iname
    end
  end
  return "Zauber " .. spellId
end

function ns:ProfessionSpellIcon(spellId)
  spellId = tonumber(spellId)
  local fallback = "Interface\\Icons\\Trade_Alchemy"
  if not spellId then return fallback end
  if C_Spell and C_Spell.GetSpellTexture then
    local tex = C_Spell.GetSpellTexture(spellId)
    if tex and tex ~= 0 and tex ~= "" then return tex end
  end
  if GetSpellTexture then
    local tex = GetSpellTexture(spellId)
    if tex and tex ~= 0 and tex ~= "" then return tex end
  end
  local row = self:GetProfessionSpell(spellId)
  if row and row.itemId then
    return self:ItemIcon(row.itemId)
  end
  return fallback
end

--- Effective orange/min skill for display + list sort.
--- Forever DB2 often stores trainer MinSkillLineRank=1; yellow is the real band.
function ns:ProfessionEffectiveMinSkill(spellId)
  local row = self:GetProfessionSpell(spellId)
  if not row then return nil end
  local minS = tonumber(row.minSkill)
  if minS == nil then return nil end
  local yellow = tonumber(row.yellow) or 0
  if minS <= 1 and yellow > minS then
    return yellow
  end
  return minS
end

function ns:ProfessionSkillText(spellId)
  local row = self:GetProfessionSpell(spellId)
  if not row then return nil end
  local pname = PROF_NAMES[row.prof] or ("Beruf " .. tostring(row.prof))
  local minS = self:ProfessionEffectiveMinSkill(spellId) or 0
  local yellow = tonumber(row.yellow) or 0
  -- green==0 must not win over yellow (Lua truthiness)
  local hi = tonumber(row.green)
  if not hi or hi <= 0 then hi = yellow end
  if not hi or hi <= 0 then hi = minS end
  if hi < minS then hi = minS end
  return string.format("%s  %d–%d", pname, minS, hi)
end

--- Recipe scroll/item id for a craft spell (Forever map first, then Classic, then Details.ri).
function ns:GetRecipeItemIdForSpell(spellId)
  spellId = tonumber(spellId)
  if not spellId then return nil end
  local foreverMap = ns.ProfessionDB and ns.ProfessionDB.forever and ns.ProfessionDB.forever.recipeItemForSpell
  local classicMap = ns.ProfessionDB and ns.ProfessionDB.recipeItemForSpell
  local recipeItem = (foreverMap and foreverMap[spellId]) or (classicMap and classicMap[spellId])
  recipeItem = tonumber(recipeItem)
  if recipeItem and recipeItem > 0 then return recipeItem end
  local det = ns.RecipeSourceDetails and ns.RecipeSourceDetails.bySpell and ns.RecipeSourceDetails.bySpell[spellId]
  local ri = det and tonumber(det.ri)
  if ri and ri > 0 then return ri end
  return nil
end

function ns:ProfessionMats(spellId)
  spellId = tonumber(spellId)
  local row = self:GetProfessionSpell(spellId)
  -- Still return recipeItemId / skill hints when spell row missing but Details exist
  if not row then
    local recipeItem = self:GetRecipeItemIdForSpell(spellId)
    if not recipeItem then return nil end
    return {
      createdItemId = nil,
      qty = 1,
      mats = {},
      skill = nil,
      recipeItemId = recipeItem,
      noSpellRow = true,
    }
  end
  local out = {}
  for i, mid in ipairs(row.mats or {}) do
    local midn = tonumber(mid)
    if midn and midn > 0 then
      out[#out + 1] = { itemId = midn, count = (row.counts and row.counts[i]) or 1 }
    end
  end
  -- itemId 0 is used for Forever enchants with no created item — must not become a "?" slot
  local created = tonumber(row.itemId)
  if created and created <= 0 then created = nil end
  return {
    createdItemId = created,
    qty = row.qty or 1,
    mats = out,
    skill = self:ProfessionSkillText(spellId),
    recipeItemId = self:GetRecipeItemIdForSpell(spellId),
  }
end

function ns:ProfessionNames()
  return PROF_NAMES
end

function ns:RequestSpell(spellId)
  spellId = tonumber(spellId)
  if not spellId then return end
  if C_Spell and C_Spell.RequestLoadSpellData then
    C_Spell.RequestLoadSpellData(spellId)
  elseif GetSpellInfo then
    GetSpellInfo(spellId)
  end
  local row = self:GetProfessionSpell(spellId)
  if row and row.itemId and tonumber(row.itemId) and tonumber(row.itemId) > 0 then
    self:RequestItem(row.itemId)
  end
  if row then
    for _, mid in ipairs(row.mats or {}) do
      if tonumber(mid) and tonumber(mid) > 0 then self:RequestItem(mid) end
    end
  end
  local recipeItem = self:GetRecipeItemIdForSpell(spellId)
  if recipeItem then self:RequestItem(recipeItem) end
end

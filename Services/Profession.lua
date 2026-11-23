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

function ns:GetProfessionSpell(spellId)
  spellId = tonumber(spellId)
  if not spellId then return nil end
  local db = ns.ProfessionDB and ns.ProfessionDB.spells
  local row = db and db[spellId]
  if row then return row end
  local fdb = ns.ProfessionDB and ns.ProfessionDB.forever and ns.ProfessionDB.forever.spells
  return fdb and fdb[spellId] or nil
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

function ns:ProfessionSkillText(spellId)
  local row = self:GetProfessionSpell(spellId)
  if not row then return nil end
  local pname = PROF_NAMES[row.prof] or ("Beruf " .. tostring(row.prof))
  return string.format("%s  %d–%d", pname, row.minSkill or 0, row.green or row.yellow or 0)
end

function ns:ProfessionMats(spellId)
  local row = self:GetProfessionSpell(spellId)
  if not row then return nil end
  local out = {}
  for i, mid in ipairs(row.mats or {}) do
    out[#out + 1] = { itemId = mid, count = (row.counts and row.counts[i]) or 1 }
  end
  return {
    createdItemId = row.itemId,
    qty = row.qty or 1,
    mats = out,
    skill = self:ProfessionSkillText(spellId),
    recipeItemId = (ns.ProfessionDB and ns.ProfessionDB.recipeItemForSpell and ns.ProfessionDB.recipeItemForSpell[spellId])
      or (ns.ProfessionDB and ns.ProfessionDB.forever and ns.ProfessionDB.forever.recipeItemForSpell and ns.ProfessionDB.forever.recipeItemForSpell[spellId]),
  }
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
  if row and row.itemId then self:RequestItem(row.itemId) end
  if row then
    for _, mid in ipairs(row.mats or {}) do self:RequestItem(mid) end
  end
end

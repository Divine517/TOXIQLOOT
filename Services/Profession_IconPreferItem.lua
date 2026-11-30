--[[ Prefer created-item icons for profession recipe rows.
  Forever craft spells often resolve GetSpellTexture / C_Spell.GetSpellTexture
  to a generic W-logo. Material icons already use item IDs and look correct.
  Load after Services/Profession.lua.
]]
local _, ns = ...

local FALLBACK = "Interface\\Icons\\Trade_Engineering"

function ns:ProfessionSpellIcon(spellId, preferItemId)
  spellId = tonumber(spellId)
  if not spellId then return FALLBACK end

  local row = self:GetProfessionSpell(spellId)
  -- 1) Created item (what the player crafts) — preferred for guns, pots, gear, …
  -- preferItemId: optional override from entry data when ProfessionDB has no row / itemId 0
  local created = tonumber(preferItemId)
  if (not created or created <= 0) and row and row.itemId then
    created = tonumber(row.itemId)
  end
  if created and created > 0 then
    self:RequestItem(created)
    local tex = self:ItemIcon(created)
    if tex and tex ~= 0 and tex ~= "" and tex ~= "Interface\\Icons\\INV_Misc_QuestionMark" then
      return tex
    end
  end

  -- 2) Spell texture (enchants / no create-item)
  if C_Spell and C_Spell.GetSpellTexture then
    local tex = C_Spell.GetSpellTexture(spellId)
    if tex and tex ~= 0 and tex ~= "" then return tex end
  end
  if type(GetSpellTexture) == "function" then
    local tex = GetSpellTexture(spellId)
    if tex and tex ~= 0 and tex ~= "" then return tex end
  end

  return FALLBACK
end

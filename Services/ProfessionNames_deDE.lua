--[[ Prefer verified German Forever spell names for profession rows. ]]
local _, ns = ...

local _name = ns.ProfessionSpellName
function ns:ProfessionSpellName(spellId)
  spellId = tonumber(spellId)
  if not spellId then return "?" end
  local de = ns.SpellNames_deDE and ns.SpellNames_deDE[spellId]
  if de and de ~= "" then
    return de
  end
  return _name(self, spellId)
end

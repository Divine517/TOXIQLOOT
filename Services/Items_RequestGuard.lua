--[[ Deduplicate item/spell client requests (Phase 4 hardening).
  Loads after Services/Items.lua and Services/Profession.lua.
  Does not replace name/icon APIs — only wraps RequestItem/RequestSpell.
]]
local _, ns = ...

ns._reqItems = ns._reqItems or {}
ns._reqSpells = ns._reqSpells or {}

local _requestItem = ns.RequestItem
function ns:RequestItem(itemId)
  itemId = tonumber(itemId)
  if not itemId then return end
  if self._reqItems[itemId] then return end
  self._reqItems[itemId] = true
  if _requestItem then
    _requestItem(self, itemId)
  end
end

local _requestSpell = ns.RequestSpell
if _requestSpell then
  function ns:RequestSpell(spellId)
    spellId = tonumber(spellId)
    if not spellId then return end
    if self._reqSpells[spellId] then
      -- still refresh linked items once requested path ran
      return
    end
    self._reqSpells[spellId] = true
    _requestSpell(self, spellId)
  end
end

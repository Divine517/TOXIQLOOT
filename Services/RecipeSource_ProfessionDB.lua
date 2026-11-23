--[[ Extend Fundort with ProfessionRecipeSources (LibProfessionDB/Tradebook MIT).
  Prefers existing loot/drop fundort; falls back to trainer/vendor/drop labels.
  Shows IsBorrowed Vanilla sources as unbestätigt.
]]
local _, ns = ...

local _prev = ns.GetRecipeFundortText

function ns:GetRecipeFundortText(spellId)
  spellId = tonumber(spellId)
  if not spellId then return nil end

  if _prev then
    local existing = _prev(self, spellId)
    if existing and existing ~= "" then
      return existing
    end
  end

  local pack = ns.ProfessionRecipeSources and ns.ProfessionRecipeSources.bySpell
  local row = pack and pack[spellId]
  if not row or not row.text then
    return nil
  end
  if row.kind == "unavailable" then
    return row.text
  end
  if row.isBorrowed and row.provenance == "classic_reference" then
    return row.text -- already includes Vanilla note when applicable
  end
  return row.text
end

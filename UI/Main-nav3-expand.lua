--[[ Navigation 3.0 – expandable mid column for crafting/dungeon subgroups.
  Loads after Main-nav2-dyn-boss.lua and overrides select/paint behaviour.
  Col1 categories unchanged. Col2: entries with optional expand. Col3: items directly.
]]
local addon, ns = ...
local UI = ns.UI
if not UI then return end

local L = function(k, d) return (ns.L and ns.L[k]) or d or k end

-- Nav3 state (additive)
ns.Nav3 = ns.Nav3 or {
  enabled = true,
  expandedEntryId = nil, -- only one entry expanded in mid
}

local function isCraftOrTree(entry)
  if not entry then return false end
  if entry.category == "crafting" then return true end
  -- dungeons/raids/world: expand bosses or BoE subgroups in mid
  if entry.category == "dungeons" or entry.category == "raids" or entry.category == "world" then return true end
  return false
end

local _BuildGroupList = UI.BuildGroupList
local _SelectEntry = UI.SelectEntry
local _SelectGroup = UI.SelectGroup
local _PaintMiddle = UI.PaintMiddle
local _GoBack = UI.GoBack

function UI:BuildMidTreeRows()
  local rows = {}
  local cat = self.state and self.state.category or (ns.UIState and ns.UIState.category)
  -- Access state via closure in parent – use ns._nav3_getState if set
  local state = ns._nav3_state
  if not state then
    -- fallback: try to rebuild from PaintMiddle expectations
    return nil
  end
  local entries = ns:GetCategoryEntries(state.category) or {}
  local expanded = ns.Nav3.expandedEntryId
  for _, e in ipairs(entries) do
    rows[#rows + 1] = { kind = "entry", entry = e, depth = 0 }
    if expanded and e.id == expanded and isCraftOrTree(e) then
      for _, g in ipairs(e.groups or {}) do
        local n = 0
        for _, it in ipairs(g.items or {}) do
          if tonumber(it.spellId) or tonumber(it.itemId or it.id) then n = n + 1 end
        end
        if n > 0 then
          rows[#rows + 1] = {
            kind = "group",
            entry = e,
            groupId = g.id,
            groupName = g.name,
            itemCount = n,
            depth = 1,
          }
        end
      end
    end
  end
  return rows
end

-- Hook: after parent UI creates frame, capture state table reference once.
local function captureState()
  if ns._nav3_state then return end
  -- Main-nav2 keeps state as upvalue; expose via UI.GetNavState if available
  if UI.GetNavState then
    ns._nav3_state = UI:GetNavState()
  end
end

function UI:SelectEntry(entryId, quiet)
  captureState()
  local entry = ns:GetEntry(entryId)
  if not entry then return end
  if not ns.Nav3.enabled or not isCraftOrTree(entry) then
    return _SelectEntry(self, entryId, quiet)
  end

  -- Toggle expand in mid; show first group items on right if expanding
  if ns.Nav3.expandedEntryId == entryId then
    -- already expanded: keep, just ensure entry selected
  else
    ns.Nav3.expandedEntryId = entryId
  end

  -- Use original to set state.entryId / header / groupList
  _SelectEntry(self, entryId, true)

  -- Nav3: skip right "groups" overview → either wait for subgroup or show all
  if self.SetRightMode then
    -- Prefer empty until subgroup clicked; show all recipes as fallback
    if self.SelectGroup then
      -- show all groups content directly (no intermediate list)
      _SelectGroup(self, nil, true) -- all groups items
    end
  end
  if self.PaintMiddle then self:PaintMiddle() end
  if not quiet and self.SaveMem then self:SaveMem() elseif not quiet then end
end

function UI:SelectMidGroup(entryId, groupId, quiet)
  if entryId and entryId ~= (ns._nav3_state and ns._nav3_state.entryId) then
    _SelectEntry(self, entryId, true)
    ns.Nav3.expandedEntryId = entryId
  end
  return _SelectGroup(self, groupId, quiet)
end

function UI:ToggleExpandEntry(entryId)
  if ns.Nav3.expandedEntryId == entryId then
    ns.Nav3.expandedEntryId = nil
  else
    ns.Nav3.expandedEntryId = entryId
  end
  if self.PaintMiddle then self:PaintMiddle() end
end

-- CraftingGroupLabel for effect names (already German in effects_v1)
function ns:CraftingGroupLabel(name)
  return name
end

ns.Nav3.ready = true

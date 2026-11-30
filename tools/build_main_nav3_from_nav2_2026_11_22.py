"""Create UI/Main-nav3-dyn.lua from Main-nav2-dyn-boss.lua with expandable mid tree."""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
src = (ROOT / "UI" / "Main-nav2-dyn-boss.lua").read_text(encoding="utf-8")
out = ROOT / "UI" / "Main-nav3-dyn.lua"

src = src.replace(
    "TOXIQLOOT UI – Main-nav2-dyn with right-aligned Forever/classic drop %.",
    "TOXIQLOOT UI – Navigation 3.0 expandable mid tree (from nav2-dyn-boss).",
)

m = re.search(r"local state = \{[\s\S]*?\n\}", src)
if not m:
    raise SystemExit("state table not found")
state_block = m.group(0)
if "expandedEntryId" not in state_block:
    state_block2 = state_block.replace(
        "local state = {",
        "local state = {\n  expandedEntryId = nil, -- Nav3: one expanded entry in mid",
        1,
    )
    src = src.replace(state_block, state_block2, 1)

paint_fn = r'''function UI:PaintMiddle()
  local entries = ns:GetCategoryEntries(state.category)
  -- Nav3: flatten entries + expanded subgroups for crafting/dungeons/raids
  local flat = {}
  for _, e in ipairs(entries or {}) do
    flat[#flat + 1] = { kind = "entry", entry = e }
    local expand = (state.expandedEntryId == e.id)
    if expand and e.groups and (e.category == "crafting" or e.category == "dungeons" or e.category == "raids") then
      for _, g in ipairs(e.groups) do
        local n = 0
        for _, it in ipairs(g.items or {}) do
          if tonumber(it.spellId) or tonumber(it.itemId or it.id) then n = n + 1 end
        end
        if n > 0 then
          flat[#flat + 1] = { kind = "group", entry = e, group = g, itemCount = n }
        end
      end
    end
  end
  state.mid = flat
  local vis = visM()
  ensureMid(vis)
  for i = 1, #midRows do midRows[i]:Hide() end
  for i = 1, vis do
    local row = flat[state.midOff + i]
    local b = midRows[i]
    if row and b then
      b:Show()
      if row.kind == "entry" then
        local e = row.entry
        b.entryId = e.id
        b.groupId = nil
        b.rowKind = "entry"
        local mark = (state.expandedEntryId == e.id) and "|cff33ff99▼|r " or "|cff888888▶|r "
        local label = mark .. (e.name or e.id)
        if e.level then
          label = string.format("%s |cff666666%d–%d|r", label, e.level[1], e.level[2])
        end
        b.text:SetText(label)
        local on = (e.id == state.entryId)
        b:SetBackdropColor(on and 0.2 or 1, on and 0.45 or 1, on and 0.3 or 1, on and 0.35 or 0.04)
      else
        local g = row.group
        b.entryId = row.entry.id
        b.groupId = g.id
        b.rowKind = "group"
        local gname = g.name or g.id
        if ns.CraftingGroupLabel then gname = ns:CraftingGroupLabel(gname) end
        b.text:SetText(string.format("    %s |cff888888(%d)|r", gname, row.itemCount or 0))
        local on = (row.entry.id == state.entryId and g.id == state.groupId)
        b:SetBackdropColor(on and 0.25 or 1, on and 0.4 or 1, on and 0.55 or 1, on and 0.4 or 0.03)
      end
    end
  end
  if midScroll then
    midScroll:SetRange(#flat, vis)
    midScroll:SetOffset(state.midOff or 0)
  end
end
'''

src2, n = re.subn(
    r"function UI:PaintMiddle\(\)[\s\S]*?\nend\n",
    paint_fn + "\n",
    src,
    count=1,
)
if n != 1:
    raise SystemExit(f"PaintMiddle replace failed n={n}")
src = src2

old_click = "if self.entryId then UI:SelectEntry(self.entryId) end"
new_click = """if self.rowKind == "group" and self.groupId then
        if self.entryId and self.entryId ~= state.entryId then
          state.expandedEntryId = self.entryId
          UI:SelectEntry(self.entryId, true)
        end
        UI:SelectGroup(self.groupId)
      elseif self.entryId then
        local e = ns:GetEntry(self.entryId)
        if e and (e.category == "crafting" or e.category == "dungeons" or e.category == "raids") then
          if state.expandedEntryId == self.entryId then
            state.expandedEntryId = nil
          else
            state.expandedEntryId = self.entryId
          end
        end
        UI:SelectEntry(self.entryId)
      end"""
if old_click not in src:
    raise SystemExit("mid click pattern not found")
src = src.replace(old_click, new_click)

old_sel = """  -- Right shows subgroup list (bosses / recipe groups). Mid stays on entries.
  self:SetRightMode("groups")
  if not quiet then saveMem() end
end"""
new_sel = """  -- Nav3: subgroups live in mid tree; right shows items (all groups until subgroup picked).
  local tree = entry.category == "crafting" or entry.category == "dungeons" or entry.category == "raids"
  if tree then
    if not state.expandedEntryId then state.expandedEntryId = entryId end
    self:SelectGroup(nil, true)
  else
    self:SetRightMode("groups")
  end
  self:PaintMiddle()
  if not quiet then saveMem() end
end"""
if old_sel not in src:
    raise SystemExit("SelectEntry tail not found")
src = src.replace(old_sel, new_sel, 1)

src = src.replace(
    "state.entryId, state.groupId = nil, nil",
    "state.entryId, state.groupId, state.expandedEntryId = nil, nil, nil",
)

out.write_text(src, encoding="utf-8")
print("wrote", out, "bytes", out.stat().st_size)


if __name__ == "__main__":
    pass

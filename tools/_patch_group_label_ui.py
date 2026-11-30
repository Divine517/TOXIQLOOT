# -*- coding: utf-8 -*-
"""Use CraftingGroupLabel when painting group list in Main-nav2-dyn.lua."""
from pathlib import Path

p = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\UI\Main-nav2-dyn.lua")
t = p.read_text(encoding="utf-8").replace("\r\n", "\n")

old = """    table.insert(list, {
      isAll = false,
      groupId = g.id,
      label = (g.name or g.id) .. suffix,
      status = g.status,
      itemCount = g.itemCount or 0,
    })
"""
new = """    local gname = g.name or g.id
    if ns.CraftingGroupLabel then gname = ns:CraftingGroupLabel(gname) end
    table.insert(list, {
      isAll = false,
      groupId = g.id,
      label = gname .. suffix,
      status = g.status,
      itemCount = g.itemCount or 0,
    })
"""
if old not in t:
    raise SystemExit("BuildGroupList insert not found")
t = t.replace(old, new, 1)

# Also header when selecting group — uses g.name from entry; SelectGroup looks up gname
old2 = """    local gname = groupId
    for _, g in ipairs(entry.groups or {}) do
      if g.id == groupId then gname = g.name break end
    end
"""
new2 = """    local gname = groupId
    for _, g in ipairs(entry.groups or {}) do
      if g.id == groupId then
        gname = g.name
        if ns.CraftingGroupLabel then gname = ns:CraftingGroupLabel(gname) end
        break
      end
    end
"""
if old2 not in t:
    raise SystemExit("SelectGroup gname not found")
t = t.replace(old2, new2, 1)

p.write_bytes(t.replace("\n", "\r\n").encode("utf-8"))
print("OK group labels in UI")

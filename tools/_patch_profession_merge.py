# -*- coding: utf-8 -*-
"""Patch Profession.lua to merge Forever overlay; patch TOC via build_toc markers."""
from pathlib import Path
import re

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")

# --- Profession.lua ---
prof = ROOT / "Services" / "Profession.lua"
text = prof.read_text(encoding="utf-8").replace("\r\n", "\n")

old_get = """function ns:GetProfessionSpell(spellId)
  spellId = tonumber(spellId)
  local db = ns.ProfessionDB and ns.ProfessionDB.spells
  return spellId and db and db[spellId] or nil
end
"""

new_get = """function ns:GetProfessionSpell(spellId)
  spellId = tonumber(spellId)
  if not spellId then return nil end
  local db = ns.ProfessionDB and ns.ProfessionDB.spells
  local row = db and db[spellId]
  if row then return row end
  local fdb = ns.ProfessionDB and ns.ProfessionDB.forever and ns.ProfessionDB.forever.spells
  return fdb and fdb[spellId] or nil
end
"""

if "ns.ProfessionDB.forever and ns.ProfessionDB.forever.spells" not in text:
    if old_get not in text:
        raise SystemExit("GetProfessionSpell not found")
    text = text.replace(old_get, new_get)
    print("OK GetProfessionSpell merge")
else:
    print("SKIP GetProfessionSpell")

old_mats_recipe = """    recipeItemId = ns.ProfessionDB and ns.ProfessionDB.recipeItemForSpell and ns.ProfessionDB.recipeItemForSpell[spellId],
"""
new_mats_recipe = """    recipeItemId = (ns.ProfessionDB and ns.ProfessionDB.recipeItemForSpell and ns.ProfessionDB.recipeItemForSpell[spellId])
      or (ns.ProfessionDB and ns.ProfessionDB.forever and ns.ProfessionDB.forever.recipeItemForSpell and ns.ProfessionDB.forever.recipeItemForSpell[spellId]),
"""
if "forever.recipeItemForSpell" not in text:
    if old_mats_recipe not in text:
        raise SystemExit("recipeItemId line not found")
    text = text.replace(old_mats_recipe, new_mats_recipe)
    print("OK recipeItem forever merge")
else:
    print("SKIP recipeItem")

prof.write_bytes(text.replace("\n", "\r\n").encode("utf-8"))

# --- TOC / build_toc.py ---
toc_py = ROOT / "tools" / "build_toc.py"
tp = toc_py.read_text(encoding="utf-8")
if "ProfessionDB_Forever.lua" not in tp:
    # insert after ProfessionDB.lua wherever listed
    if "Data/ProfessionDB.lua" in tp:
        tp = tp.replace("Data/ProfessionDB.lua", "Data/ProfessionDB.lua\nData/ProfessionDB_Forever.lua")
        # avoid double if already expanded oddly
        while "ProfessionDB_Forever.lua\nData/ProfessionDB_Forever.lua" in tp:
            tp = tp.replace("ProfessionDB_Forever.lua\nData/ProfessionDB_Forever.lua", "ProfessionDB_Forever.lua")
        toc_py.write_text(tp, encoding="utf-8")
        print("OK build_toc lists Forever overlay")
    else:
        print("WARN ProfessionDB.lua not in build_toc")
else:
    print("SKIP toc already has Forever")

# Direct TOC patch if present
for toc in ROOT.glob("*.toc"):
    t = toc.read_text(encoding="utf-8")
    if "ProfessionDB.lua" in t and "ProfessionDB_Forever.lua" not in t:
        t = t.replace("Data\\ProfessionDB.lua", "Data\\ProfessionDB.lua\r\nData\\ProfessionDB_Forever.lua")
        t = t.replace("Data/ProfessionDB.lua", "Data/ProfessionDB.lua\nData/ProfessionDB_Forever.lua")
        toc.write_text(t, encoding="utf-8")
        print("OK patched", toc.name)

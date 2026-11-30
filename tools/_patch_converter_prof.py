#!/usr/bin/env python3
"""Patch converter: crafting uses spellId; write_module supports spell rows."""
from __future__ import annotations

from pathlib import Path

p = Path(__file__).resolve().parents[1] / "tools" / "convert_atlasloot.py"
t = p.read_text(encoding="utf-8")

old_write = '''        for iid in g["items"]:
            lines.append(f'        {{ itemId = {iid}, status = "{g["status"]}" }},')'''

new_write = '''        for it in g["items"]:
            if isinstance(it, dict):
                if it.get("spellId"):
                    lines.append(
                        f'        {{ spellId = {it["spellId"]}, status = "{g["status"]}" }},'
                    )
                else:
                    lines.append(
                        f'        {{ itemId = {it.get("itemId", it)}, status = "{g["status"]}" }},'
                    )
            else:
                lines.append(f'        {{ itemId = {it}, status = "{g["status"]}" }},')'''

if old_write not in t:
    raise SystemExit("write_module items loop not found")
t = t.replace(old_write, new_write)

# After extract_groups in convert_file, if PROF_ITTYPE convert items to spellId dicts
old_conv = '''        groups, meta = extract_groups(block, set_db, shared)
        file_meta["sharedRefsUsed"].extend(meta["sharedRefs"])
        file_meta["expandedSets"] += meta["expandedSets"]
        file_meta["missingSets"].extend(meta["missingSets"])
        has_loot = any(g["items"] for g in groups)
        status = "confirmed" if has_loot else "incomplete"
        cats.append(
            {
                "id": key,
                "category": classify(block, default_cat, key),
                "name": parse_name(block, key),
                "level": parse_level(block),
                "status": status,
                "source": "AtlasLoot Classic Forever (GPLv2)",
                "groups": groups,
            }
        )'''

new_conv = '''        groups, meta = extract_groups(block, set_db, shared)
        file_meta["sharedRefsUsed"].extend(meta["sharedRefs"])
        file_meta["expandedSets"] += meta["expandedSets"]
        file_meta["missingSets"].extend(meta["missingSets"])
        # Crafting PROF_ITTYPE rows are spell IDs, not item IDs
        if "PROF_ITTYPE" in header_portion(block) or (
            default_cat == "crafting" and "PROF_ITTYPE" in block[:800]
        ):
            for g in groups:
                g["items"] = [
                    {"spellId": iid} if isinstance(iid, int) else iid for iid in g["items"]
                ]
        has_loot = any(g["items"] for g in groups)
        status = "confirmed" if has_loot else "incomplete"
        cats.append(
            {
                "id": key,
                "category": classify(block, default_cat, key),
                "name": parse_name(block, key),
                "level": parse_level(block),
                "status": status,
                "source": "AtlasLoot Classic Forever (GPLv2)",
                "groups": groups,
            }
        )'''

if old_conv not in t:
    raise SystemExit("convert_file block not found")
t = t.replace(old_conv, new_conv)

# Fix stats counting for dict items
old_stats = '''            for iid in g["items"]:
                st["itemLinks"] += 1
                st["uniqueItems"].add(iid)
                unique_global.add(iid)'''
new_stats = '''            for iid in g["items"]:
                st["itemLinks"] += 1
                if isinstance(iid, dict):
                    keyid = iid.get("spellId") or iid.get("itemId")
                else:
                    keyid = iid
                if keyid is not None:
                    st["uniqueItems"].add(keyid)
                    unique_global.add(keyid)'''
if old_stats not in t:
    raise SystemExit("stats loop not found")
t = t.replace(old_stats, new_stats)

p.write_text(t, encoding="utf-8")
print("converter patched for profession spellIds")

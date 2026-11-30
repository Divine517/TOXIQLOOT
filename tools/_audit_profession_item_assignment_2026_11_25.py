# -*- coding: utf-8 -*-
"""Full audit: every craft itemId ↔ profession assignment across ProfessionDB + effects_v1.

Writes JSON + Markdown report under docs/. Does not invent IDs.
"""
from __future__ import annotations

import json
import re
from collections import Counter, defaultdict
from datetime import date
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TODAY = date.today().isoformat()
OUT_JSON = ROOT / "docs" / f"_audit_profession_item_assignment_{TODAY.replace('-', '')}.json"
OUT_MD = ROOT / "docs" / f"TOXIQLOOT-BERUF-ITEM-ZUORDNUNG-AUDIT-{TODAY}.md"

# Classic skill line / ProfessionDB.prof codes used in this addon
# Must match Services/Profession.lua PROF_NAMES
PROF_NAMES = {
    1: "Erste Hilfe",
    2: "Schmiedekunst",
    3: "Lederverarbeitung",
    4: "Alchemie",
    5: "Kräuterkunde",
    6: "Kochkunst",
    7: "Bergbau",
    8: "Schneiderei",
    9: "Ingenieurskunst",
    10: "Verzauberkunst",
    11: "Angeln",
    12: "Kürschnerei",
    13: "Schurken-Gifte",
}

# Active TOC craft entry id → expected ProfessionDB.prof id(s)
# Filled after scanning ProfessionDB majority per entry.
ENTRY_FILES = {
    "Alchemy": "Data/Crafting/Alchemy_effects_v1.lua",
    "Blacksmithing": "Data/Crafting/Blacksmithing_effects_v1.lua",
    "Cooking": "Data/Crafting/Cooking_effects_v1.lua",
    "Enchanting": "Data/Crafting/Enchanting_effects_v1.lua",
    "Engineering": "Data/Crafting/Engineering_effects_v1.lua",
    "FirstAid": "Data/Crafting/FirstAid_effects_v1.lua",
    "Fishing": "Data/Crafting/Fishing_effects_v1.lua",
    "Herbalism": "Data/Crafting/Herbalism_effects_v1.lua",
    "Leatherworking": "Data/Crafting/Leatherworking_effects_v1.lua",
    "Mining": "Data/Crafting/Mining_effects_v1.lua",
    "RoguePoisons": "Data/Crafting/RoguePoisons_effects_v1.lua",
    "Skinning": "Data/Crafting/Skinning_effects_v1.lua",
    "Tailoring": "Data/Crafting/Tailoring_effects_v1.lua",
}


def load_spell_db() -> dict[int, dict]:
    """spellId -> {itemId, prof, sources[]} – nested mats={} safe."""
    out: dict[int, dict] = {}
    pat = re.compile(
        r"[PF]\[(\d+)\]\s*=\s*\{\s*itemId\s*=\s*(-?\d+)\s*,\s*prof\s*=\s*(\d+)"
    )
    for label, path in (
        ("classic", ROOT / "Data/ProfessionDB.lua"),
        ("forever", ROOT / "Data/ProfessionDB_Forever.lua"),
    ):
        if not path.exists():
            continue
        text = path.read_text(encoding="utf-8", errors="replace")
        for m in pat.finditer(text):
            sid = int(m.group(1))
            iid = int(m.group(2))
            prof = int(m.group(3))
            prev = out.get(sid)
            if prev is None:
                out[sid] = {"itemId": iid, "prof": prof, "sources": [label]}
            elif label == "forever":
                out[sid] = {
                    "itemId": iid,
                    "prof": prof,
                    "sources": sorted(set(prev["sources"] + [label])),
                    "classicItemId": prev["itemId"],
                    "classicProf": prev["prof"],
                }
            else:
                prev["sources"] = sorted(set(prev["sources"] + [label]))
    return out


def parse_effects(path: Path, entry_id: str) -> list[dict]:
    """Extract every spell/item row from an effects_v1 entry file."""
    text = path.read_text(encoding="utf-8", errors="replace")
    rows = []
    # Capture group context roughly: last seen group id before item
    group_id = None
    group_name = None
    for line in text.splitlines():
        gm = re.search(r'id\s*=\s*"([^"]+)"\s*,\s*$', line) or re.search(
            r'id\s*=\s*"([^"]+)"\s*,', line
        )
        nm = re.search(r'name\s*=\s*"([^"]+)"', line)
        # Heuristic: group blocks have items = {
        if 'id = "' in line and "spellId" not in line and "itemId" not in line:
            # could be entry or group
            m = re.search(r'id\s*=\s*"([^"]+)"', line)
            if m and m.group(1) != entry_id:
                group_id = m.group(1)
        if nm and "spellId" not in line:
            # keep latest name as group name when not on item line
            if "spellId" not in line and "itemId" not in line:
                group_name = nm.group(1)

        sm = re.search(r"spellId\s*=\s*(\d+)", line)
        if not sm:
            continue
        spell_id = int(sm.group(1))
        im = re.search(r"itemId\s*=\s*(-?\d+)", line)
        item_id = int(im.group(1)) if im else None
        rows.append(
            {
                "entryId": entry_id,
                "groupId": group_id,
                "groupName": group_name,
                "spellId": spell_id,
                "itemId": item_id,
                "file": str(path.relative_to(ROOT)).replace("\\", "/"),
            }
        )
    return rows


def infer_entry_prof_map(spell_db: dict[int, dict], effects: list[dict]) -> dict[str, int]:
    """Majority ProfessionDB.prof per craft entry."""
    votes: dict[str, Counter] = defaultdict(Counter)
    for r in effects:
        info = spell_db.get(r["spellId"])
        if not info:
            continue
        votes[r["entryId"]][info["prof"]] += 1
    return {eid: c.most_common(1)[0][0] for eid, c in votes.items() if c}


def main() -> None:
    spell_db = load_spell_db()
    print(f"ProfessionDB spells: {len(spell_db)}")

    effects: list[dict] = []
    for entry_id, rel in ENTRY_FILES.items():
        path = ROOT / rel
        if not path.exists():
            print("MISSING", rel)
            continue
        rows = parse_effects(path, entry_id)
        effects.extend(rows)
        print(f"  {entry_id}: {len(rows)} rows")

    entry_prof = infer_entry_prof_map(spell_db, effects)
    # Invert for naming
    prof_to_entries: dict[int, list[str]] = defaultdict(list)
    for e, p in entry_prof.items():
        prof_to_entries[p].append(e)

    # --- Issue buckets ---
    missing_in_db: list[dict] = []
    entry_vs_db_prof: list[dict] = []  # effects entry majority ≠ spell.prof
    effects_item_vs_db_item: list[dict] = []  # effects itemId ≠ DB created itemId
    db_item_zero: list[dict] = []  # enchant-like (itemId 0) but effects has item
    multi_entry_same_spell: dict[int, list[str]] = defaultdict(list)
    multi_prof_same_item: dict[int, set[int]] = defaultdict(set)

    spell_seen_entries: dict[int, set[str]] = defaultdict(set)

    for r in effects:
        sid = r["spellId"]
        spell_seen_entries[sid].add(r["entryId"])
        info = spell_db.get(sid)
        if not info:
            missing_in_db.append(r)
            continue
        expected = entry_prof.get(r["entryId"])
        if expected is not None and info["prof"] != expected:
            entry_vs_db_prof.append(
                {
                    **r,
                    "dbProf": info["prof"],
                    "entryExpectedProf": expected,
                    "dbItemId": info["itemId"],
                    "dbProfName": PROF_NAMES.get(info["prof"], f"prof{info['prof']}"),
                    "entryExpectedName": next(
                        (e for e, p in entry_prof.items() if p == info["prof"]), None
                    ),
                }
            )
        db_iid = info["itemId"]
        if r["itemId"] is not None and db_iid > 0 and r["itemId"] != db_iid:
            effects_item_vs_db_item.append(
                {
                    **r,
                    "dbItemId": db_iid,
                    "dbProf": info["prof"],
                }
            )
        if db_iid == 0 and r["itemId"] and r["itemId"] > 0:
            db_item_zero.append({**r, "dbProf": info["prof"]})
        if db_iid > 0:
            multi_prof_same_item[db_iid].add(info["prof"])

    for sid, entries in spell_seen_entries.items():
        if len(entries) > 1:
            multi_entry_same_spell[sid] = sorted(entries)

    # Item → all spells/profs from DB (complete inventory of craft items)
    item_index: dict[int, list[dict]] = defaultdict(list)
    for sid, info in spell_db.items():
        iid = info["itemId"]
        if iid and iid > 0:
            item_index[iid].append(
                {
                    "spellId": sid,
                    "prof": info["prof"],
                    "sources": info.get("sources", []),
                }
            )

    items_multi_prof = {
        iid: sorted({x["prof"] for x in rows})
        for iid, rows in item_index.items()
        if len({x["prof"] for x in rows}) > 1
    }

    # Effects coverage: craft items in DB for a prof that never appear in that entry's effects
    # (informative, not necessarily a bug – effects may category-filter)
    db_items_by_prof: dict[int, set[int]] = defaultdict(set)
    for iid, rows in item_index.items():
        for x in rows:
            db_items_by_prof[x["prof"]].add(iid)

    effects_items_by_entry: dict[str, set[int]] = defaultdict(set)
    effects_spells_by_entry: dict[str, set[int]] = defaultdict(set)
    for r in effects:
        effects_spells_by_entry[r["entryId"]].add(r["spellId"])
        info = spell_db.get(r["spellId"])
        iid = r["itemId"]
        if iid and iid > 0:
            effects_items_by_entry[r["entryId"]].add(iid)
        elif info and info["itemId"] > 0:
            effects_items_by_entry[r["entryId"]].add(info["itemId"])

    # For each entry: DB items with matching majority prof not shown in effects
    missing_from_effects: dict[str, list[int]] = {}
    for entry_id, prof in entry_prof.items():
        shown = effects_items_by_entry.get(entry_id, set())
        db_items = db_items_by_prof.get(prof, set())
        # Only flag items that have at least one spell with this prof AND that spell is also
        # absent from effects – use spell coverage instead for precision
        missing_spells = []
        for sid, info in spell_db.items():
            if info["prof"] != prof:
                continue
            if sid not in effects_spells_by_entry.get(entry_id, set()):
                if info["itemId"] and info["itemId"] > 0:
                    missing_spells.append((sid, info["itemId"]))
        missing_from_effects[entry_id] = missing_spells

    # Classic vs Forever prof conflicts on same spell
    forever_prof_flip = []
    for sid, info in spell_db.items():
        if "classicProf" in info and info["classicProf"] != info["prof"]:
            forever_prof_flip.append(
                {
                    "spellId": sid,
                    "itemId": info["itemId"],
                    "classicProf": info["classicProf"],
                    "foreverProf": info["prof"],
                }
            )

    # Summaries
    summary = {
        "date": TODAY,
        "spellDbCount": len(spell_db),
        "uniqueCraftItems": len(item_index),
        "effectsRows": len(effects),
        "effectsUniqueSpells": len(spell_seen_entries),
        "entryProfMajority": {k: {"prof": v, "name": PROF_NAMES.get(v, f"prof{v}")} for k, v in sorted(entry_prof.items())},
        "counts": {
            "missingInProfessionDB": len(missing_in_db),
            "entryVsDbProfMismatch": len(entry_vs_db_prof),
            "effectsItemVsDbItem": len(effects_item_vs_db_item),
            "dbItemZeroButEffectsItem": len(db_item_zero),
            "spellsInMultipleEntries": len(multi_entry_same_spell),
            "itemsWithMultipleProfsInDb": len(items_multi_prof),
            "foreverProfFlips": len(forever_prof_flip),
        },
    }

    # Sample / full lists (cap huge lists in MD but full in JSON)
    report = {
        "summary": summary,
        "missingInProfessionDB": missing_in_db,
        "entryVsDbProfMismatch": entry_vs_db_prof,
        "effectsItemVsDbItem": effects_item_vs_db_item,
        "dbItemZeroButEffectsItem": db_item_zero,
        "spellsInMultipleEntries": {str(k): v for k, v in sorted(multi_entry_same_spell.items())},
        "itemsMultiProf": {str(k): v for k, v in sorted(items_multi_prof.items())},
        "foreverProfFlips": forever_prof_flip,
        "missingFromEffectsCounts": {k: len(v) for k, v in missing_from_effects.items()},
        "missingFromEffectsSamples": {
            k: [{"spellId": s, "itemId": i} for s, i in v[:40]]
            for k, v in missing_from_effects.items()
        },
        "missingFromEffectsFull": {
            k: [{"spellId": s, "itemId": i} for s, i in v]
            for k, v in missing_from_effects.items()
        },
        "effectsPerEntry": {
            eid: {
                "rows": sum(1 for r in effects if r["entryId"] == eid),
                "uniqueSpells": len(effects_spells_by_entry.get(eid, ())),
                "uniqueItems": len(effects_items_by_entry.get(eid, ())),
            }
            for eid in ENTRY_FILES
        },
        "allCraftItemIds": sorted(item_index.keys()),
        "profNameGuess": PROF_NAMES,
    }

    OUT_JSON.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    print("WROTE", OUT_JSON)

    # Markdown report
    lines = []
    lines.append(f"# TOXIQLOOT – Beruf ↔ Item-Zuordnung Audit ({TODAY})")
    lines.append("")
    lines.append("Vollständiger Abgleich aller Craft-`itemId`s aus `ProfessionDB` / `ProfessionDB_Forever` gegen die aktiven TOC-Berufsdaten `*_effects_v1.lua`.")
    lines.append("")
    lines.append("## Kurzfazit")
    lines.append("")
    c = summary["counts"]
    lines.append(
        f"- ProfessionDB: **{summary['spellDbCount']}** Spells, **{summary['uniqueCraftItems']}** eindeutige Item-IDs (itemId > 0)."
    )
    lines.append(
        f"- Effects_v1: **{summary['effectsRows']}** Rezeptzeilen, **{summary['effectsUniqueSpells']}** eindeutige Spells."
    )
    lines.append(
        f"- **Schwere Abweichungen Entry↔DB-Beruf:** {c['entryVsDbProfMismatch']}"
    )
    lines.append(
        f"- **Effects-itemId ≠ DB-itemId:** {c['effectsItemVsDbItem']}"
    )
    lines.append(
        f"- **Spell fehlt in ProfessionDB:** {c['missingInProfessionDB']}"
    )
    lines.append(
        f"- **Gleiches Item, mehrere Berufe in DB:** {c['itemsWithMultipleProfsInDb']}"
    )
    lines.append(
        f"- **Spell in mehreren Berufs-Entries:** {c['spellsInMultipleEntries']}"
    )
    lines.append("")
    lines.append("## Entry → Mehrheits-`prof` (aus ProfessionDB)")
    lines.append("")
    lines.append("| Entry | prof | Deutung |")
    lines.append("|---|---:|---|")
    for eid, meta in summary["entryProfMajority"].items():
        lines.append(f"| {eid} | {meta['prof']} | {meta['name']} |")
    lines.append("")
    lines.append("## Effects je Beruf")
    lines.append("")
    lines.append("| Entry | Zeilen | Spells | Items | Spells in DB-prof aber nicht in Effects* |")
    lines.append("|---|---:|---:|---:|---:|")
    for eid in ENTRY_FILES:
        ep = report["effectsPerEntry"][eid]
        miss = report["missingFromEffectsCounts"].get(eid, 0)
        lines.append(
            f"| {eid} | {ep['rows']} | {ep['uniqueSpells']} | {ep['uniqueItems']} | {miss} |"
        )
    lines.append("")
    lines.append("\\* „nicht in Effects“ heißt: Spell existiert in ProfessionDB mit dem Mehrheits-`prof` dieses Entry, kommt aber in der TOC-Effects-Datei nicht vor. Das kann absichtlich sein (andere Kategoriequellen) oder eine Lücke.")
    lines.append("")

    def dump_table(title: str, rows: list[dict], cols: list[tuple[str, str]], limit: int = 80):
        lines.append(f"## {title}")
        lines.append("")
        if not rows:
            lines.append("_Keine Treffer._")
            lines.append("")
            return
        lines.append(f"Anzahl: **{len(rows)}**" + (f" (erste {limit} gezeigt)" if len(rows) > limit else ""))
        lines.append("")
        lines.append("| " + " | ".join(h for h, _ in cols) + " |")
        lines.append("|" + "|".join(["---"] * len(cols)) + "|")
        for r in rows[:limit]:
            lines.append("| " + " | ".join(str(r.get(k, "")) for _, k in cols) + " |")
        lines.append("")

    dump_table(
        "A) Spell in Effects, aber nicht in ProfessionDB",
        missing_in_db,
        [("Entry", "entryId"), ("Gruppe", "groupId"), ("spellId", "spellId"), ("itemId", "itemId")],
    )
    dump_table(
        "B) Effects-Entry-Beruf ≠ ProfessionDB.prof (falsche Zuordnung / Overlay)",
        entry_vs_db_prof,
        [
            ("Entry", "entryId"),
            ("Gruppe", "groupId"),
            ("spellId", "spellId"),
            ("itemId", "itemId"),
            ("DB-prof", "dbProf"),
            ("DB-Beruf", "dbProfName"),
            ("erwartet", "entryExpectedProf"),
            ("DB-item", "dbItemId"),
        ],
        limit=120,
    )
    dump_table(
        "C) Effects-itemId ≠ ProfessionDB.itemId",
        effects_item_vs_db_item,
        [
            ("Entry", "entryId"),
            ("spellId", "spellId"),
            ("Effects-item", "itemId"),
            ("DB-item", "dbItemId"),
            ("DB-prof", "dbProf"),
        ],
        limit=120,
    )
    dump_table(
        "D) DB itemId=0 (kein Create-Item), Effects hat trotzdem itemId",
        db_item_zero,
        [("Entry", "entryId"), ("spellId", "spellId"), ("Effects-item", "itemId"), ("DB-prof", "dbProf")],
    )

    lines.append("## E) Item-IDs mit mehreren `prof` in ProfessionDB")
    lines.append("")
    if not items_multi_prof:
        lines.append("_Keine Treffer._")
    else:
        lines.append(f"Anzahl: **{len(items_multi_prof)}** (jede ID gelistet)")
        lines.append("")
        lines.append("| itemId | prof-Werte |")
        lines.append("|---:|---|")
        for iid, profs in sorted(items_multi_prof.items()):
            lines.append(f"| {iid} | {', '.join(str(p) for p in profs)} |")
    lines.append("")

    lines.append("## F) Spells, die in mehreren Berufs-Entries vorkommen")
    lines.append("")
    if not multi_entry_same_spell:
        lines.append("_Keine Treffer._")
    else:
        lines.append(f"Anzahl: **{len(multi_entry_same_spell)}**")
        lines.append("")
        lines.append("| spellId | Entries |")
        lines.append("|---:|---|")
        for sid, ents in sorted(multi_entry_same_spell.items())[:100]:
            lines.append(f"| {sid} | {', '.join(ents)} |")
    lines.append("")

    lines.append("## G) Forever-Overlay ändert `prof` gegenüber Classic")
    lines.append("")
    if not forever_prof_flip:
        lines.append("_Keine Treffer._")
    else:
        lines.append(f"Anzahl: **{len(forever_prof_flip)}**")
        lines.append("")
        lines.append("| spellId | itemId | classicProf | foreverProf |")
        lines.append("|---:|---:|---:|---:|")
        for r in forever_prof_flip[:80]:
            lines.append(
                f"| {r['spellId']} | {r['itemId']} | {r['classicProf']} | {r['foreverProf']} |"
            )
    lines.append("")

    lines.append("## Rohdaten")
    lines.append("")
    lines.append(f"- Vollständige JSON (alle Item-IDs, volle Mismatch-Listen): `{OUT_JSON.relative_to(ROOT).as_posix()}`")
    lines.append(f"- Eindeutige Craft-Item-IDs gesamt: **{len(item_index)}** (Feld `allCraftItemIds` in JSON)")
    lines.append("")
    lines.append("## Methode")
    lines.append("")
    lines.append("1. Alle `P[spell]` / `F[spell]` aus ProfessionDB + Forever parsen (`itemId`, `prof`).")
    lines.append("2. Alle Rezeptzeilen aus den 13 TOC-`*_effects_v1.lua` parsen.")
    lines.append("3. Pro Entry Mehrheits-`prof` aus DB bestimmen; jede Zeile dagegen prüfen.")
    lines.append("4. Item-IDs: Effects vs DB; Mehrfach-`prof` pro Item; Spell in mehreren Entries.")
    lines.append("5. Keine IDs erfunden – nur vorhandene Dateiinhalte.")
    lines.append("")

    OUT_MD.write_text("\n".join(lines), encoding="utf-8")
    print("WROTE", OUT_MD)
    print("SUMMARY", json.dumps(c, indent=2))


if __name__ == "__main__":
    main()

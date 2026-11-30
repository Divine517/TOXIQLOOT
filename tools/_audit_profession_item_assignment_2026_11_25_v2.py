# -*- coding: utf-8 -*-
"""v2: Full item-centric audit – every craft itemId ↔ profession assignment.

Sources:
  - Data/ProfessionDB.lua + ProfessionDB_Forever.lua (spell → itemId, prof)
  - Data/Crafting/*_effects_v1.lua (TOC-active UI placement)

PROF codes = Services/Profession.lua.
"""
from __future__ import annotations

import json
import re
from collections import Counter, defaultdict
from datetime import date
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TODAY = date.today().isoformat()
TAG = TODAY.replace("-", "")
OUT_JSON = ROOT / "docs" / f"_audit_profession_item_assignment_{TAG}_v2.json"
OUT_MD = ROOT / "docs" / f"TOXIQLOOT-BERUF-ITEM-ZUORDNUNG-AUDIT-{TODAY}-v2.md"
OUT_ITEMS = ROOT / "docs" / f"_audit_profession_all_item_ids_{TAG}.txt"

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

ENTRY_TO_PROF = {
    "FirstAid": 1,
    "Blacksmithing": 2,
    "Leatherworking": 3,
    "Alchemy": 4,
    "Herbalism": 5,
    "Cooking": 6,
    "Mining": 7,
    "Tailoring": 8,
    "Engineering": 9,
    "Enchanting": 10,
    "Fishing": 11,
    "Skinning": 12,
    "RoguePoisons": 13,
}


def load_spell_db() -> dict[int, dict]:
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
            sid, iid, prof = int(m.group(1)), int(m.group(2)), int(m.group(3))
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
    text = path.read_text(encoding="utf-8", errors="replace")
    rows = []
    group_id = None
    group_name = None
    for line in text.splitlines():
        if "spellId" not in line:
            m = re.search(r'id\s*=\s*"([^"]+)"', line)
            if m and m.group(1) != entry_id:
                group_id = m.group(1)
            nm = re.search(r'name\s*=\s*"([^"]+)"', line)
            if nm:
                group_name = nm.group(1)
            continue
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
            }
        )
    return rows


def pname(prof: int | None) -> str:
    if prof is None:
        return "?"
    return PROF_NAMES.get(prof, f"prof{prof}")


def main() -> None:
    spell_db = load_spell_db()
    effects: list[dict] = []
    for entry_id, rel in ENTRY_FILES.items():
        path = ROOT / rel
        if not path.exists():
            continue
        effects.extend(parse_effects(path, entry_id))
        print(entry_id, "rows", sum(1 for r in effects if r["entryId"] == entry_id))

    # Resolve display itemId per effects row (effects field or DB)
    for r in effects:
        info = spell_db.get(r["spellId"])
        resolved = r["itemId"]
        if (resolved is None or resolved <= 0) and info and info["itemId"] > 0:
            resolved = info["itemId"]
        r["resolvedItemId"] = resolved if resolved and resolved > 0 else None
        r["db"] = info

    # --- Item index from DB (every craft item) ---
    item_db: dict[int, dict] = {}
    for sid, info in spell_db.items():
        iid = info["itemId"]
        if not iid or iid <= 0:
            continue
        slot = item_db.setdefault(
            iid, {"itemId": iid, "profs": set(), "spells": [], "sources": set()}
        )
        slot["profs"].add(info["prof"])
        slot["spells"].append(sid)
        slot["sources"].update(info.get("sources") or [])

    # --- Where each item appears in effects UI ---
    item_ui: dict[int, dict] = defaultdict(lambda: {"entries": set(), "rows": []})
    for r in effects:
        iid = r["resolvedItemId"]
        if not iid:
            continue
        item_ui[iid]["entries"].add(r["entryId"])
        item_ui[iid]["rows"].append(r)

    # --- Mismatch: spell.prof ≠ ENTRY_TO_PROF[entry] ---
    wrong_entry_for_spell = []
    for r in effects:
        info = r["db"]
        if not info:
            continue
        want = ENTRY_TO_PROF.get(r["entryId"])
        if want is not None and info["prof"] != want:
            wrong_entry_for_spell.append(
                {
                    "entryId": r["entryId"],
                    "groupId": r["groupId"],
                    "spellId": r["spellId"],
                    "itemId": r["resolvedItemId"],
                    "dbProf": info["prof"],
                    "dbProfName": pname(info["prof"]),
                    "entryProf": want,
                    "entryProfName": pname(want),
                    "correctEntry": next(
                        (e for e, p in ENTRY_TO_PROF.items() if p == info["prof"]), None
                    ),
                }
            )

    # --- Item appears under entry whose prof is not among DB profs for that item ---
    wrong_ui_placement = []
    for iid, ui in item_ui.items():
        db = item_db.get(iid)
        if not db:
            continue  # effects-only Forever item without ProfessionDB row
        for entry in sorted(ui["entries"]):
            want = ENTRY_TO_PROF.get(entry)
            if want is None:
                continue
            if want not in db["profs"]:
                wrong_ui_placement.append(
                    {
                        "itemId": iid,
                        "shownUnder": entry,
                        "shownProf": want,
                        "shownProfName": pname(want),
                        "dbProfs": sorted(db["profs"]),
                        "dbProfNames": [pname(p) for p in sorted(db["profs"])],
                        "dbSpells": db["spells"][:8],
                    }
                )

    # --- Effects spell missing from ProfessionDB ---
    missing_db = [r for r in effects if r["db"] is None]
    missing_by_entry = Counter(r["entryId"] for r in missing_db)
    missing_items = sorted(
        {r["resolvedItemId"] for r in missing_db if r["resolvedItemId"]}
    )

    # --- Effects itemId ≠ DB itemId for same spell ---
    item_field_mismatch = []
    for r in effects:
        info = r["db"]
        if not info or not r["itemId"] or r["itemId"] <= 0:
            continue
        if info["itemId"] > 0 and r["itemId"] != info["itemId"]:
            item_field_mismatch.append(
                {
                    "entryId": r["entryId"],
                    "spellId": r["spellId"],
                    "effectsItemId": r["itemId"],
                    "dbItemId": info["itemId"],
                    "dbProf": info["prof"],
                }
            )

    # --- Same spell in multiple entries ---
    spell_entries: dict[int, set[str]] = defaultdict(set)
    for r in effects:
        spell_entries[r["spellId"]].add(r["entryId"])
    multi_spell = {s: sorted(e) for s, e in spell_entries.items() if len(e) > 1}

    # --- Same item in multiple entries (UI) ---
    multi_ui_item = {
        iid: sorted(v["entries"])
        for iid, v in item_ui.items()
        if len(v["entries"]) > 1
    }

    # --- DB items with multiple profs ---
    multi_db_prof = {
        iid: sorted(v["profs"]) for iid, v in item_db.items() if len(v["profs"]) > 1
    }

    # --- Coverage: DB spells per entry-prof not in that entry's effects ---
    effects_spells_by_entry = defaultdict(set)
    for r in effects:
        effects_spells_by_entry[r["entryId"]].add(r["spellId"])
    db_not_in_effects = {}
    for entry, prof in ENTRY_TO_PROF.items():
        miss = []
        for sid, info in spell_db.items():
            if info["prof"] != prof:
                continue
            if sid in effects_spells_by_entry.get(entry, ()):
                continue
            if info["itemId"] and info["itemId"] > 0:
                miss.append({"spellId": sid, "itemId": info["itemId"]})
        db_not_in_effects[entry] = miss

    # Per-entry stats
    per_entry = {}
    for entry in ENTRY_FILES:
        rows = [r for r in effects if r["entryId"] == entry]
        with_db = [r for r in rows if r["db"]]
        without = [r for r in rows if not r["db"]]
        wrong = [w for w in wrong_entry_for_spell if w["entryId"] == entry]
        per_entry[entry] = {
            "rows": len(rows),
            "withDb": len(with_db),
            "missingDb": len(without),
            "wrongProfPlacement": len(wrong),
            "uniqueItems": len({r["resolvedItemId"] for r in rows if r["resolvedItemId"]}),
            "dbSpellsNotInEffects": len(db_not_in_effects.get(entry, [])),
        }

    summary = {
        "date": TODAY,
        "spellDbCount": len(spell_db),
        "uniqueDbCraftItems": len(item_db),
        "uniqueUiCraftItems": len(item_ui),
        "effectsRows": len(effects),
        "counts": {
            "wrongSpellProfVsEntry": len(wrong_entry_for_spell),
            "wrongItemUiPlacement": len(wrong_ui_placement),
            "effectsSpellMissingInDb": len(missing_db),
            "effectsOnlyItemIds": len(missing_items),
            "effectsItemFieldVsDb": len(item_field_mismatch),
            "spellsInMultipleEntries": len(multi_spell),
            "itemsInMultipleEntries": len(multi_ui_item),
            "itemsMultiProfInDb": len(multi_db_prof),
        },
        "perEntry": per_entry,
        "missingDbByEntry": dict(missing_by_entry),
    }

    report = {
        "summary": summary,
        "wrongSpellProfVsEntry": wrong_entry_for_spell,
        "wrongItemUiPlacement": wrong_ui_placement,
        "effectsSpellMissingInDb": [
            {
                "entryId": r["entryId"],
                "groupId": r["groupId"],
                "spellId": r["spellId"],
                "itemId": r["resolvedItemId"],
            }
            for r in missing_db
        ],
        "effectsOnlyItemIds": missing_items,
        "effectsItemFieldVsDb": item_field_mismatch,
        "spellsInMultipleEntries": {str(k): v for k, v in sorted(multi_spell.items())},
        "itemsInMultipleEntries": {str(k): v for k, v in sorted(multi_ui_item.items())},
        "itemsMultiProfInDb": {
            str(k): {"profs": v, "names": [pname(p) for p in v]}
            for k, v in sorted(multi_db_prof.items())
        },
        "dbSpellsNotInEffectsCounts": {k: len(v) for k, v in db_not_in_effects.items()},
        "dbSpellsNotInEffectsFull": db_not_in_effects,
        "allDbItemIds": sorted(item_db.keys()),
        "allUiItemIds": sorted(item_ui.keys()),
        "profNames": PROF_NAMES,
        "entryToProf": ENTRY_TO_PROF,
    }

    OUT_JSON.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    OUT_ITEMS.write_text(
        "\n".join(str(i) for i in sorted(set(item_db) | set(item_ui))) + "\n",
        encoding="utf-8",
    )

    # Markdown
    c = summary["counts"]
    L: list[str] = []
    L += [
        f"# TOXIQLOOT – Beruf ↔ Item-Zuordnung (Audit v2, {TODAY})",
        "",
        "## Kurzfazit",
        "",
        f"ProfessionDB kennt **{summary['spellDbCount']}** Spells und **{summary['uniqueDbCraftItems']}** Craft-Item-IDs. "
        f"Die TOC-Effects listen **{summary['effectsRows']}** Rezeptzeilen / **{summary['uniqueUiCraftItems']}** Item-IDs.",
        "",
        "### Was wirklich falsch zugeordnet wirkt",
        "",
        f"1. **{c['wrongSpellProfVsEntry']} Rezepte** stehen unter dem falschen Beruf in `*_effects_v1` "
        f"(ProfessionDB.prof ≠ Entry). Das sind vor allem **Schmiede-Panzer-Rezepte unter Lederverarbeitung**.",
        f"2. **{c['effectsSpellMissingInDb']} Rezeptzeilen** (Unique Items ohne DB: **{c['effectsOnlyItemIds']}**) "
        f"haben **keinen** ProfessionDB-Eintrag → Mats/Skill/Beruf aus DB fehlen; Zuordnung nur über den Effects-Entry.",
        f"3. **{c['itemsInMultipleEntries']} Items** und **{c['spellsInMultipleEntries']} Spells** erscheinen in **mehreren** Berufs-Entries (Doppelung/Kategorie-Schnitt).",
        f"4. **{c['itemsMultiProfInDb']} Items** haben in der DB selbst **mehrere** `prof`-Werte (oft Tränke Erste-Hilfe↔Alchemie oder Barren Alchemie↔Bergbau) – Daten-Doppel, nicht zwingend UI-Bug.",
        f"5. Effects-`itemId` weicht von DB nur in **{c['effectsItemFieldVsDb']}** Fall(en) ab.",
        "",
        "> Dein Eindruck „viel falsch“ trifft **teilweise** zu: die klaren Falschplatzierungen sind wenige, aber sichtbar (LW↔BS). "
        "Der größere Berg ist **Abdeckungs-Lücke** (Forever-Effects ohne ProfessionDB) und **Doppelplatzierung**, nicht flächendeckend vertauschte Berufe.",
        "",
        "## Berufscodes (Addon)",
        "",
        "| prof | Name | Entry |",
        "|---:|---|---|",
    ]
    for entry, prof in ENTRY_TO_PROF.items():
        L.append(f"| {prof} | {pname(prof)} | {entry} |")
    L += ["", "## Je Beruf", "", "| Entry | Zeilen | mit DB | ohne DB | Falsch-prof | Items | DB-Spells nicht in Effects |", "|---|---:|---:|---:|---:|---:|---:|"]
    for entry, st in per_entry.items():
        L.append(
            f"| {entry} | {st['rows']} | {st['withDb']} | {st['missingDb']} | {st['wrongProfPlacement']} | {st['uniqueItems']} | {st['dbSpellsNotInEffects']} |"
        )

    def table(title: str, rows: list[dict], cols: list[tuple[str, str]], limit: int = 200):
        L.append("")
        L.append(f"## {title}")
        L.append("")
        if not rows:
            L.append("_Keine Treffer._")
            return
        L.append(f"**{len(rows)}** Treffer" + (f" (Anzeige max. {limit})" if len(rows) > limit else "") + ".")
        L.append("")
        L.append("| " + " | ".join(h for h, _ in cols) + " |")
        L.append("|" + "|".join(["---"] * len(cols)) + "|")
        for r in rows[:limit]:
            L.append("| " + " | ".join(str(r.get(k, "")) for _, k in cols) + " |")

    table(
        "A) Falsch unter Beruf gehängt (spell.prof ≠ Entry)",
        wrong_entry_for_spell,
        [
            ("Entry (UI)", "entryId"),
            ("Gruppe", "groupId"),
            ("spellId", "spellId"),
            ("itemId", "itemId"),
            ("DB-Beruf", "dbProfName"),
            ("gehört zu Entry", "correctEntry"),
        ],
    )
    table(
        "B) Item-UI-Platzierung widerspricht DB-prof des Items",
        wrong_ui_placement,
        [
            ("itemId", "itemId"),
            ("gezeigt unter", "shownUnder"),
            ("DB-Berufe", "dbProfNames"),
            ("DB-Spells", "dbSpells"),
        ],
    )
    table(
        "C) Effects-itemId ≠ ProfessionDB.itemId",
        item_field_mismatch,
        [
            ("Entry", "entryId"),
            ("spellId", "spellId"),
            ("Effects", "effectsItemId"),
            ("DB", "dbItemId"),
            ("DB-prof", "dbProf"),
        ],
    )

    L += ["", "## D) Spells in mehreren Entries", ""]
    if not multi_spell:
        L.append("_Keine._")
    else:
        L.append(f"**{len(multi_spell)}** Spells:")
        L.append("")
        L.append("| spellId | Entries |")
        L.append("|---:|---|")
        for sid, ents in sorted(multi_spell.items()):
            L.append(f"| {sid} | {', '.join(ents)} |")

    L += ["", "## E) Items in mehreren Entries (UI)", ""]
    if not multi_ui_item:
        L.append("_Keine._")
    else:
        L.append(f"**{len(multi_ui_item)}** Items (voll in JSON):")
        L.append("")
        L.append("| itemId | Entries |")
        L.append("|---:|---|")
        for iid, ents in sorted(multi_ui_item.items())[:120]:
            L.append(f"| {iid} | {', '.join(ents)} |")
        if len(multi_ui_item) > 120:
            L.append(f"| … | +{len(multi_ui_item) - 120} weitere in JSON |")

    L += ["", "## F) Items mit mehreren prof in ProfessionDB", ""]
    L.append("| itemId | profs | Namen |")
    L.append("|---:|---|---|")
    for iid, profs in sorted(multi_db_prof.items()):
        L.append(f"| {iid} | {profs} | {', '.join(pname(p) for p in profs)} |")

    L += [
        "",
        "## G) Effects ohne ProfessionDB (Abdeckungslücke)",
        "",
        f"**{len(missing_db)}** Zeilen / **{len(missing_items)}** Item-IDs. Nach Entry:",
        "",
    ]
    for entry, n in sorted(missing_by_entry.items(), key=lambda x: -x[1]):
        L.append(f"- {entry}: {n}")
    L += [
        "",
        "Diese Forever-/Spyglass-Rezepte erscheinen in der UI unter dem jeweiligen Beruf, "
        "haben aber **keine** `prof`/`mats`-Zeile in ProfessionDB – der Audit kann die Berufszugehörigkeit hier nicht gegen die DB gegenprüfen.",
        "",
        "Beispiele (erste 40):",
        "",
        "| Entry | Gruppe | spellId | itemId |",
        "|---|---|---:|---:|",
    ]
    for r in missing_db[:40]:
        L.append(
            f"| {r['entryId']} | {r['groupId']} | {r['spellId']} | {r['resolvedItemId'] or ''} |"
        )

    L += [
        "",
        "## Rohdaten / Vollständigkeit",
        "",
        f"- JSON (alle Listen + alle Item-IDs): `{OUT_JSON.relative_to(ROOT).as_posix()}`",
        f"- Flat-Liste aller gesehenen Item-IDs (DB ∪ UI): `{OUT_ITEMS.relative_to(ROOT).as_posix()}` "
        f"({len(set(item_db) | set(item_ui))} IDs)",
        f"- DB-Craft-Items: **{len(item_db)}** | UI-Items: **{len(item_ui)}** | nur UI ohne DB: **{len(set(item_ui) - set(item_db))}** | nur DB ohne UI-Effects: **{len(set(item_db) - set(item_ui))}**",
        "",
        "## Methode",
        "",
        "1. Jeden `P[spell]`/`F[spell]` mit `itemId`+`prof` lesen.",
        "2. Jede Rezeptzeile in den 13 TOC-`*_effects_v1.lua` lesen; Item = Effects-itemId oder DB-itemId.",
        "3. Erwarteter Beruf = feste Entry→prof-Tabelle (wie `Profession.lua`).",
        "4. Flag: spell.prof ≠ Entry; Item unter Entry dessen prof nicht in DB-profs des Items liegt; Doppelungen; DB-Lücken.",
        "5. Keine IDs erfunden.",
        "",
    ]

    OUT_MD.write_text("\n".join(L), encoding="utf-8")
    print("WROTE", OUT_MD)
    print("WROTE", OUT_JSON)
    print("WROTE", OUT_ITEMS)
    print(json.dumps(summary["counts"], indent=2))
    print(
        "onlyUi",
        len(set(item_ui) - set(item_db)),
        "onlyDb",
        len(set(item_db) - set(item_ui)),
    )


if __name__ == "__main__":
    main()

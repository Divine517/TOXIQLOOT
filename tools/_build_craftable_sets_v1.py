# -*- coding: utf-8 -*-
"""Build Data/Crafting/CraftableSets_v1.lua – only spells/items proven in ProfessionDB*."""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "Data" / "Crafting" / "CraftableSets_v1.lua"

# Classic craft armor sets: stable id, German name, armor, preferred prof, known itemIds.
# Spell IDs resolved exclusively via ProfessionDB / ProfessionDB_Forever.
CLASSIC_BY_ITEMS: list[tuple[str, str, str, int, list[int]]] = [
    ("devilsaur", "Teufelssaurier", "leather", 3, [15062, 15063]),
    ("black_dragonscale", "Schwarze Drachenschuppe", "mail", 3, [15050, 15051, 15052]),
    ("blue_dragonscale", "Blaue Drachenschuppe", "mail", 3, [15048, 15049, 20295]),
    ("green_dragonscale", "Grüne Drachenschuppe", "mail", 3, [15045, 15046, 20296]),
    ("red_dragonscale", "Rote Drachenschuppe", "mail", 3, [15047]),
    ("volcanic", "Vulkanisch", "leather", 3, [15053, 15054, 15055]),
    ("ironfeather", "Eisenfeder", "leather", 3, [15066, 15067]),
    ("stormshroud", "Sturmschleier", "leather", 3, [15056, 15057, 15058, 21278]),
    ("living", "Lebendig", "leather", 3, [15059, 15060, 15061]),
    ("chimeric", "Schimären", "leather", 3, [15074, 15075, 15076]),
    ("heavy_scorpid", "Schwerer Skorpid", "mail", 3, [15047, 15048, 15049, 15050, 15051, 15052, 15082, 15083, 15084, 15085, 15086, 15087, 15088, 15089]),
    ("turtle_scale", "Schildkrötenschuppe", "mail", 3, [8189, 8191, 8192, 8193, 8194, 8195, 8196, 8197, 8198]),
    ("imperial_plate", "Imperiale Platte", "plate", 2, [12422, 12424, 12425, 12426, 12427, 12428, 12429]),
    ("dark_iron_armor", "Dunkeleisen-Rüstung", "plate", 2, [19164, 19148, 19166, 19167]),
    ("bloodvine", "Blutreben", "cloth", 8, [19682, 19683, 19684]),
    # Teufelsstoff: Kern-Rüstungsteile (kein volles Theme mit Umhängen/Taschen)
    ("felcloth", "Teufelsstoff", "cloth", 8, [14106, 14107, 14108, 14111, 14112]),
    ("blood_tiger", "Bluttiger", "leather", 3, [19688, 19689]),
    ("primal_batskin", "Urzeitliche Fledermaushaut", "leather", 3, [19685, 19686, 19687]),
    ("timbermaw", "Holzschlundfeste", "misc", 3, [19044, 19049, 19050]),
]

# Heavy scorpid – only scorpid items (not dragonscale overlap)
CLASSIC_BY_ITEMS = [t for t in CLASSIC_BY_ITEMS if t[0] != "heavy_scorpid"]
CLASSIC_BY_ITEMS.append(
    (
        "heavy_scorpid",
        "Schwerer Skorpid",
        "mail",
        3,
        [15082, 15083, 15084, 15085, 15086, 15087, 15088, 15089],
    )
)

# Felcloth is a theme with many pieces – keep only if >=2 craft spells found
# Turtle scale classic items – verify IDs when resolving

FOREVER_NAME_DE = {
    "Forever Acolyte's Set": "Forever-Akolyten-Set",
    "Forever Crusader's Set": "Forever-Kreuzfahrer-Set",
    "Forever Guard's Set": "Forever-Wächter-Set",
    "Forever Protector's Set": "Forever-Beschützer-Set",
    "Forever Veteran's Set": "Forever-Veteranen-Set",
    "Forever Azure Set": "Forever-Azur-Set",
    "Forever Cloudy Set": "Forever-Wolken-Set",
    "Forever Sterling Set": "Forever-Sterling-Set",
    "Forever Hard Set": "Forever-Hart-Set",
    "Forever Justicar's Set": "Forever-Justikar-Set",
    "Forever Officer's Set": "Forever-Offiziers-Set",
    "Forever Prefect's Set": "Forever-Präfekten-Set",
    "Forever Sentinel's Set": "Forever-Schildwachen-Set",
    "Forever Warder's Set": "Forever-Hüter-Set",
    "Forever Mithril Set": "Forever-Mithril-Set",
    "Forever Shining Set": "Forever-Glanz-Set",
    "Forever Blessed Set": "Forever-Gesegnetes-Set",
    "Forever Justice Set": "Forever-Gerechtigkeits-Set",
}


def load_dbs() -> tuple[dict[int, tuple[int, int]], dict[int, list[tuple[int, int]]]]:
    """spell->(item,prof), item->[(spell,prof),...]"""
    by_spell: dict[int, tuple[int, int]] = {}
    by_item: dict[int, list[tuple[int, int]]] = {}
    for path in (ROOT / "Data" / "ProfessionDB.lua", ROOT / "Data" / "ProfessionDB_Forever.lua"):
        if not path.exists():
            continue
        text = path.read_text(encoding="utf-8", errors="replace")
        for m in re.finditer(
            r"[PF]\[(\d+)\]\s*=\s*\{\s*itemId\s*=\s*(\d+)\s*,\s*prof\s*=\s*(\d+)",
            text,
        ):
            sid, iid, prof = int(m.group(1)), int(m.group(2)), int(m.group(3))
            by_spell[sid] = (iid, prof)
            if iid > 0:
                by_item.setdefault(iid, []).append((sid, prof))
    return by_spell, by_item


def extract_forever_sets(path: Path, prof_id: int, armor: str) -> list[dict]:
    text = path.read_text(encoding="utf-8", errors="replace")
    sets = []
    # Split on forever_*_set group headers; items may contain nested { } so avoid [^}]+.
    for m in re.finditer(
        r'id\s*=\s*"(forever_[^"]+_set)"\s*,\s*name\s*=\s*"([^"]+)"',
        text,
    ):
        start = m.end()
        nxt = re.search(r'id\s*=\s*"', text[start:])
        block = text[start : start + nxt.start()] if nxt else text[start:]
        spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", block)]
        if not spells:
            continue
        sets.append(
            {
                "id": m.group(1),
                "nameEn": m.group(2),
                "armor": armor,
                "profId": prof_id,
                "spells": spells,
            }
        )
    return sets


def resolve_classic(by_item: dict[int, list[tuple[int, int]]]) -> list[dict]:
    out = []
    for sid, name, armor, preferred_prof, items in CLASSIC_BY_ITEMS:
        pieces = []
        seen_spells: set[int] = set()
        for iid in items:
            # Prefer matching profession; else first craft spell for this item.
            cands = by_item.get(iid, [])
            chosen = None
            for spell, p in cands:
                if p == preferred_prof and spell not in seen_spells:
                    chosen = (spell, p)
                    break
            if not chosen:
                for spell, p in cands:
                    if spell not in seen_spells:
                        chosen = (spell, p)
                        break
            if not chosen:
                continue
            spell, p = chosen
            seen_spells.add(spell)
            pieces.append({"spellId": spell, "itemId": iid, "prof": p})
        if len(pieces) < 1:
            print(f"SKIP classic empty: {sid}")
            continue
        if len(pieces) < 2 and sid not in ("red_dragonscale",):
            print(f"WARN classic thin ({len(pieces)}): {sid} – keeping")
        # Set profId = preferred if any piece matches; else first piece prof
        prof_ids = {p["prof"] for p in pieces}
        prof = preferred_prof if preferred_prof in prof_ids else pieces[0]["prof"]
        out.append(
            {
                "id": sid,
                "nameDe": name,
                "armor": armor,
                "profId": prof,
                "pieces": pieces,
                "source": "classic",
            }
        )
        print(f"OK classic {sid}: {len(pieces)} pcs prof={prof}")
    return out


def resolve_forever(by_spell: dict[int, tuple[int, int]]) -> list[dict]:
    files = [
        (ROOT / "Data/Crafting/Blacksmithing.lua", 2, "plate"),
        (ROOT / "Data/Crafting/Leatherworking.lua", 3, "leather"),
        (ROOT / "Data/Crafting/Tailoring.lua", 8, "cloth"),
    ]
    out = []
    for path, prof, armor in files:
        if not path.exists():
            continue
        for s in extract_forever_sets(path, prof, armor):
            pieces = []
            for sp in s["spells"]:
                if sp not in by_spell:
                    continue
                iid, p = by_spell[sp]
                pieces.append(
                    {
                        "spellId": sp,
                        "itemId": iid if iid > 0 else None,
                        "prof": p,
                    }
                )
            if len(pieces) < 2:
                print(f"SKIP forever thin: {s['id']} ({len(pieces)})")
                continue
            name_de = FOREVER_NAME_DE.get(s["nameEn"])
            if not name_de:
                # Fallback: Forever X's Set → Forever-X-Set
                name_de = (
                    s["nameEn"]
                    .replace("Forever ", "Forever-")
                    .replace("'s Set", "-Set")
                    .replace(" Set", "-Set")
                )
            out.append(
                {
                    "id": s["id"],
                    "nameDe": name_de,
                    "armor": armor,
                    "profId": prof,
                    "pieces": pieces,
                    "source": "forever",
                }
            )
            print(f"OK forever {s['id']}: {len(pieces)} pcs")
    return out


def emit(catalog: list[dict]) -> None:
    # Ensure unique registry ids (same forever_*_set name can exist on multiple professions).
    seen: dict[str, int] = {}
    for c in catalog:
        base = c["id"]
        key = f"{base}_p{c['profId']}"
        if key in seen:
            seen[key] += 1
            key = f"{key}_{seen[key]}"
        else:
            seen[key] = 1
        c["uid"] = key

    lines = [
        "--[[ TOXIQLOOT CraftableSets_v1 – herstellbare Sets (eine Datenbasis, zwei Nav-Einstiege).",
        "  Classic: Item-IDs nur wenn Spell in ProfessionDB; Forever: Spell-IDs aus Craft-Lua + Forever-DB.",
        "  Generiert: tools/_build_craftable_sets_v1.py – keine erfundenen Spell-/Item-IDs.",
        "]]",
        "local _, ns = ...",
        "ns.CraftableSets = ns.CraftableSets or {}",
        "ns.CraftableSets.version = 1",
        "local S = {}",
        "ns.CraftableSets.sets = S",
        "",
    ]
    for i, c in enumerate(catalog, 1):
        lines.append(f"-- {c['nameDe']} ({c['source']})")
        lines.append(f"S[{i}] = {{")
        lines.append(f'  id = "{c["uid"]}",')
        lines.append(f'  baseId = "{c["id"]}",')
        lines.append(f'  name = "{c["nameDe"]}",')
        lines.append(f'  armor = "{c["armor"]}",')
        lines.append(f"  profId = {c['profId']},")
        lines.append(f'  source = "{c["source"]}",')
        lines.append("  pieces = {")
        for p in c["pieces"]:
            iid = p["itemId"]
            if iid:
                lines.append(
                    f"    {{ spellId = {p['spellId']}, itemId = {iid}, prof = {p['prof']} }},"
                )
            else:
                lines.append(f"    {{ spellId = {p['spellId']}, prof = {p['prof']} }},")
        lines.append("  },")
        lines.append("}")
        lines.append("")
    lines.append(f"ns.CraftableSets.count = {len(catalog)}")
    lines.append("")
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("WROTE", OUT, "sets=", len(catalog))


def main() -> None:
    by_spell, by_item = load_dbs()
    print("DB spells", len(by_spell), "items", len(by_item))
    catalog = resolve_classic(by_item) + resolve_forever(by_spell)
    emit(catalog)


if __name__ == "__main__":
    main()

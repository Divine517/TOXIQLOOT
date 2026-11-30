# -*- coding: utf-8 -*-
"""Build Data/FactionTags_v1.lua + Data/NpcFaction_v1.lua (TOXIQLOOT faction view).

Item tags (GPLv2, AtlasLoot Classic Forever, local install):
  AtlasLootClassic_{DungeonsAndRaids,Factions,PvP,Collections}/data.lua + DungeonsAndRaids/forever.lua.
  An item is tagged "A"/"H" only if every faction-split occurrence agrees:
    - listed inside [ALLIANCE_DIFF] (or [HORDE_DIFF]) of a page that has its own, separate
      list for the other faction, and never inside the other faction's list, or
    - explicitly flagged [ATLASLOOT_IT_ALLIANCE]/[ATLASLOOT_IT_HORDE].
  Pages whose Horde list inherits the Alliance list (GetItemsFromDiff = ALLIANCE_DIFF, e.g. ZG/AQ/
  tier class sets: only the Paladin/Shaman slot differs) are class splits, not faction items:
  every item there vetoes a tag. Neutral occurrences ([NORMAL_DIFF]) do not veto.
  Only items that exist in TOXIQLOOT Data/ are written.

Group tags: TOXIQLOOT groups whose id says alliance/horde explicitly (Alcaz, Krol'Dok), plus
  WintersaberTrainers/exalted (AtlasLoot Factions: only ALLIANCE_DIFF + ATLASLOOT_IT_ALLIANCE).

NPC access (Tradebook MIT data already shipped in TOXIQLOOT): vendors/trainers of
  RecipeSourceDetails_v1 (v, u, ts, t) whose NpcNames uiMapID is a capital or starting zone.
  "B" only where Tradebook RankTrainers states "both factions". Neutral zones: no entry.
  No ForeverDB.

Usage: py tools/build_faction_tags_2026_11_22.py
"""
from __future__ import annotations

import json
import re
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ADDONS = Path(r"E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns")
TRADEBOOK = ROOT / "tools" / "_external_data_2026-11-22" / "Tradebook-Data"
AL_FILES = [
    ADDONS / "AtlasLootClassic_DungeonsAndRaids" / "data.lua",
    ADDONS / "AtlasLootClassic_DungeonsAndRaids" / "forever.lua",
    ADDONS / "AtlasLootClassic_Factions" / "data.lua",
    ADDONS / "AtlasLootClassic_PvP" / "data.lua",
    ADDONS / "AtlasLootClassic_Collections" / "data.lua",
]
OUT_TAGS = ROOT / "Data" / "FactionTags_v1.lua"
OUT_NPC = ROOT / "Data" / "NpcFaction_v1.lua"
OUT_REPORT = ROOT / "docs" / "_faction_tags_report_2026-11-22.json"

ALLIANCE_MAPS = {1453: "Stormwind", 1455: "Ironforge", 1457: "Darnassus",
                 1429: "Elwynn", 1426: "Dun Morogh", 1438: "Teldrassil"}
HORDE_MAPS = {1454: "Orgrimmar", 1456: "Thunder Bluff", 1458: "Undercity",
              1411: "Durotar", 1412: "Mulgore", 1420: "Tirisfal"}


# ---------------------------------------------------------------- Lua text helpers
def strip_comments(src: str) -> str:
    """Blank out Lua comments (keep offsets/newlines); strings stay intact."""
    out = list(src)
    i, n = 0, len(src)
    while i < n:
        c = src[i]
        if c in "\"'":
            q = c
            i += 1
            while i < n and src[i] != q:
                i += 2 if src[i] == "\\" else 1
            i += 1
            continue
        if c == "[" and re.match(r"\[=*\[", src[i:i + 8]):
            m = re.match(r"\[(=*)\[", src[i:])
            close = "]" + m.group(1) + "]"
            j = src.find(close, i)
            i = n if j < 0 else j + len(close)
            continue
        if src.startswith("--", i):
            m = re.match(r"--\[(=*)\[", src[i:])
            if m:
                close = "]" + m.group(1) + "]"
                j = src.find(close, i)
                j = n if j < 0 else j + len(close)
            else:
                j = src.find("\n", i)
                j = n if j < 0 else j
            for k in range(i, j):
                if out[k] != "\n":
                    out[k] = " "
            i = j
            continue
        i += 1
    return "".join(out)


class Node:
    __slots__ = ("start", "end", "parent", "children")

    def __init__(self, start: int, parent: "Node | None"):
        self.start, self.end, self.parent, self.children = start, -1, parent, []


def brace_tree(text: str) -> dict[int, Node]:
    nodes: dict[int, Node] = {}
    stack: list[Node] = []
    i, n = 0, len(text)
    while i < n:
        c = text[i]
        if c in "\"'":
            q = c
            i += 1
            while i < n and text[i] != q:
                i += 2 if text[i] == "\\" else 1
        elif c == "{":
            nd = Node(i, stack[-1] if stack else None)
            if stack:
                stack[-1].children.append(nd)
            nodes[i] = nd
            stack.append(nd)
        elif c == "}" and stack:
            stack.pop().end = i
        i += 1
    return nodes


def own_text(text: str, nd: Node) -> str:
    parts, pos = [], nd.start + 1
    for ch in nd.children:
        parts.append(text[pos:ch.start])
        pos = ch.end + 1
    parts.append(text[pos:nd.end])
    return "".join(parts)


def is_set_table(text: str, nd: Node) -> bool:
    p = nd
    while p is not None:
        t = own_text(text, p)
        m = re.search(r"\bTableType\s*=\s*(\w+)", t)
        if m:
            return m.group(1) == "SET_ITTYPE"
        p = p.parent
    return False


ENTRY_ID_RE = re.compile(r"^\{\s*\d+\s*,\s*(?:GetForVersion\(\s*)?(\d+)")
IT_RE = re.compile(r"\[ATLASLOOT_IT_(HORDE|ALLIANCE)\]\s*=\s*(\d+|true)")


def load_item_sets() -> dict[int, list[int]]:
    path = ADDONS / "AtlasLootClassic" / "Data" / "ItemSet.lua"
    if not path.exists():
        return {}
    text = path.read_text(encoding="utf-8", errors="replace")
    start = text.find("ITEM_SET_DATA_RAW.CLASSIC")
    if start < 0:
        return {}
    ends = [text.find(k, start + 1) for k in ("ITEM_SET_DATA_RAW.BCC", "ITEM_SET_DATA_RAW.WRATH", "ITEM_SET_DATA_RAW.CATA")]
    end = min((e for e in ends if e > 0), default=len(text))
    out: dict[int, list[int]] = {}
    for m in re.finditer(r"\[(\d+)\]\s*=\s*\{\s*\{\s*([0-9,\s]+)\}", text[start:end]):
        ids = [int(x) for x in re.findall(r"\d+", m.group(2))]
        if ids:
            out[int(m.group(1))] = ids
    return out


def scan_atlasloot(set_db: dict[int, list[int]]):
    seen = defaultdict(lambda: {"A": [], "H": [], "veto": []})
    stats = Counter()
    for path in AL_FILES:
        raw = path.read_text(encoding="utf-8", errors="replace")
        text = strip_comments(raw)
        nodes = brace_tree(text)
        rel = f"{path.parent.name}/{path.name}"

        def line_of(pos: int) -> int:
            return raw.count("\n", 0, pos) + 1

        regions = defaultdict(dict)  # parent.start -> {"A": node, "H": node}
        for m in re.finditer(r"\[(ALLIANCE_DIFF|HORDE_DIFF)\]\s*=\s*\{", text):
            nd = nodes.get(m.end() - 1)
            if nd is None or nd.parent is None:
                continue
            regions[nd.parent.start]["A" if m.group(1) == "ALLIANCE_DIFF" else "H"] = nd
        for pair in regions.values():
            inherited = any("GetItemsFromDiff" in own_text(text, nd) for nd in pair.values())
            single = len(pair) == 1
            for fac, nd in pair.items():
                set_tbl = is_set_table(text, nd)
                for ch in nd.children:
                    et = text[ch.start:ch.end + 1]
                    m = ENTRY_ID_RE.match(et)
                    if not m:
                        continue
                    num = int(m.group(1))
                    ids = set_db.get(num, []) if set_tbl else [num]
                    if set_tbl and not ids:
                        stats["set_unresolved"] += 1
                    for iid in ids:
                        where = f"{rel}:{line_of(ch.start)}"
                        if inherited:
                            seen[iid]["veto"].append(where)
                            stats["veto_inherited"] += 1
                        elif single:
                            # Only one faction list on the page (e.g. Wintersaber, Reputation mounts).
                            seen[iid][fac].append(where + " (single)")
                            stats["single_region"] += 1
                        else:
                            seen[iid][fac].append(where)
                            stats["region_" + fac] += 1
        for m in IT_RE.finditer(text):
            fac = "H" if m.group(1) == "HORDE" else "A"
            if m.group(2) == "true":
                # item is the entry's own id: find enclosing table
                pos = m.start()
                enc = max((nd for nd in nodes.values() if nd.start < pos < nd.end), key=lambda nd: nd.start, default=None)
                if enc is None:
                    continue
                em = ENTRY_ID_RE.match(text[enc.start:enc.end + 1])
                if not em:
                    continue
                iid = int(em.group(1))
            else:
                iid = int(m.group(2))
            seen[iid][fac].append(f"{rel}:{line_of(m.start())} (ATLASLOOT_IT_{m.group(1)})")
            stats["explicit_" + fac] += 1
    return seen, stats


# ---------------------------------------------------------------- TOXIQLOOT data
def scan_toxiqloot():
    """item -> set((category, entryId, groupId)); groups list for group tags."""
    items = defaultdict(set)
    groups = []
    toc = (ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8").splitlines()
    files = [l.strip().replace("\\", "/") for l in toc if l.strip() and not l.strip().startswith("#")]
    for rel in files:
        if not rel.startswith("Data/") or rel.startswith("Data/Crafting/"):
            continue
        p = ROOT / rel
        entry = cat = grp = gname = None
        for line in p.read_text(encoding="utf-8", errors="replace").splitlines():
            m = re.match(r"^  id = \"(.+)\",", line)
            if m:
                entry, grp = m.group(1), None
                continue
            m = re.match(r"^  category = \"(.+)\",", line)
            if m:
                cat = m.group(1)
                continue
            m = re.match(r"^      id = \"(.+)\",", line)
            if m:
                grp = m.group(1)
                continue
            m = re.match(r"^      name = \"(.+)\",", line)
            if m and grp:
                gname = m.group(1)
                groups.append((rel, cat, entry, grp, gname))
                continue
            for im in re.finditer(r"itemId = (\d+)", line):
                items[int(im.group(1))].add((cat, entry, grp))
    return items, groups


def group_faction(gid: str, gname: str) -> str | None:
    words = set(re.split(r"[^a-z]+", (gid + " " + gname).lower()))
    a, h = "alliance" in words, "horde" in words
    if a == h:
        return None
    return "A" if a else "H"


# ---------------------------------------------------------------- NPC access
def scan_npcs():
    det = (ROOT / "Data" / "Crafting" / "RecipeSourceDetails_v1.lua").read_text(encoding="utf-8")
    roles = defaultdict(set)
    for m in re.finditer(r"(?<![a-z])(v|u|ts|t)=\{([\d,]+)\}", det):
        for x in m.group(2).split(","):
            if x:
                roles[int(x)].add(m.group(1))
    names = (ROOT / "Data" / "Crafting" / "NpcNames_RecipeSources.lua").read_text(encoding="utf-8")
    npc = {}
    for m in re.finditer(r'^N\[(\d+)\]=\{n="((?:[^"\\]|\\.)*)"([^\n]*)\}$', names, re.M):
        mm = re.search(r",m=(\d+)", m.group(3))
        npc[int(m.group(1))] = (m.group(2), int(mm.group(1)) if mm else None)
    both = set()
    rt = (TRADEBOOK / "RankTrainers.lua").read_text(encoding="utf-8")
    for line in rt.splitlines():
        if "both factions" in line:
            both.update(int(x) for x in re.findall(r"T\((\d+),", line))
    out, why = {}, {}
    for nid in sorted(roles):
        name, m = npc.get(nid, (None, None))
        if nid in both:
            out[nid], why[nid] = "B", "Tradebook RankTrainers: both factions"
        elif m in ALLIANCE_MAPS:
            out[nid], why[nid] = "A", f"m={m} {ALLIANCE_MAPS[m]}"
        elif m in HORDE_MAPS:
            out[nid], why[nid] = "H", f"m={m} {HORDE_MAPS[m]}"
    return out, why, roles, npc


def main() -> int:
    set_db = load_item_sets()
    seen, al_stats = scan_atlasloot(set_db)
    tox_items, tox_groups = scan_toxiqloot()

    tags, conflicts, vetoed = {}, [], []
    for iid, s in seen.items():
        a, h, v = bool(s["A"]), bool(s["H"]), bool(s["veto"])
        if a and h:
            conflicts.append(iid)
        elif v and (a or h):
            vetoed.append(iid)
        elif a or h:
            tags[iid] = "A" if a else "H"
    tagged_tox = {i: t for i, t in tags.items() if i in tox_items}

    by_group = {}
    for rel, cat, entry, gid, gname in tox_groups:
        if cat not in ("dungeons", "raids"):
            continue
        f = group_faction(gid, gname)
        if f:
            by_group[f"{entry}/{gid}"] = (f, gname)
    fac_text = (ADDONS / "AtlasLootClassic_Factions" / "data.lua").read_text(encoding="utf-8", errors="replace")
    if re.search(r"\{\s*2,\s*13086,\s*\[ATLASLOOT_IT_ALLIANCE\]\s*=\s*true", fac_text) and \
            any(e == "WintersaberTrainers" and g == "exalted" for _, _, e, g, _ in tox_groups):
        by_group["WintersaberTrainers/exalted"] = ("A", "Ehrfürchtig (AtlasLoot Factions: nur ALLIANCE_DIFF)")

    npc_fac, npc_why, roles, npc_names = scan_npcs()

    # ---- coverage per TOXIQLOOT entry
    per_entry = defaultdict(Counter)
    for iid, t in tagged_tox.items():
        for cat, entry, _ in tox_items[iid]:
            per_entry[f"{cat}/{entry}"][t] += 1

    lines = [
        "--[[ TOXIQLOOT – Fraktions-Tags (Allianz/Horde) für den kontextbezogenen Fraktionsblick.",
        "  Quelle Item-Tags: AtlasLoot Classic Forever (GPLv2, Sliccer et al.), lokal installiert:",
        "    *_DungeonsAndRaids/data.lua+forever.lua, *_Factions/data.lua, *_PvP/data.lua, *_Collections/data.lua.",
        "  Tag nur, wenn das Item in AtlasLoot ausschließlich in der Liste EINER Fraktion steht",
        "  (ALLIANCE_DIFF/HORDE_DIFF mit getrennten Listen) oder explizit ATLASLOOT_IT_ALLIANCE/_HORDE trägt.",
        "  Klassen-Splits per GetItemsFromDiff (ZG/AQ/Tier-Sets: nur Paladin/Schamane) erzeugen KEINE Tags.",
        "  Nur Items, die in TOXIQLOOT Data/ vorkommen. Fehlender Tag = unbekannt (nicht gegnerisch).",
        "  byEntryGroup: TOXIQLOOT-Gruppen mit expliziter alliance/horde-Kennung (Alcaz, Krol'Dok) +",
        "  Wintersäbler (AtlasLoot Factions: nur ALLIANCE_DIFF, ATLASLOOT_IT_ALLIANCE).",
        "  tools/build_faction_tags_2026_11_22.py",
        "]]",
        "local _, ns = ...",
        "ns.FactionTags = ns.FactionTags or {}",
        "local I, G = {}, {}",
        "ns.FactionTags.byItem = I",
        "ns.FactionTags.byEntryGroup = G",
        "ns.FactionTags.attribution = {",
        '  credit = "AtlasLoot Classic Forever (Sliccer et al.)",',
        '  licence = "GPL-2.0",',
        "}",
        "",
    ]
    for iid in sorted(tagged_tox):
        lines.append(f'I[{iid}]="{tagged_tox[iid]}"')
    lines.append("")
    for key in sorted(by_group):
        f, gname = by_group[key]
        lines.append(f'G["{key}"]="{f}" -- {gname}')
    lines.append(f"ns.FactionTags.count = {len(tagged_tox)}")
    OUT_TAGS.write_text("\n".join(lines) + "\n", encoding="utf-8")

    nl = [
        "--[[ TOXIQLOOT – Fraktionszugang von Rezept-Händlern/-Lehrern (konservativ).",
        "  A/H nur, wenn die uiMapID des NPC (NpcNames_RecipeSources.lua, Tradebook MIT) eine Hauptstadt",
        "  oder Startzone ist: Allianz 1453/1455/1457/1429/1426/1438, Horde 1454/1456/1458/1411/1412/1420.",
        "  B nur, wo Tradebook RankTrainers ausdrücklich \"both factions\" sagt.",
        "  Nur NPC-IDs mit Händler-/Lehrerrolle (v/u/ts/t) aus RecipeSourceDetails_v1.lua; keine Mobs.",
        "  Neutrale oder unbekannte Zonen: KEIN Eintrag (= unbekannt). Keine ForeverDB.",
        "  tools/build_faction_tags_2026_11_22.py",
        "]]",
        "local _, ns = ...",
        "ns.NpcFaction = ns.NpcFaction or {}",
        "local N = {}",
        "ns.NpcFaction.byNpc = N",
        'ns.NpcFaction.attribution = { credit = "Tradebook (Decoupled Lane Studio)", licence = "MIT" }',
        "",
    ]
    for nid in sorted(npc_fac):
        nl.append(f'N[{nid}]="{npc_fac[nid]}" -- {npc_names.get(nid, ("?", None))[0]}; {npc_why[nid]}')
    nl.append(f"ns.NpcFaction.count = {len(npc_fac)}")
    OUT_NPC.write_text("\n".join(nl) + "\n", encoding="utf-8")

    with_map = sum(1 for nid in roles if npc_names.get(nid, (None, None))[1])
    report = {
        "al_stats": dict(al_stats),
        "al_tagged_total": len(tags),
        "al_tagged_A": sum(1 for t in tags.values() if t == "A"),
        "al_tagged_H": sum(1 for t in tags.values() if t == "H"),
        "al_conflicts": len(conflicts),
        "al_conflict_ids_sample": sorted(conflicts)[:40],
        "al_vetoed_class_split": len(vetoed),
        "tox_tagged_total": len(tagged_tox),
        "tox_tagged_A": sum(1 for t in tagged_tox.values() if t == "A"),
        "tox_tagged_H": sum(1 for t in tagged_tox.values() if t == "H"),
        "tox_per_entry": {k: dict(v) for k, v in sorted(per_entry.items())},
        "by_entry_group": {k: v[0] for k, v in sorted(by_group.items())},
        "npc_role_ids": len(roles),
        "npc_role_ids_with_map": with_map,
        "npc_tagged": dict(Counter(npc_fac.values())),
        "npc_tagged_total": len(npc_fac),
        "evidence_sample": {str(i): seen[i] for i in (19030, 19029, 19032, 19031, 13086, 18422, 18423, 19312) if i in seen},
    }
    OUT_REPORT.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    print(json.dumps({k: v for k, v in report.items() if k not in ("tox_per_entry", "evidence_sample")}, indent=1))
    print("per_entry:", json.dumps(report["tox_per_entry"], ensure_ascii=False))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

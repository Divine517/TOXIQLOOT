"""Build concrete recipe source details for TOXIQLOOT (offline, no web).

Inputs (local only):
  tools/_external_data_2026-11-22/Tradebook-Data/  (MIT, Decoupled Lane Studio; LibProfessionDB MIT Pimptasty)
    SourceData.lua, RecipeVendors.lua, RecipeItems.lua, CommunityVendors.lua,
    CommunityTrainers.lua, RankTrainers.lua, Zones.lua
  Data/Crafting/*_effects_v1.lua (active TOXIQLOOT spell ids)

Licence: TOXIQLOOT is GPL-2.0-only, so no ForeverDB data (contains GPL-3.0 sources) is read.
NPC names come only from Tradebook CommunityVendors / CommunityTrainers / RankTrainers /
RecipeVendorNames / SourceNames (MIT, English). Quest names are not embedded (shown as #id).

Outputs (new files, nothing existing is overwritten):
  Data/Crafting/RecipeSourceDetails_v1.lua
  Data/Crafting/NpcNames_RecipeSources.lua
  docs/_qa_rezeptquellen_details_2026-11-22.json

No drop chances are exported. No zone names are written: only uiMapIDs that come from
Tradebook data; the addon resolves the localized name at runtime via C_Map (else omits it).
"""
from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
EXT = ROOT / "tools" / "_external_data_2026-11-22" / "Tradebook-Data"
OUT_DETAILS = ROOT / "Data" / "Crafting" / "RecipeSourceDetails_v1.lua"
OUT_NAMES = ROOT / "Data" / "Crafting" / "NpcNames_RecipeSources.lua"
OUT_JSON = ROOT / "docs" / "_qa_rezeptquellen_details_2026-11-22.json"

MAX_IDS = 8  # ids kept per list (true totals kept separately)

SKILL_LINES = {
    "Alchemy": 171, "Blacksmithing": 164, "Cooking": 185, "Enchanting": 333, "Engineering": 202,
    "FirstAid": 129, "Fishing": 356, "Herbalism": 182, "Leatherworking": 165, "Mining": 186,
    "Skinning": 393, "Tailoring": 197,
}
BAD_NAME = re.compile(r"UNUSED|Only GM|Reuse me|^\[|DNT|\bOLD", re.I)


# ---------------------------------------------------------------- tiny Lua table parser
class LuaParser:
    def __init__(self, text: str, pos: int = 0):
        self.t = text
        self.i = pos

    def ws(self):
        t = self.t
        while self.i < len(t):
            c = t[self.i]
            if c in " \t\r\n,;":
                self.i += 1
            elif t.startswith("--", self.i):
                nl = t.find("\n", self.i)
                self.i = len(t) if nl < 0 else nl + 1
            else:
                break

    def value(self):
        self.ws()
        t = self.t
        c = t[self.i]
        if c == "{":
            return self.table()
        if c == '"':
            j = self.i + 1
            buf = []
            while t[j] != '"':
                if t[j] == "\\":
                    buf.append(t[j + 1])
                    j += 2
                else:
                    buf.append(t[j])
                    j += 1
            self.i = j + 1
            return "".join(buf)
        m = re.compile(r"-?\d+(?:\.\d+)?").match(t, self.i)
        if m:
            self.i = m.end()
            s = m.group(0)
            return float(s) if "." in s else int(s)
        for lit, val in (("true", True), ("false", False), ("nil", None)):
            if t.startswith(lit, self.i):
                self.i += len(lit)
                return val
        raise ValueError(f"unexpected {t[self.i:self.i + 40]!r}")

    def table(self):
        assert self.t[self.i] == "{"
        self.i += 1
        out: dict = {}
        arr: list = []
        while True:
            self.ws()
            if self.t[self.i] == "}":
                self.i += 1
                break
            m = re.compile(r"\[(-?\d+)\]\s*=").match(self.t, self.i)
            if m:
                self.i = m.end()
                out[int(m.group(1))] = self.value()
                continue
            m = re.compile(r"([A-Za-z_]\w*)\s*=(?!=)").match(self.t, self.i)
            if m:
                self.i = m.end()
                out[m.group(1)] = self.value()
                continue
            arr.append(self.value())
        if arr and not out:
            return arr
        if arr:
            for k, v in enumerate(arr, 1):
                out[k] = v
        return out


def lua_assign(text: str, name: str):
    m = re.search(re.escape(name) + r"\s*=\s*\{", text)
    if not m:
        raise SystemExit(f"not found: {name}")
    p = LuaParser(text, m.end() - 1)
    return p.table()


def ext(name: str) -> str:
    return (EXT / name).read_text(encoding="utf-8")


# ---------------------------------------------------------------- locale extraction
def locale_subtable(text: str, loc: str, key: str) -> dict[int, str]:
    start = text.find('t["%s"]={' % loc)
    if start < 0:
        return {}
    m = re.compile(r"\b" + key + r"=\{").search(text, start)
    if not m:
        return {}
    i = m.end()
    depth = 1
    j = i
    while depth > 0:
        c = text[j]
        if c == '"':
            j += 1
            while text[j] != '"':
                j += 2 if text[j] == "\\" else 1
        elif c == "{":
            depth += 1
        elif c == "}":
            depth -= 1
        j += 1
    body = text[i:j - 1]
    return {int(a): b.replace('\\"', '"') for a, b in re.findall(r'\[(\d+)\]="((?:[^"\\]|\\.)*)"', body)}


def lua_str(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", " ") + '"'


def ids_lua(ids) -> str:
    return "{" + ",".join(str(int(x)) for x in ids) + "}"


# ---------------------------------------------------------------- main
def main() -> None:
    # Active TOXIQLOOT spells and their crafted item (product, NOT recipe item)
    crafted: dict[int, int] = {}
    spells: set[int] = set()
    spell_skill: dict[int, int] = {}
    for p in sorted((ROOT / "Data" / "Crafting").glob("*_effects_v1.lua")):
        skill = SKILL_LINES.get(p.name.split("_effects_v1")[0])
        for sid, rest in re.findall(r"spellId\s*=\s*(\d+)([^}]*)", p.read_text(encoding="utf-8")):
            spells.add(int(sid))
            if skill:
                spell_skill[int(sid)] = skill
            im = re.search(r"itemId\s*=\s*(\d+)", rest)
            if im:
                crafted[int(sid)] = int(im.group(1))

    src = lua_assign(ext("SourceData.lua"), "ns.SourceData")
    rv_text = ext("RecipeVendors.lua")
    rvend = lua_assign(rv_text, "ns.RecipeVendors")
    rdrops = lua_assign(rv_text, "ns.RecipeDrops")
    npc_zones = lua_assign(rv_text, "ns.RecipeNpcZones")
    recipe_items = lua_assign(ext("RecipeItems.lua"), "ns.RecipeItems")
    zone_maps = lua_assign(ext("Zones.lua"), "ns.ZoneMaps")
    cvend = lua_assign(ext("CommunityVendors.lua"), "ns.CommunityVendors")
    ctrain = lua_assign(ext("CommunityTrainers.lua"), "ns.CommunityTrainers")
    rank_names = {int(a): b for a, b in re.findall(r'T\((\d+),\s*"((?:[^"\\]|\\.)*)"\)', ext("RankTrainers.lua"))}
    rv_names = lua_assign(rv_text, "ns.RecipeVendorNames")
    src_names = lua_assign(ext("SourceData.lua"), "ns.SourceNames")

    # recipe spell -> recipe items (Tradebook RecipeItems: recipe item -> spell)
    items_for_spell: dict[int, list[int]] = {}
    for item, sp in recipe_items.items():
        items_for_spell.setdefault(int(sp), []).append(int(item))

    # Forever trainer windows (community scans): english service name -> trainer ids
    service_trainers: dict[tuple[int, str], list[int]] = {}
    for npc, row in ctrain.items():
        sk = int(row.get("skill") or 0)
        for svc in row.get("services") or []:
            name = str(svc).split("|", 1)[0].strip()
            if name:
                service_trainers.setdefault((sk, name.lower()), []).append(int(npc))

    # English recipe names: RecipeVendors line comments (Tradebook MIT) only
    vend_comment = {int(a): b.strip() for a, b in re.findall(r"^\[(\d+)\]=\{.*\},\s*--\s*(.+)$", rv_text, re.M)}

    def en_names(sid: int) -> list[str]:
        return [vend_comment[sid]] if sid in vend_comment else []

    details: dict[int, dict] = {}
    used_npcs: set[int] = set()
    used_quests: set[int] = set()
    stats = {
        "active_spells": len(spells),
        "with_details": 0,
        "kinds_primary": {},
        "forever_vendor_v": 0,
        "vendor_unconfirmed_u": 0,
        "trainer_seen_forever_scan": 0,
        "trainer_sourcedata": 0,
        "trainer_sourcedata_borrowed": 0,
        "drop_tradebook_n": 0,
        "drop_tradebook_n_confirmed": 0,
        "world_drop_w": 0,
        "drop_sourcedata": 0,
        "quest_any": 0,
        "auto_learned": 0,
        "not_in_forever_x1_x4": 0,
        "recipe_item_known": 0,
        "recipeItemForSpell_equals_crafted_product": [],
        "recipeItemForSpell_disagrees_tradebook": [],
    }

    for sid in sorted(spells):
        s = src.get(sid) or {}
        o = rvend.get(sid) or {}
        dr = rdrops.get(sid) or {}
        if not (s or o or dr):
            continue
        d: dict = {}
        if o.get("v"):
            d["v"] = list(o["v"])
        if o.get("u"):
            d["u"] = list(o["u"])
        if o.get("tr"):
            d["tr"] = int(o["tr"])
        if o.get("x"):
            d["x"] = int(o["x"])
        if o.get("fv"):
            d["fv"] = int(o["fv"])
        if s.get("a") == 1 or o.get("a") == 1:
            d["a"] = 1
        if s.get("t"):
            d["t"] = list(s["t"])
            if s.get("tn"):
                d["tn"] = int(s["tn"])
        # drops/quests: Forever-checked lists (RecipeVendors d/q) replace the classic ones
        replaced = bool(o.get("d") or o.get("q"))
        if replaced:
            if o.get("d"):
                d["fd"] = list(o["d"])
            if o.get("q"):
                d["fq"] = list(o["q"])
        else:
            if s.get("d"):
                d["d"] = list(s["d"])
                if s.get("dn"):
                    d["dn"] = int(s["dn"])
            if s.get("q"):
                d["q"] = list(s["q"])
        if s.get("c"):
            d["c"] = list(s["c"])
        # Tradebook drop deep dive: npc ids only (chance deliberately NOT exported), confirmed flag
        if dr.get("n"):
            d["dr"] = [int(n[0]) for n in dr["n"]]
            conf = [int(n[0]) for n in dr["n"] if len(n) > 4 and int(n[4]) == 1]
            if conf:
                d["drc"] = conf
        if dr.get("w"):
            d["w"] = [int(dr["w"][0]), int(dr["w"][1])]
        # borrowed (Vanilla) flag applies to the classic parts that were not replaced
        if s.get("b"):
            d["b"] = True
        # Forever trainer windows that list this recipe by its English name
        seen: list[int] = []
        for nm in en_names(sid) if sid in spell_skill else []:
            for npc in service_trainers.get((spell_skill[sid], nm.lower()), []):
                if npc not in seen:
                    seen.append(npc)
        if seen:
            d["ts"] = sorted(seen)
        # recipe item (pattern / plans) - the thing whose source we describe
        ri = sorted(items_for_spell.get(sid, []))
        if ri:
            d["ri"] = ri[0]
            stats["recipe_item_known"] += 1
        if not d:
            continue
        details[sid] = d

        # stats
        stats["with_details"] += 1
        if d.get("v"):
            stats["forever_vendor_v"] += 1
        if d.get("u"):
            stats["vendor_unconfirmed_u"] += 1
        if d.get("ts"):
            stats["trainer_seen_forever_scan"] += 1
        if d.get("t"):
            stats["trainer_sourcedata"] += 1
            if d.get("b"):
                stats["trainer_sourcedata_borrowed"] += 1
        if d.get("dr"):
            stats["drop_tradebook_n"] += 1
        if d.get("drc"):
            stats["drop_tradebook_n_confirmed"] += 1
        if d.get("w"):
            stats["world_drop_w"] += 1
        if d.get("d"):
            stats["drop_sourcedata"] += 1
        if d.get("q") or d.get("fq"):
            stats["quest_any"] += 1
        if d.get("a"):
            stats["auto_learned"] += 1
        if d.get("x") in (1, 4):
            stats["not_in_forever_x1_x4"] += 1

        for key in ("v", "u", "ts", "t", "fd", "d", "dr"):
            for npc in (d.get(key) or [])[:MAX_IDS]:
                used_npcs.add(int(npc))
        for q in (d.get("q") or []) + (d.get("fq") or []):
            used_quests.add(int(q))

    # recipe item vs crafted item cross-check against TOXIQLOOT ProfessionDB
    pdb_map: dict[int, int] = {}
    for rel, marker in (("Data/ProfessionDB.lua", "ns.ProfessionDB.recipeItemForSpell"),
                        ("Data/ProfessionDB_Forever.lua", "ns.ProfessionDB.forever.recipeItemForSpell")):
        txt = (ROOT / rel).read_text(encoding="utf-8")
        try:
            tbl = lua_assign(txt, marker)
        except SystemExit:
            continue
        for k, v in tbl.items():
            pdb_map.setdefault(int(k), int(v))
    for sid in sorted(spells):
        rid = pdb_map.get(sid)
        if not rid:
            continue
        if crafted.get(sid) == rid:
            stats["recipeItemForSpell_equals_crafted_product"].append(sid)
        tb = items_for_spell.get(sid)
        if tb and rid not in tb:
            stats["recipeItemForSpell_disagrees_tradebook"].append([sid, rid, tb])

    # NPC names (English, MIT): CommunityVendors > CommunityTrainers > RankTrainers > RecipeVendorNames
    # > SourceNames; uiMapID from Tradebook only
    npc_rows: dict[int, dict] = {}
    name_src = {"community_vendors": 0, "community_trainers": 0, "rank_trainers": 0,
                "recipe_vendor_names": 0, "source_names": 0, "none": 0}
    map_src = {"community_vendor": 0, "community_trainer": 0, "recipe_npc_zone": 0, "none": 0}

    def community_name(table, npc):
        r = table.get(npc)
        return r.get("name") if isinstance(r, dict) else None

    for npc in sorted(used_npcs):
        row: dict = {}
        candidates = (
            ("community_vendors", community_name(cvend, npc)),
            ("community_trainers", community_name(ctrain, npc)),
            ("rank_trainers", rank_names.get(npc)),
            ("recipe_vendor_names", rv_names.get(npc)),
            ("source_names", src_names.get(npc)),
        )
        for key, nm in candidates:
            if isinstance(nm, str) and nm and not BAD_NAME.search(nm):
                row["n"] = nm
                name_src[key] += 1
                break
        else:
            name_src["none"] += 1
        m = None
        if npc in cvend and isinstance(cvend[npc].get("loc"), dict):
            m = cvend[npc]["loc"].get("m")
            map_src["community_vendor"] += 1 if m else 0
            row["f"] = 1  # seen in a Forever vendor window (community scan)
        elif npc in ctrain and isinstance(ctrain[npc].get("loc"), dict):
            m = ctrain[npc]["loc"].get("m")
            map_src["community_trainer"] += 1 if m else 0
            row["f"] = 2  # seen in a Forever trainer window (community scan)
        elif npc in npc_zones and npc_zones[npc] in zone_maps:
            m = zone_maps[npc_zones[npc]]
            map_src["recipe_npc_zone"] += 1
        if m:
            row["m"] = int(m)
        else:
            map_src["none"] += 1
        if row:
            npc_rows[npc] = row

    quest_rows: dict[int, str] = {}  # no licence-clean quest name source: shown as #id

    # ---------------------------------------------------------------- write details
    order = ("v", "u", "tr", "x", "fv", "a", "ts", "t", "tn", "fd", "fq", "d", "dn", "q", "c", "dr", "drc", "w", "b", "ri")
    lines = [
        "--[[ TOXIQLOOT – konkrete Rezeptquellen je Rezept-Zauber (offline).",
        "  Quelle: Tradebook (MIT, Decoupled Lane Studio) – SourceData (LibProfessionDB, MIT, Pimptasty),",
        "  RecipeVendors/RecipeDrops (Forever-geprüft), CommunityTrainers (Forever-Lehrerfenster-Scans).",
        "  Felder: v=Forever-Händler geprüft (2 Quellen), u=Händler 1 Quelle, tr=Lehrer laut Forever-Check",
        "  (2=unbestätigt), x=1/4 nicht in Forever, 2 Quellen uneinig, 3 kein Händler bekannt,",
        "  a=1 mit Beruf erlernt, ts=Lehrer im Forever-Lehrerfenster gesehen (Community-Scan, Namensabgleich),",
        "  t/tn=Lehrer (LibProfessionDB), fd/fq=Drop/Quest Forever-geprüft, d/dn/q/c=klassische Listen,",
        "  dr=Droppende NPCs (Tradebook-Deep-Dive, OHNE Chance), drc=davon 2 Quellen, w={minLvl,maxLvl} Weltdrop,",
        "  b=klassische Teile aus Vanilla übernommen (unbestätigt), ri=Rezeptgegenstand (Muster/Pläne).",
        "  Keine Dropchancen, keine Zonennamen (nur uiMapID in NpcNames_RecipeSources.lua).",
        "  tools/build_recipe_source_details_2026_11_22.py",
        "]]",
        "local _, ns = ...",
        "ns.RecipeSourceDetails = ns.RecipeSourceDetails or {}",
        "local D = {}",
        "ns.RecipeSourceDetails.bySpell = D",
        "ns.RecipeSourceDetails.attribution = {",
        '  credit = "Tradebook (Decoupled Lane Studio); LibProfessionDB (Pimptasty)",',
        '  licence = "MIT",',
        "}",
        "",
    ]
    for sid in sorted(details):
        d = details[sid]
        parts = []
        for k in order:
            if k not in d:
                continue
            v = d[k]
            if isinstance(v, list):
                full = len(v)
                if k in ("v", "u", "ts", "t", "fd", "d", "dr", "drc"):
                    v = v[:MAX_IDS]
                parts.append(f"{k}={ids_lua(v)}")
                if k in ("v", "u", "ts", "fd") and full > len(v):
                    parts.append(f"{k}n={full}")
            elif isinstance(v, bool):
                parts.append(f"{k}={'true' if v else 'false'}")
            else:
                parts.append(f"{k}={int(v)}")
        lines.append(f"D[{sid}]={{{','.join(parts)}}}")
    lines.append("")
    lines.append(f"ns.RecipeSourceDetails.count = {len(details)}")
    if OUT_DETAILS.exists():
        raise SystemExit(f"refuse to overwrite {OUT_DETAILS}")
    OUT_DETAILS.write_text("\n".join(lines) + "\n", encoding="utf-8")

    # ---------------------------------------------------------------- write names
    nl = [
        "--[[ TOXIQLOOT – NPC-Namen NUR für IDs aus RecipeSourceDetails_v1.lua.",
        "  Namen (englisch, Tradebook MIT): CommunityVendors > CommunityTrainers > RankTrainers",
        "  > RecipeVendorNames (RecipeVendors.lua) > SourceNames (SourceData.lua, LibProfessionDB MIT).",
        "  Keine ForeverDB-Daten (GPL-3.0-Anteile, TOXIQLOOT ist GPL-2.0-only). Ohne Namen: NPC #ID.",
        "  Quests ohne Namen (Anzeige #ID).",
        "  m = uiMapID aus Tradebook (CommunityVendors/CommunityTrainers loc.m oder",
        "  RecipeNpcZones areaID -> Zones.lua). Zonenname wird ingame über C_Map aufgelöst.",
        "  f = 1 im Forever-Händlerfenster gescannt, 2 im Forever-Lehrerfenster gescannt (Tradebook-Community).",
        "  tools/build_recipe_source_details_2026_11_22.py",
        "]]",
        "local _, ns = ...",
        "ns.RecipeSourceNpcs = ns.RecipeSourceNpcs or {}",
        "local N = {}",
        "ns.RecipeSourceNpcs.byId = N",
        "local Q = {}",
        "ns.RecipeSourceNpcs.quests = Q",
        "",
    ]
    for npc in sorted(npc_rows):
        r = npc_rows[npc]
        parts = []
        if "n" in r:
            parts.append(f"n={lua_str(r['n'])}")
        if "m" in r:
            parts.append(f"m={r['m']}")
        if "f" in r:
            parts.append(f"f={r['f']}")
        nl.append(f"N[{npc}]={{{','.join(parts)}}}")
    nl.append("")
    for q in sorted(quest_rows):
        nl.append(f"Q[{q}]={lua_str(quest_rows[q])}")
    nl.append("")
    if OUT_NAMES.exists():
        raise SystemExit(f"refuse to overwrite {OUT_NAMES}")
    OUT_NAMES.write_text("\n".join(nl) + "\n", encoding="utf-8")

    stats["npc_ids_referenced"] = len(used_npcs)
    stats["npc_rows_written"] = len(npc_rows)
    stats["npc_name_source"] = name_src
    stats["npc_map_source"] = map_src
    stats["quests_referenced"] = len(used_quests)
    stats["quest_names_written"] = len(quest_rows)
    stats["recipeItemForSpell_equals_crafted_product_n"] = len(stats["recipeItemForSpell_equals_crafted_product"])
    stats["recipeItemForSpell_disagrees_tradebook_n"] = len(stats["recipeItemForSpell_disagrees_tradebook"])
    if not OUT_JSON.exists():
        OUT_JSON.write_text(json.dumps(stats, indent=2, ensure_ascii=False), encoding="utf-8")
    brief = {k: v for k, v in stats.items() if not isinstance(v, list)}
    print(json.dumps(brief, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()

"""Audit Spyglass boss id vs real NPC id from .contribute JSON."""
from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
SG = ROOT / "tools" / "_external_data_2026-11-22" / "WoW-Spyglass" / ".contribute" / "data" / "dungeons"
OUT = ROOT / "docs" / "_qa_spyglass_id_types_2026-11-22.json"
CAND = ROOT / "Data" / "BossNpcBindings_Spyglass_Candidates_v2.lua"
CAND_OUT = ROOT / "Data" / "BossNpcBindings_Spyglass_Candidates_v3.lua"

# Map classic-ish names → TOXIQLOOT entryIds (best effort from audit)
ENTRY_HINTS = {
    "blackfathom_deeps": "BlackfathomDeeps",
    "blackrock_depths": "BlackrockDepths",
    "gnomeregan": "Gnomeregan",
    "deadmines": "TheDeadmines",
    "scholomance": "Scholomance",
    "stratholme": "Stratholme",
    "maraudon": "Maraudon",
    "shadowfang_keep": "ShadowfangKeep",
    "wailing_caverns": "WailingCaverns",
    "zul_farrak": "ZulFarrak",
    "uldaman": "Uldaman",
    "ragefire_chasm": "Ragefire",
    "razorfen_downs": "RazorfenDowns",
    "razorfen_kraul": "RazorfenKraul",
}


def load_contribute_bosses() -> list[dict]:
    rows = []
    for p in sorted(SG.glob("*.json")):
        data = json.loads(p.read_text(encoding="utf-8"))
        stem = p.stem
        bosses = data.get("bosses") or data.get("encounters") or []
        # some files nest under rooms
        if not bosses and isinstance(data, dict):
            for k, v in data.items():
                if isinstance(v, list) and v and isinstance(v[0], dict) and "name" in v[0]:
                    if any("loot" in x or "npc" in x or "id" in x for x in v[:3]):
                        bosses = v
                        break
        # blackfathom style: top-level list under "bosses" already; else scan for objects with id+npc
        if not bosses:
            def walk(o):
                if isinstance(o, dict):
                    if "id" in o and "name" in o and ("npc" in o or "loot" in o):
                        yield o
                    for vv in o.values():
                        yield from walk(vv)
                elif isinstance(o, list):
                    for it in o:
                        yield from walk(it)

            bosses = list(walk(data))
        for b in bosses:
            if not isinstance(b, dict) or "id" not in b:
                continue
            rows.append(
                {
                    "file": p.name,
                    "stem": stem,
                    "spyglassBossId": int(b["id"]),
                    "name": b.get("name"),
                    "npc": int(b["npc"]) if b.get("npc") is not None else None,
                    "displayID": b.get("displayID"),
                    "hasLoot": bool(b.get("loot")),
                    "idEqualsNpc": (b.get("npc") is not None and int(b["id"]) == int(b["npc"])),
                }
            )
    return rows


def main() -> None:
    rows = load_contribute_bosses()
    with_npc = [r for r in rows if r["npc"] is not None]
    mismatch = [r for r in with_npc if not r["idEqualsNpc"]]
    equal = [r for r in with_npc if r["idEqualsNpc"]]
    no_npc = [r for r in rows if r["npc"] is None]

    # BFD focus
    bfd = [r for r in rows if r["stem"] == "blackfathom_deeps"]

    summary = {
        "finding": (
            "Spyglass AddBossLoot(id) and contribute 'id' are Spyglass internal boss IDs, "
            "NOT creature/NPC IDs. Real NPC is contribute field 'npc' when present."
        ),
        "evidence": {
            "blackfathom_aku_mai": {
                "spyglassBossId": 2910,
                "npc": 4829,
                "source": ".contribute/data/dungeons/blackfathom_deeps.json",
            }
        },
        "counts": {
            "contribute_boss_rows": len(rows),
            "with_npc_field": len(with_npc),
            "spyglass_id_equals_npc": len(equal),
            "spyglass_id_differs_from_npc": len(mismatch),
            "missing_npc_field": len(no_npc),
        },
        "bfd_bosses": bfd,
        "mismatch_sample": mismatch[:25],
    }

    # Enrich candidates → v3 with idKind + real npc when known
    id_to_npc = {r["spyglassBossId"]: r for r in with_npc}
    cand_text = CAND.read_text(encoding="utf-8")
    # rewrite each C[...] block
    def repl(m: re.Match) -> str:
        key = m.group(1)
        body = m.group(2)
        npc_m = re.search(r"npcId\s*=\s*(\d+)", body)
        if not npc_m:
            return m.group(0)
        sid = int(npc_m.group(1))
        info = id_to_npc.get(sid)
        # Always mark idKind
        extra = []
        if info and info["npc"] is not None:
            real = info["npc"]
            if real != sid:
                body2 = re.sub(r"npcId\s*=\s*\d+", f"npcId = {real}", body, count=1)
                extra.append(f"  spyglassBossId = {sid},")
                extra.append('  idKind = "npc_from_spyglass_contribute",')
                extra.append('  previousSpyglassBossId = %d,' % sid)
                # still candidate — contribute npc is still not Forever-verified identity for TX
                if 'status = "conflicting"' in body2:
                    pass
                elif 'status = "candidate"' in body2:
                    body2 = body2.replace(
                        'reason = "exact_name_match_spyglass_only_insufficient_for_verified"',
                        'reason = "npc_mapped_from_spyglass_contribute_still_unverified_for_forever"',
                    )
                body = body2
            else:
                extra.append('  idKind = "npc_equals_spyglass_id",')
                extra.append(f"  spyglassBossId = {sid},")
        else:
            extra.append('  idKind = "spyglass_boss_id_not_npc",')
            extra.append(f"  spyglassBossId = {sid},")
            # keep npcId as the spyglass id for traceability but flag
            if 'status = "candidate"' in body and "spyglass_boss_id" not in body:
                body = body.replace(
                    'reason = "exact_name_match_spyglass_only_insufficient_for_verified"',
                    'reason = "stored_id_is_spyglass_boss_id_not_confirmed_npc",',
                )
        # inject extras after first line of table
        lines = body.split("\n")
        # body starts without leading newline content
        inject = "\n".join(extra)
        if inject:
            body = body.rstrip() + "\n" + inject + "\n"
        return f'C["{key}"] = {{{body}}}'

    # Simpler: regenerate candidate file from old + mapping
    entries = list(
        re.finditer(r'C\["([^"]+)"\]\s*=\s*\{([\s\S]*?)\n\}', cand_text)
    )
    out_lines = [
        "--[[",
        "  Spyglass boss bindings – candidates only (v3).",
        "  QA 2026-11-22 veteran master: Spyglass 'id' is internal boss id, not NPC.",
        "  Real NPC from Spyglass .contribute 'npc' field stored when available;",
        "  still NOT verified Forever identity.",
        "  tools/qa_spyglass_id_type_audit_2026_11_22.py",
        "]]",
        "",
        "local _, ns = ...",
        "ns.BossNpcBindings = ns.BossNpcBindings or {}",
        "ns.BossNpcBindings.candidates = ns.BossNpcBindings.candidates or {}",
        "ns.BossNpcBindings.candidates.spyglass = ns.BossNpcBindings.candidates.spyglass or { byGroup = {} }",
        "local C = ns.BossNpcBindings.candidates.spyglass.byGroup",
        "",
    ]
    mapped = 0
    unmapped = 0
    for em in entries:
        key, body = em.group(1), em.group(2)
        npc_m = re.search(r"npcId\s*=\s*(\d+)", body)
        st_m = re.search(r'status\s*=\s*"([^"]+)"', body)
        name_m = re.search(r'groupName\s*=\s*"([^"]*)"', body)
        mq_m = re.search(r'matchQuality\s*=\s*"([^"]*)"', body)
        sid = int(npc_m.group(1)) if npc_m else None
        info = id_to_npc.get(sid) if sid is not None else None
        status = st_m.group(1) if st_m else "candidate"
        gname = name_m.group(1) if name_m else ""
        mq = mq_m.group(1) if mq_m else "exact"
        if info and info["npc"] is not None:
            real = info["npc"]
            mapped += 1
            id_kind = "npc_from_spyglass_contribute" if real != sid else "npc_equals_spyglass_id"
            reason = (
                "npc_mapped_from_spyglass_contribute_still_unverified_for_forever"
                if real != sid
                else "spyglass_id_equals_npc_still_unverified_for_forever"
            )
            # classic smell keep conflicting
            if status == "conflicting":
                reason = "diverges_or_mapped_but_classic_smell_or_prior_conflict"
            out_lines.append(f'C["{key}"] = {{')
            out_lines.append(f"  npcId = {real},")
            out_lines.append(f"  spyglassBossId = {sid},")
            out_lines.append(f'  idKind = "{id_kind}",')
            out_lines.append(f'  status = "{status if status != "verified" else "candidate"}",')
            out_lines.append('  trust = "spyglass_contribute_npc",')
            out_lines.append('  source = "spyglass",')
            out_lines.append(f'  matchQuality = "{mq}",')
            out_lines.append(f'  groupName = "{gname}",')
            out_lines.append(f'  reason = "{reason}",')
            out_lines.append("  verified = false,")
            out_lines.append("}")
        else:
            unmapped += 1
            out_lines.append(f'C["{key}"] = {{')
            out_lines.append(f"  npcId = {sid},")
            out_lines.append(f"  spyglassBossId = {sid},")
            out_lines.append('  idKind = "spyglass_boss_id_not_npc",')
            out_lines.append(f'  status = "{status if status != "verified" else "candidate"}",')
            out_lines.append('  trust = "spyglass_name_match",')
            out_lines.append('  source = "spyglass",')
            out_lines.append(f'  matchQuality = "{mq}",')
            out_lines.append(f'  groupName = "{gname}",')
            out_lines.append('  reason = "stored_id_is_spyglass_boss_id_not_confirmed_npc",')
            out_lines.append("  verified = false,")
            out_lines.append("}")

    out_lines.append("")
    CAND_OUT.write_text("\n".join(out_lines) + "\n", encoding="utf-8")
    summary["candidates_v3"] = {
        "file": "Data/BossNpcBindings_Spyglass_Candidates_v3.lua",
        "mapped_to_contribute_npc": mapped,
        "still_spyglass_boss_id_only": unmapped,
        "note": "Still candidate/conflicting only — never verified",
    }
    OUT.write_text(json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8")
    print(json.dumps(summary["counts"], indent=2))
    print("mapped", mapped, "unmapped", unmapped)
    print("wrote", OUT)
    print("wrote", CAND_OUT)


if __name__ == "__main__":
    main()

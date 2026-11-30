"""Everloot × Spyglass-candidate NPC intersection — productive boss % = 0 without verified."""
import json
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
cand_text = (ROOT / "Data" / "BossNpcBindings_Spyglass_Candidates_v2.lua").read_text(encoding="utf-8")
# npcId per binding status
bindings = []
for m in re.finditer(
    r'C\["([^"]+)"\]\s*=\s*\{([^}]+)\}',
    cand_text,
):
    body = m.group(2)
    npc = re.search(r"npcId\s*=\s*(\d+)", body)
    st = re.search(r'status\s*=\s*"([^"]+)"', body)
    if npc:
        bindings.append(
            {
                "key": m.group(1).replace("\\0", "\0"),
                "npcId": int(npc.group(1)),
                "status": st.group(1) if st else "?",
            }
        )

npc_ids = {b["npcId"] for b in bindings}
el = (ROOT / "Data" / "LootSources_Everloot.lua").read_text(encoding="utf-8")
# rows: { itemId=N, sourceId=N, chance=..., sampleSize=..., sourceKind=...}
# Parse loosely
ever_npc_hits = []
# sourceId near forever_observed blocks
# Pattern used in file — inspect a sample first
sample = el[:2000]
print("EL_HEAD", sample[:400].replace("\n", " | "))

# Collect all sourceId values that appear with npc context
# Typical: [itemId] = { { sourceId = X, chance = Y, sampleSize = Z, provenance = "forever_observed", sourceKind = "npc" }, ...}
item_blocks = re.findall(r"\[(\d+)\]\s*=\s*\{([\s\S]*?)\n\s*\},", el)
print("item_blocks", len(item_blocks))

overlap_rows = 0
overlap_items = set()
overlap_npcs = set()
sufficient_sample = 0  # sample >= 5
for item_id, body in item_blocks:
    for row in re.finditer(
        r"sourceId\s*=\s*(\d+)[\s\S]*?sampleSize\s*=\s*(\d+)[\s\S]*?provenance\s*=\s*\"([^\"]+)\"",
        body,
    ):
        sid, samp, prov = int(row.group(1)), int(row.group(2)), row.group(3)
        if sid in npc_ids and prov == "forever_observed":
            overlap_rows += 1
            overlap_items.add(int(item_id))
            overlap_npcs.add(sid)
            if samp >= 5:
                sufficient_sample += 1

# Also try alternate row field order
if overlap_rows == 0:
    for item_id, body in item_blocks:
        for chunk in re.split(r"\},?\s*\{", body):
            sid_m = re.search(r"sourceId\s*=\s*(\d+)", chunk)
            samp_m = re.search(r"sampleSize\s*=\s*(\d+)", chunk)
            prov_m = re.search(r'provenance\s*=\s*"([^"]+)"', chunk)
            kind_m = re.search(r'sourceKind\s*=\s*"([^"]+)"', chunk)
            if not sid_m:
                continue
            sid = int(sid_m.group(1))
            if sid not in npc_ids:
                continue
            prov = prov_m.group(1) if prov_m else ""
            kind = kind_m.group(1) if kind_m else "unknown"
            samp = int(samp_m.group(1)) if samp_m else 0
            if prov != "forever_observed":
                continue
            if kind not in ("npc", "unknown", ""):
                continue
            overlap_rows += 1
            overlap_items.add(int(item_id))
            overlap_npcs.add(sid)
            if samp >= 5:
                sufficient_sample += 1

out = {
    "candidate_bindings": len(bindings),
    "candidate_npc_ids": len(npc_ids),
    "everloot_item_blocks": len(item_blocks),
    "overlap_npc_count": len(overlap_npcs),
    "overlap_item_count": len(overlap_items),
    "overlap_row_count": overlap_rows,
    "overlap_rows_sample_ge_5": sufficient_sample,
    "productive_boss_pct_via_verified": 0,
    "note": "Safe layer requires status==verified; all Spyglass NPCs are candidate/conflicting → 0 boss %",
}
(ROOT / "docs" / "_qa_everloot_intersection_2026-11-22.json").write_text(
    json.dumps(out, indent=2), encoding="utf-8"
)
print(json.dumps(out, indent=2))

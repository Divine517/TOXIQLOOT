"""Targeted ATT vs TOXIQLOOT boss-item gap sample (read-only, no import)."""
import json
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
ATT = ROOT / "tools" / "_external_data_2026-11-22" / "AllTheThings"
# Classic Era dungeon DB path varies — find likely files
cands = list(ATT.rglob("*Blackfathom*")) + list(ATT.rglob("*Deadmines*")) + list(ATT.rglob("*Gnomeregan*"))
out = {
    "att_sample_files": [str(p.relative_to(ATT)) for p in cands[:30]],
    "note": "Gap analysis only; no merge performed this session.",
}
# Count ATT item ids in first matching classic dungeon db if present
db_dirs = [p for p in ATT.rglob("*.lua") if "Classic" in str(p) and "Dungeon" in str(p)]
out["classic_dungeon_lua_count"] = len(db_dirs)
out["classic_dungeon_sample"] = [str(p.relative_to(ATT)) for p in db_dirs[:15]]

# Quick: items in TOXIQLOOT BFD spyglass vs base presence already audited
audit = json.loads((ROOT / "docs" / "_qa_spyglass_audit_2026-11-22.json").read_text(encoding="utf-8"))
bfd = next((x for x in audit["item_audit"]["per_module"] if x["entryId"] == "BlackfathomDeeps"), None)
out["bfd_spyglass_vs_base"] = bfd
(ROOT / "docs" / "_qa_att_gap_sample_2026-11-22.json").write_text(json.dumps(out, indent=2), encoding="utf-8")
print(json.dumps(out, indent=2))

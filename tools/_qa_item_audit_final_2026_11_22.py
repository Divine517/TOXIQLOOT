"""Final item-relationship audit after soft-strip."""
import json
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
audit = json.loads((ROOT / "docs" / "_qa_spyglass_audit_2026-11-22.json").read_text(encoding="utf-8"))
strip = {}
sp = ROOT / "docs" / "_qa_soft_strip_2026-11-22.json"
if sp.exists():
    strip = json.loads(sp.read_text(encoding="utf-8"))

removed = int(strip.get("removed_total") or 0)
reported = 988
new_vs_base = int(audit["item_audit"]["actually_new_vs_base_modules"])
already = int(audit["item_audit"]["already_present_in_base"])
exact = int(audit["item_audit"]["exact_boss_new_items_sum"])
soft = int(audit["item_audit"]["soft_boss_new_items_sum"])

# Remaining after strip
remaining_new = new_vs_base - removed
# Soft were the erroneous soft-match ones
faulty_removed = removed
# Exact name boss adds remain candidates (not independently Forever-verified)
confirmed_forever = 0  # none independently verified as Forever boss drops
candidates = remaining_new  # exact name Spyglass → candidate display relations
unclear = 0

out = {
    "reported_additions": reported,
    "actually_new_unique_relations_vs_base": new_vs_base,
    "already_present_relations": already,
    "exact_name_boss_adds": exact,
    "soft_name_boss_adds_initial": soft,
    "soft_removed": removed,
    "remaining_after_soft_strip": remaining_new,
    "fachlich_bestaetigte_forever_ergaenzungen": confirmed_forever,
    "unklare_kandidaten": candidates,
    "fehlerhafte_zuordnungen_entfernt": faulty_removed,
    "note": (
        "Exact Spyglass boss-name loot rows are usable as candidate item lists only. "
        "Not Forever-verified drop identities; no Forever % activation."
    ),
}
(ROOT / "docs" / "_qa_item_audit_final_2026-11-22.json").write_text(
    json.dumps(out, indent=2, ensure_ascii=False), encoding="utf-8"
)
print(json.dumps(out, indent=2, ensure_ascii=False))

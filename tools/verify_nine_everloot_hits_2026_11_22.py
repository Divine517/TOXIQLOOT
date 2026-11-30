#!/usr/bin/env python3
"""Re-audit Everloot itemChances attached via DropRatesVote (the '9' hits)."""
from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
VOTE = ROOT / "Data" / "BossNpcBindings_DropRatesVote.lua"
OUT = ROOT / "docs" / "_verify_nine_everloot_hits_2026-11-22.json"


def main() -> None:
    text = VOTE.read_text(encoding="utf-8", errors="replace")
    # Parse bindings with itemChances sampleSize>=5
    hits = []
    for block in re.finditer(
        r'\["([^"]+\\0[^"]+)"\]\s*=\s*\{([\s\S]*?)\n\s*\},',
        text,
    ):
        body = block.group(2)
        entry = re.search(r'entryId\s*=\s*"([^"]+)"', body)
        group = re.search(r'groupId\s*=\s*"([^"]+)"', body)
        gname = re.search(r'groupName\s*=\s*"([^"]*)"', body)
        npc = re.search(r"npcId\s*=\s*(\d+)", body)
        vote = re.search(r"voteCount\s*=\s*(\d+)", body)
        if not (entry and group and npc):
            continue
        for ic in re.finditer(
            r"\{\s*itemId\s*=\s*(\d+)\s*,\s*chance\s*=\s*([0-9.]+)\s*,\s*sampleSize\s*=\s*(\d+)([\s\S]*?)\}",
            body,
        ):
            sid = int(ic.group(3))
            if sid < 5:
                continue
            hits.append(
                {
                    "entryId": entry.group(1),
                    "groupId": group.group(1),
                    "groupName": gname.group(1) if gname else "",
                    "npcId": int(npc.group(1)),
                    "voteCount": int(vote.group(1)) if vote else None,
                    "itemId": int(ic.group(1)),
                    "chance": float(ic.group(2)),
                    "sampleSize": sid,
                    "npcIdentityProof": "droprates_majority_heuristic_only",
                    "bossIdentityStatus": "candidate",  # NOT verified
                    "everlootMatch": "numeric_(npcId,itemId)_in_everloot",
                    "productiveForeverPercentAllowed": False,
                    "reason": "NPC id only from DropRates vote; freigabe forbids verified status",
                }
            )

    summary = {
        "hits_ge5": len(hits),
        "all_blocked_from_productive_forever_percent": all(
            not h["productiveForeverPercentAllowed"] for h in hits
        ),
        "verified_count": 0,
        "candidate_count": len(hits),
        "hits": hits,
    }
    OUT.write_text(json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8")
    print(json.dumps({k: summary[k] for k in summary if k != "hits"}, indent=2))
    for h in hits:
        print(
            f"{h['entryId']}/{h['groupName']} npc={h['npcId']} item={h['itemId']} "
            f"{h['chance']}% n={h['sampleSize']} -> BLOCKED"
        )


if __name__ == "__main__":
    main()

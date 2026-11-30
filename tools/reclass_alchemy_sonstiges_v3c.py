# -*- coding: utf-8 -*-
"""Hard-map known Alchemy Sonstiges spellIds into fach groups."""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
SRC = ROOT / "Data/Crafting/Alchemy_complete_v3.lua"

# Classic/Forever spell -> group id (from existing Alchemy module)
MAP = {
    2330: "heil_und_manatraenke",  # Minor Healing Potion
    2337: "heil_und_manatraenke",  # Lesser Healing Potion
    3447: "heil_und_manatraenke",  # Healing Potion
    7181: "heil_und_manatraenke",  # Greater Healing Potion
    11457: "heil_und_manatraenke",  # Superior Healing Potion
    11466: "elixiere",  # Gift of Arthas
    17556: "heil_und_manatraenke",  # Major Healing Potion
    22430: "oele_und_sonstiges",  # Refined Scale of Onyxia
    24266: "elixiere",  # Gurubashi Mojo Madness
    435969: "oele_und_sonstiges",  # Isolating Gniodine
    446851: "nutztraenke",  # Jug of Nightmarish Mojo
    1230564: "heil_und_manatraenke",  # Mana Well
    1244421: "flaeschchen",  # Distilled Firewater
    1249633: "oele_und_sonstiges",  # Sulfuric Acid
    # 1263005 Fermentation Vessel / 1263078 Alchemy Lab → stay Sonstiges (tools)
}

text = SRC.read_text(encoding="utf-8")
parts = list(re.finditer(r'\{\s*\n\s*id\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"', text))
groups = []
for i, m in enumerate(parts):
    gid, gname = m.group(1), m.group(2)
    if gid == "Alchemy":
        continue
    chunk = text[m.start() : parts[i + 1].start() if i + 1 < len(parts) else len(text)]
    spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", chunk)]
    groups.append([gid, gname, spells])

buckets = {g[0]: set(g[2]) for g in groups if g[0] != "sonstiges"}
sonst = []
for g in groups:
    if g[0] == "sonstiges":
        sonst = list(g[2])
kept_meta = [(g[0], g[1]) for g in groups if g[0] != "sonstiges"]

leftover = []
for sid in sonst:
    buckets[MAP[sid]].add(sid) if sid in MAP and MAP[sid] in buckets else leftover.append(sid)

header = text.split("groups = {", 1)[0] + "groups = {\n"
body = []
for gid, gname in kept_meta:
    spells = sorted(buckets.get(gid, []))
    body += [
        "    {",
        f'      id = "{gid}",',
        f'      name = "{gname}",',
        '      status = "confirmed",',
        "      items = {",
    ]
    for sid in spells:
        body.append(f'        {{ spellId = {sid}, status = "confirmed" }},')
    body += ["      },", "    },"]
if leftover:
    body += [
        "    {",
        '      id = "sonstiges",',
        '      name = "Sonstiges",',
        '      status = "confirmed",',
        "      items = {",
    ]
    for sid in sorted(set(leftover)):
        body.append(f'        {{ spellId = {sid}, status = "confirmed" }},')
    body += ["      },", "    },"]
SRC.write_text(header + "\n".join(body) + "\n  },\n})\n", encoding="utf-8")
print("alchemy sonstiges", len(sonst), "->", len(leftover), leftover)

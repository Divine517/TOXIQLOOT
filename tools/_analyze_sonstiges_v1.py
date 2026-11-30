# -*- coding: utf-8 -*-
"""One-off: sample Sonstiges names for Eng/Tailor/LW classifiers."""
from __future__ import annotations

import csv
import re
from collections import Counter
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
BUILD = "1.60.1.71037"


def load_names(path: Path) -> dict[int, str]:
    with path.open(encoding="utf-8", newline="") as f:
        return {int(r["ID"]): (r.get("Name_lang") or "") for r in csv.DictReader(f) if r.get("ID")}


def extract_sonstiges(path: Path) -> list[int]:
    text = path.read_text(encoding="utf-8")
    m = re.search(r'name\s*=\s*"Sonstiges"', text)
    if not m:
        return []
    nxt = re.search(r'\{\s*id\s*=\s*"', text[m.end() :])
    chunk = text[m.start() : m.end() + nxt.start() if nxt else len(text)]
    return [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", chunk)]


def main() -> None:
    en = load_names(ROOT / "tools" / "cache" / "wago" / f"SpellName_{BUILD}.csv")
    de = load_names(ROOT / "tools" / "cache" / "wago" / f"SpellName_{BUILD}_deDE.csv")

    for prof in ("Engineering", "Tailoring", "Leatherworking"):
        ids = extract_sonstiges(ROOT / "Data" / "Crafting" / f"{prof}_complete.lua")
        print(f"=== {prof} Sonstiges={len(ids)} ===")
        ends_en: Counter[str] = Counter()
        ends_de: Counter[str] = Counter()
        substr_hits: Counter[str] = Counter()
        candidates = [
            "vest", "weste", "tunic", "tunika", "armor", "rüstung", "ruestung",
            "hat", "hut", "hood", "kapuze", "headband", "stirnband", "cowl", "kutte",
            "dress", "kleid", "robe", "pack", "overall", "harness", "harnisch",
            "mail", "panzer", "panzerung", "kit", "set", "rüstungsset",
            "glove", "handschuh", "stulpen", "gauntlet", "hände", "haende",
            "slipper", "slippers", "schuhe", "boot", "stiefel",
            "shot", "geschoss", "boomstick", "schießeisen", "schiesseisen",
            "blunderbuss", "donnerbüchse", "donnerbuechse", "shotgun", "schrotflinte",
            "dummy", "zielattrappe", "attrappe", "deflector", "deflektor",
            "tube", "röhre", "roehre", "gizmo", "dingsda", "framework", "gerüst", "geruest",
            "strut", "strebe", "grenade", "granate", "sheep", "schaf",
            "recombobulator", "rekombobulator", "ray", "strahl", "mortar", "mörser", "moerser",
            "bolts", "bolzen", "wrench", "schlüssel", "scope", "goggles", "brille",
            "cloak", "umhang", "belt", "gürtel", "bracer", "armschiene",
            "leather", "leder", "hide", "balg", "cured", "gegerbt",
            "cloth", "stoff", "bolt", "ballens", "shirt", "hemd",
            "pants", "hose", "legging", "gamaschen", "mantle", "schulter",
            "boots", "gloves", "hands", "armor kit", "rüstungsverstärkung",
            "rifle", "gewehr", "gun", "schuss", "firework", "feuerwerk",
            "bomb", "bombe", "dynamite", "mine", "pet", "mechanical",
            "modulator", "flux", "spring", "feder", "cog", "zahnrad",
            "parachute", "fallschirm", "transporter", "teleporter", "trinket",
            "net", "netz", "repair", "reparatur", "jumper", "cable", "kabel",
            "amplifier", "verstärker", "verstaerker", "reflector", "reflektor",
            "compass", "kompass", "spyglass", "fernrohr", "lantern", "laterne",
            "flashlight", "taschenlampe", "arcane", "arcane bomb",
            "snowmaster", "world enlarger", "shrink", "verkleiner",
            "khorium", "felsteel", "adamantite", "elemental",
            "pattern", "muster", "plans", "schematics", "bauplan",
        ]
        for sid in ids:
            e = en.get(sid, "")
            d = de.get(sid, "")
            for label, ctr in ((e, ends_en), (d, ends_de)):
                words = re.findall(r"[A-Za-zÄÖÜäöüß']+", label)
                if words:
                    ctr[words[-1].lower()] += 1
            both = f"{e} || {d}".lower()
            for c in candidates:
                if c in both:
                    substr_hits[c] += 1
        print("Top EN endings:", ends_en.most_common(30))
        print("Top DE endings:", ends_de.most_common(30))
        print("Candidate hits:", substr_hits.most_common(40))
        print("Sample 40:")
        for sid in ids[:40]:
            print(f"  {sid}: EN={en.get(sid, '')} | DE={de.get(sid, '')}")
        print()


if __name__ == "__main__":
    main()

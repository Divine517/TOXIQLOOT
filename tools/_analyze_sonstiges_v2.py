# -*- coding: utf-8 -*-
"""Simulate EN+DE concat + proposed keywords for Eng/Tailor/LW."""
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


def classify_eng(n: str) -> str:
    if any(
        k in n
        for k in (
            "gun",
            "rifle",
            "bow",
            "crossbow",
            "schusswaffe",
            "gewehr",
            "bogen",
            "armbrust",
            "blunderbuss",
            "boomstick",
            "schießeisen",
            "schiesseisen",
            "donnerbüchse",
            "donnerbuechse",
            "shotgun",
            "schrotflinte",
            "musket",
        )
    ):
        return "schusswaffen"
    if any(
        k in n
        for k in (
            "scope",
            "zielfernrohr",
            "gyroscopic",
            "stabilizer",
            "stabilisator",
        )
    ):
        return "waffenverbesserungen"
    if any(
        k in n
        for k in (
            "bullet",
            "shot",
            "arrow",
            "kugel",
            "pfeil",
            "munition",
            "ammo",
            "geschoss",
            "slug",
            "patrone",
            "patronen",
        )
    ):
        return "munition"
    if any(
        k in n
        for k in (
            "bomb",
            "dynamite",
            "explosive",
            "charge",
            "mine",
            "bombe",
            "dynamit",
            "spreng",
            "ladung",
            "grenade",
            "granate",
            "mortar",
            "mörser",
            "moerser",
            "the big one",
            "der große",
            "der grosse",
        )
    ):
        return "sprengstoffe"
    if any(k in n for k in ("firework", "rocket", "feuerwerk", "rakete", "cluster")):
        return "feuerwerk"
    if any(
        k in n
        for k in (
            "goggles",
            "helmet",
            "helm",
            "brille",
            "monocle",
            "monokel",
            "target dummy",
            "dummy",
            "zielattrappe",
            "attrappe",
            "shield",
            "deflector",
            "deflektor",
            "reflector",
            "reflektor",
            "cloak",
            "umhang",
            "belt",
            "boot",
            "glove",
            "vambrace",
            "armschiene",
            "parachute",
            "fallschirm",
            "net",
            "netz",
            "ray",
            "strahl",
            "recombobulator",
            "rekombobulator",
            "discombobulator",
            "diskombobulator",
            "jumper cable",
            "überbrückungskabel",
            "ueberbrueckungskabel",
            "remote",
            "fernbedienung",
            "transporter",
            "teleport",
            "shrink",
            "world enlarger",
            "snowmaster",
            "repair",
            "reparatur",
            "trinket",
            "lens",
            "linse",
            "radio",
            "boxing glove",
            "boost",
            "nitro",
            "death ray",
            "todesstrahl",
            "fish attractor",
            "fischanlocker",
            "practice lock",
            "übungsschloss",
            "uebungsschloss",
            "harvester",
            "reaper",
            "ernteschnitter",
            "alarm",
            "robot",
            "bot",
            "dragon gun",
            "flame gun",
        )
    ):
        return "geraete_und_ruestung"
    if any(
        k in n
        for k in (
            "pet",
            "mechanical",
            "squirrel",
            "dragonling",
            "chicken",
            "sheep",
            "schaf",
            "haustier",
            "mechanisch",
        )
    ):
        return "haustiere"
    if any(
        k in n
        for k in (
            "wrench",
            "cog",
            "gear",
            "spring",
            "tube",
            "röhre",
            "roehre",
            "modulator",
            "flux",
            "frame",
            "framework",
            "gerüst",
            "geruest",
            "teil",
            "zahnrad",
            "feder",
            "rohr",
            "gehäuse",
            "gehaeuse",
            "transistor",
            "gyro",
            "gizmo",
            "dingsda",
            "strut",
            "strebe",
            "bolts",
            "bolzen",
            "contact",
            "kontakt",
            "trigger",
            "auslöser",
            "ausloeser",
            "power core",
            "kraftkern",
            "cylinder",
            "zylinder",
            "throttle",
            "blasting powder",
            "sprengpulver",
            "powder",
            "pulver",
            "bronze bar",
            "iron bar",
            "steel bar",
            "whirring",
            "surrend",
        )
    ):
        return "bauteile"
    return "sonstiges"


def classify_tailor(n: str) -> str:
    if any(k in n for k in ("cloak", "cape", "umhang")):
        return "ruestung_umhang"
    if any(
        k in n
        for k in (
            "helm",
            "hood",
            "hat",
            "hut",
            "circlet",
            "reif",
            "cowl",
            "kutte",
            "kopf",
            "turban",
            "kapuze",
            "headband",
            "stirnband",
            "mask",
            "maske",
            "crown",
            "krone",
        )
    ):
        return "ruestung_kopf"
    if any(
        k in n
        for k in (
            "shoulder",
            "mantle",
            "mantel",
            "schulter",
            "pads",
            "amende",
            "epaulet",
        )
    ):
        return "ruestung_schulter"
    if any(k in n for k in ("shirt", "hemd")):
        return "ruestung_hemd"
    if any(
        k in n
        for k in (
            "robe",
            "vest",
            "weste",
            "tunic",
            "tunika",
            "chest",
            "brust",
            "gown",
            "dress",
            "kleid",
            "overall",
            "suit",
            "anzug",
            "jacket",
            "jacke",
            "armor",
            "rüstung",
            "ruestung",
            "vestment",
            "tracht",
            "wraps",
            "wickeltücher",
            "wickeltuecher",
            "clothes",
            "kleidung",
        )
    ):
        return "ruestung_brust"
    if any(
        k in n
        for k in (
            "boot",
            "stiefel",
            "slippers",
            "slipper",
            "schuhe",
            "sandal",
            "pantoffel",
            "footpad",
            "fußlappen",
            "fusslappen",
        )
    ):
        return "ruestung_fuesse"
    if any(
        k in n
        for k in (
            "glove",
            "handschuh",
            "gauntlet",
            "stulpen",
            "handschutz",
            "handwrap",
            "handwickel",
            "mitts",
            "fäustling",
            "faeustling",
            "hands of",
            "hände der",
            "haende der",
        )
    ):
        return "ruestung_haende"
    if any(
        k in n
        for k in (
            "legging",
            "pants",
            "hose",
            "bein",
            "kilt",
            "gamaschen",
            "pantaloon",
            "pantaloons",
        )
    ):
        return "ruestung_beine"
    if any(
        k in n
        for k in (
            "belt",
            "sash",
            "schärpe",
            "schaerpe",
            "gürtel",
            "guertel",
            "cord",
            "kordel",
            "waist",
        )
    ):
        return "ruestung_taille"
    if any(
        k in n
        for k in (
            "bracer",
            "wrist",
            "armschiene",
            "cuffs",
            "bindings",
            "manschette",
        )
    ):
        return "ruestung_armschienen"
    if any(k in n for k in ("bag", "pouch", "tasche", "beutel", "pack")):
        return "taschen"
    if any(
        k in n
        for k in (
            "cloth",
            "bolt",
            "stoff",
            "ballens",
            "mooncloth",
            "felcloth",
            "mageweave",
            "silk",
            "linen",
            "wool",
            "netherweave",
            "zwirn",
        )
    ):
        return "stoffe"
    return "sonstiges"


def classify_lw(n: str) -> str:
    if any(k in n for k in ("cloak", "cape", "umhang")):
        return "ruestung_umhang"
    if any(
        k in n
        for k in (
            "helm",
            "hood",
            "kapuze",
            "cap",
            "headband",
            "stirnband",
            "cowl",
            "kutte",
            "kopf",
            "mask",
            "maske",
            "kopfschutz",
            "hat",
            "hut",
            "coif",
            "crown",
            "krone",
        )
    ):
        return "ruestung_kopf"
    if any(
        k in n
        for k in (
            "shoulder",
            "spaulders",
            "mantle",
            "mantel",
            "schulter",
            "pads",
            "schulterstück",
            "schulterstueck",
            "schiftung",
        )
    ):
        return "ruestung_schulter"
    if any(
        k in n
        for k in (
            "chest",
            "tunic",
            "tunika",
            "vest",
            "weste",
            "jerkin",
            "breast",
            "brust",
            "hauberk",
            "wams",
            "harness",
            "harnisch",
            "armor",
            "rüstung",
            "ruestung",
            "mail",
            "panzer",
            "robe",
            "suit",
            "anzug",
            "woolies",
        )
    ):
        return "ruestung_brust"
    if any(
        k in n
        for k in (
            "glove",
            "handschuh",
            "gauntlet",
            "stulpen",
            "handschutz",
            "handguard",
            "mitts",
            "fäustling",
            "faeustling",
            "claws",
            "klauen",
            "clencher",
        )
    ):
        return "ruestung_haende"
    if any(
        k in n
        for k in (
            "boot",
            "stiefel",
            "schuhe",
            "tread",
            "schreiter",
            "sabaton",
            "footwrap",
            "fußlappen",
            "fusslappen",
            "slipper",
        )
    ):
        return "ruestung_fuesse"
    if any(
        k in n
        for k in (
            "legging",
            "pants",
            "kilt",
            "bein",
            "hose",
            "chaps",
            "gamaschen",
            "beinlinge",
        )
    ):
        return "ruestung_beine"
    if any(
        k in n
        for k in (
            "belt",
            "gürtel",
            "guertel",
            "waist",
            "cord",
            "hüftgurt",
            "hueftgurt",
            "girdle",
            "gurt",
            "waistguard",
            "strap",
        )
    ):
        return "ruestung_taille"
    if any(
        k in n
        for k in (
            "bracer",
            "wrist",
            "armschiene",
            "armschien",
            "armband",
            "armschutz",
            "armguard",
            "wristguard",
            "vambrace",
        )
    ):
        return "ruestung_armschienen"
    if any(
        k in n
        for k in (
            "bag",
            "quiver",
            "pouch",
            "tasche",
            "köcher",
            "koecher",
            "beutel",
            "ammo",
        )
    ):
        return "taschen"
    if any(
        k in n
        for k in (
            "armor kit",
            "rüstungsset",
            "ruestungsset",
            "rüstungsverstärkung",
            "ruestungsverstaerkung",
            "verstärkung",
            "verstaerkung",
        )
    ):
        return "ruestungsverstaerkungen"
    if any(
        k in n
        for k in (
            "cured",
            "hardened",
            "thick ",
            "rugged ",
            "gegerbt",
            "gehärtet",
            "gehaertet",
            "balg",
            "light leather",
            "medium leather",
            "heavy leather",
            "thick leather",
            "rugged leather",
            "leichtes leder",
            "mittleres leder",
            "schweres leder",
            "dickes leder",
            "unverwüstliches leder",
            "unverwuestliches leder",
        )
    ):
        return "materialien"
    return "sonstiges"


def main() -> None:
    en = load_names(ROOT / "tools" / "cache" / "wago" / f"SpellName_{BUILD}.csv")
    de = load_names(ROOT / "tools" / "cache" / "wago" / f"SpellName_{BUILD}_deDE.csv")
    for prof, fn in (
        ("Engineering", classify_eng),
        ("Tailoring", classify_tailor),
        ("Leatherworking", classify_lw),
    ):
        ids = extract_sonstiges(ROOT / "Data" / "Crafting" / f"{prof}_complete.lua")
        moved: Counter[str] = Counter()
        still = []
        for sid in ids:
            label = f"{en.get(sid, '')} {de.get(sid, '')}".lower()
            g = fn(label)
            if g == "sonstiges":
                still.append((sid, en.get(sid, ""), de.get(sid, "")))
            else:
                moved[g] += 1
        print(f"=== {prof}: moved={sum(moved.values())} still={len(still)} ===")
        print("moved:", dict(moved))
        for sid, e, d in still[:50]:
            print(f"  {sid}: {e} | {d}")
        print()


if __name__ == "__main__":
    main()

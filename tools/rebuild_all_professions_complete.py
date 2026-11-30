# -*- coding: utf-8 -*-
"""Rebuild ALL profession *_complete.lua modules.

- Merge missing Forever recipe-like spells from Wago 1.60.1.71037
- Fold Forever skill-band groups into fachliche Kategorien
- German group names; deDE spell names written separately
- Enchanting: split former Sonstiges into rods/neck/trinkets/librams/…
- No invented IDs; no duplicates; unclear → Sonstiges

Writes Data/Crafting/*_complete.lua and updates SpellNames_deDE.lua + audit JSON.
"""
from __future__ import annotations

import csv
import json
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
CACHE = ROOT / "tools" / "cache" / "wago"
CRAFT = ROOT / "Data" / "Crafting"
BUILD = "1.60.1.71037"

SKILL = {
    129: "FirstAid",
    164: "Blacksmithing",
    165: "Leatherworking",
    171: "Alchemy",
    182: "Herbalism",
    185: "Cooking",
    186: "Mining",
    197: "Tailoring",
    202: "Engineering",
    333: "Enchanting",
    356: "Fishing",
    393: "Skinning",
}

MODULE_META = {
    "Alchemy": ("Alchemy", "Alchemie"),
    "Blacksmithing": ("Blacksmithing", "Schmiedekunst"),
    "Leatherworking": ("Leatherworking", "Lederverarbeitung"),
    "Tailoring": ("Tailoring", "Schneiderei"),
    "Engineering": ("Engineering", "Ingenieurskunst"),
    "Enchanting": ("Enchanting", "Verzauberkunst"),
    "Cooking": ("Cooking", "Kochkunst"),
    "FirstAid": ("FirstAid", "Erste Hilfe"),
    "Mining": ("Mining", "Bergbau"),
    "Herbalism": ("Herbalism", "Kräuterkunde"),
    "Fishing": ("Fishing", "Angeln"),
    "Skinning": ("Skinning", "Kürschnerei"),
    "RoguePoisons": ("RoguePoisons", "Gifte"),
}

SRC_FILE = {
    "Alchemy": "Alchemy.lua",
    "Blacksmithing": "Blacksmithing.lua",
    "Leatherworking": "Leatherworking.lua",
    "Tailoring": "Tailoring.lua",
    "Engineering": "Engineering.lua",
    "Enchanting": "Enchanting_complete.lua",  # already merged once
    "Cooking": "Cooking.lua",
    "FirstAid": "FirstAid.lua",
    "Mining": "Mining.lua",
    "Herbalism": "Herbalism.lua",
    "Fishing": "Fishing.lua",
    "Skinning": "Skinning.lua",
    "RoguePoisons": "RoguePoisons.lua",
}


def load_csv(name: str):
    with (CACHE / f"{name}_{BUILD}.csv").open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def load_names(path: Path) -> dict[int, str]:
    with path.open(encoding="utf-8", newline="") as f:
        return {int(r["ID"]): (r.get("Name_lang") or "") for r in csv.DictReader(f) if r.get("ID")}


def module_spells(path: Path) -> set[int]:
    if not path.exists():
        return set()
    return {int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", path.read_text(encoding="utf-8"))}


def module_items(path: Path) -> set[int]:
    if not path.exists():
        return set()
    return {int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", path.read_text(encoding="utf-8"))}


def parse_named_set_groups(path: Path) -> list[tuple[str, str, list[int]]]:
    """Keep Forever named sets (not skill-band 1-75 groups)."""
    if not path.exists():
        return []
    text = path.read_text(encoding="utf-8")
    parts = list(re.finditer(r'id\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"', text))
    out = []
    for i, m in enumerate(parts):
        gid, gname = m.group(1), m.group(2)
        chunk = text[m.start() : parts[i + 1].start() if i + 1 < len(parts) else len(text)]
        spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", chunk)]
        low = gname.lower()
        # skill-band forever groups → fold away
        if re.search(r"forever .+\d+\s*-\s*\d+", low) or re.search(r"forever .+ \d+-\d+", low):
            continue
        if "forever" in low and ("set" in low or "acolyte" in low or "crusader" in low
                                  or "guard" in low or "azure" in low or "cloudy" in low
                                  or "brawler" in low or "defender" in low or "stormrider" in low
                                  or "totemic" in low or "trapper" in low or "wisdom" in low
                                  or "flame" in low or "pearly" in low or "pristine" in low
                                  or "shadow" in low or "shining" in low or "healing potions" in low):
            # Germanize Forever prefix lightly
            de_name = gname
            if gname.startswith("Forever "):
                de_name = "Forever: " + gname[len("Forever "):]
            out.append((gid, de_name, spells))
    return out


def slug(s: str) -> str:
    s = s.lower()
    for a, b in (
        ("ä", "ae"), ("ö", "oe"), ("ü", "ue"), ("ß", "ss"),
        ("–", "_"), ("—", "_"), (" ", "_"), ("-", "_"),
    ):
        s = s.replace(a, b)
    return re.sub(r"[^a-z0-9_]+", "", s)[:48] or "gruppe"


# ---------------------------------------------------------------------------
# Classifiers (EN+DE names). Order matters within each function.
# ---------------------------------------------------------------------------

def classify_enchanting(name: str) -> str:
    n = (name or "").lower()
    if any(k in n for k in ("öl", "oil", "wizardoil", "manaöl", "schattenöl", "brilliant oil", "mana oil")):
        return "oele"
    if any(k in n for k in ("zauberstab", "wand")) and "staff" not in n and "stab" not in n.replace("zauberstab", ""):
        return "zauberstaebe"
    # staves crafted by enchanters (not wands)
    if any(k in n for k in ("soulstaff", "dreamstaff", "radiant staff", "glimmering staff",
                            "schimmernder stab", "seelenstab", "traumstab", "strahlender stab")):
        return "zauberstaebe"
    if re.search(r"\b2h\b", n) or "zweihand" in n or "two-handed" in n or "two handed" in n or "enchant 2h" in n:
        return "zweihandwaffenverzauberungen"
    if re.search(r"\b1h\b", n) or "einhandwaffe" in n or "one-handed" in n or "one handed" in n or "enchant 1h" in n:
        return "einhandwaffenverzauberungen"
    # Schildhand = Off-Hand (must run before generic "schild")
    if any(k in n for k in ("off-hand", "offhand", "nebenhand", "schildhand")):
        return "nebenhandverzauberungen"
    if "necklace" in n or "halskette" in n:
        return "halskettenverzauberungen"
    if (
        "enchant weapon" in n or n.startswith("waffe -") or n.startswith("waffe –")
        or " weapon -" in n or "weapon –" in n
    ):
        return "waffenverzauberungen"
    if any(k in n for k in ("umhang", "cloak")):
        return "umhangverzauberungen"
    if any(k in n for k in ("brust", "chest")):
        return "brustverzauberungen"
    if any(k in n for k in ("stiefel", "füße", "fuesse", "boots", "feet")):
        return "stiefelverzauberungen"
    if any(k in n for k in ("handschuh", "hände", "haende", "gloves", "hands")):
        return "handschuhverzauberungen"
    if any(k in n for k in ("schild", "shield")) and "schildhand" not in n:
        return "schildverzauberungen"
    if any(k in n for k in ("handgelenk", "armschiene", "bracer", "wrist", "armschien")):
        return "armschienenverzauberungen"
    # rods
    if "runed " in n and "rod" in n:
        return "verzauberungsruten"
    if "runenverzierte" in n and "rute" in n:
        return "verzauberungsruten"
    if n.endswith("rute") and "runen" in n:
        return "verzauberungsruten"
    # class relics
    if "libram" in n or "buchband" in n:
        return "buchbaende"
    if "totem" in n:
        return "totems"
    if "idol" in n or "götze" in n or "goetze" in n:
        return "goetzen"
    if any(k in n for k in ("sigil", "siegel", "scroll", "schriftrolle")):
        return "siegel_und_schriftrollen"
    # materials
    if any(k in n for k in (
        "enchanted thorium", "enchanted leather", "verzaubertes thorium", "verzaubertes leder",
        "dust to motes", "staub zu partikel", "truesilver conduit", "echtsilbermedium",
    )):
        return "verzauberte_materialien"
    # trinkets / jewelry crafts
    if any(k in n for k in (
        "heart of the mountain", "herz des berges", "speedstone", "geschwindigkeitsstein",
        "tear of the dreamer", "träne des träumers", "lodestone", "leitstein",
        "stopwatch", "stoppuhr", "broach", "brosche", "orb of", "kugel der",
        "trollshine", "trollschein", "repellent", "abwehrmittel", "prayer tome", "gebetsband",
        "enchanted mushroom", "verzauberter pilz", "mystic mushroom", "mystischer pilz",
        "talons of wrath", "klauen des zorns", "torch of light", "fackel des lichts",
        "essence jar", "gefäß", "gefass", "twisting essence",
        "arcane salvager", "arkaner wiederverwerter", "arcane forge", "arkane schmiede",
        "tenets of the silver", "grundsätze", "grundsaetze", "polished driftwood", "ikone",
        "enchanted lute", "verzauberte laute", "magnificent trollshine",
    )):
        return "schmuck_und_relikte"
    return "sonstiges"


ENCHANT_GROUPS = [
    ("oele", "Öle"),
    ("zauberstaebe", "Zauberstäbe"),
    ("verzauberungsruten", "Verzauberungsruten"),
    ("waffenverzauberungen", "Waffenverzauberungen"),
    ("zweihandwaffenverzauberungen", "Zweihandwaffenverzauberungen"),
    ("einhandwaffenverzauberungen", "Einhandwaffenverzauberungen"),
    ("nebenhandverzauberungen", "Nebenhandverzauberungen"),
    ("halskettenverzauberungen", "Halskettenverzauberungen"),
    ("umhangverzauberungen", "Umhangverzauberungen"),
    ("brustverzauberungen", "Brustverzauberungen"),
    ("stiefelverzauberungen", "Stiefelverzauberungen"),
    ("handschuhverzauberungen", "Handschuhverzauberungen"),
    ("schildverzauberungen", "Schildverzauberungen"),
    ("armschienenverzauberungen", "Armschienenverzauberungen"),
    ("buchbaende", "Buchbände"),
    ("totems", "Totems"),
    ("goetzen", "Götzen"),
    ("siegel_und_schriftrollen", "Siegel und Schriftrollen"),
    ("verzauberte_materialien", "Verzauberte Materialien"),
    ("schmuck_und_relikte", "Schmuckstücke und Relikte"),
    ("sonstiges", "Sonstiges"),
]


def classify_alchemy(name: str) -> str:
    n = (name or "").lower()
    if "flask" in n or "fläschchen" in n or "flaeschchen" in n:
        return "flaeschchen"
    if "transmute" in n or "transmut" in n:
        return "transmutationen"
    if any(k in n for k in ("protection", "schutztrank", "resist", "widerstands")):
        return "schutztraenke"
    if any(k in n for k in ("healing potion", "heiltrank", "mana potion", "manatrank",
                            "rejuvenation", "verjüngung", "verjuengung", "restore",
                            "major healing", "superior healing", "greater healing",
                            "lesser healing", "minor healing", "major mana", "superior mana",
                            "greater mana", "lesser mana", "minor mana")):
        return "heil_und_manatraenke"
    if "elixir" in n or "elixier" in n:
        if any(k in n for k in ("agility", "strength", "intellect", "stamina", "spirit",
                                "beweglichkeit", "stärke", "staerke", "intelligenz",
                                "ausdauer", "willenskraft")):
            return "attributelixiere"
        return "elixiere"
    if any(k in n for k in ("potion", "trank", "trunk")):
        return "nutztraenke"
    if any(k in n for k in ("oil", "öl", "stone", "stein", "cauldron", "kessel", "farbstoff", "treibstoff", "dye")):
        return "oele_und_sonstiges"
    return "sonstiges"


ALCHEMY_GROUPS = [
    ("flaeschchen", "Fläschchen"),
    ("transmutationen", "Transmutationen"),
    ("heil_und_manatraenke", "Heil- und Manatränke"),
    ("schutztraenke", "Schutztränke"),
    ("attributelixiere", "Attributelixiere"),
    ("elixiere", "Elixiere"),
    ("nutztraenke", "Nutztränke"),
    ("oele_und_sonstiges", "Öle und Sonstiges"),
    ("sonstiges", "Sonstiges"),
]


def classify_blacksmithing(name: str) -> str:
    n = (name or "").lower()
    # weapons
    if any(k in n for k in ("dagger", "dolch", "poniard", "poignard", "knife", "messer", "shiv")):
        return "waffen_dolche"
    if any(k in n for k in ("axe", "axt", "äxte", "aexte")) and "pick" not in n:
        return "waffen_aexte"
    if any(k in n for k in (
        "mace", "hammer", "streitkolben", "streitkolb", "maul", "sledge", "schlägel", "schlaegel",
        "zerstörer", "zerstoerer", "pulverisierer", "zertrümmerer", "zertruemmerer",
    )):
        return "waffen_streitkolben"
    if any(k in n for k in ("sword", "schwert", "claymore", "rapier", "champion", "klinge", "zerreißer", "zerreisser")) and "axe" not in n:
        return "waffen_schwerter"
    if any(k in n for k in ("polearm", "halberd", "stangenwaffe", "hellebarde", "spear", "speer")):
        return "waffen_stangenwaffen"
    if any(k in n for k in ("shield", "schild", "buckler", "tartsche")):
        return "schilde"
    if any(k in n for k in ("rute", "rod")) and "runed" not in n:
        return "materialien"
    if "sporen" in n or "spurs" in n:
        return "verbesserungen"
    # armor slots (specific before broad chest)
    if any(k in n for k in ("helm", "helmet", "coif", "crown", "kopf", "circlet", "hood", "kopfschutz")):
        return "ruestung_kopf"
    if any(k in n for k in ("shoulder", "pauldrons", "spaulders", "schulter", "mantle", "schulterstück", "schulterstueck")):
        return "ruestung_schulter"
    if any(k in n for k in ("gauntlet", "glove", "handschuh", "fäustling", "faeustling", "stulpen", "handschutz")):
        return "ruestung_haende"
    if any(k in n for k in ("boot", "greave", "sabaton", "stiefel", "schuhe", "tread", "schreiter")):
        return "ruestung_fuesse"
    if any(k in n for k in ("leggings", "legplates", "pants", "bein", "hose", "kilt", "gamaschen", "beinlinge")):
        return "ruestung_beine"
    if any(k in n for k in ("belt", "girdle", "waist", "gürtel", "guertel", "taille", "hüftgurt", "hueftgurt")):
        return "ruestung_taille"
    if any(k in n for k in ("bracer", "bracelet", "wrist", "armschiene", "armschien", "vambrace", "armschutz")):
        return "ruestung_armschienen"
    if any(k in n for k in ("breastplate", "chestplate", "hauberk", "tunic", "cuirass", "kürass", "kuerass",
                            "brustplatte", "brustharnisch", "chestguard", "chestpiece", "vest", "weste",
                            "brustschutz", "kettenweste", "chain vest", "chainmail", "halsberge",
                            "panzer", "platte", "rüstung", "ruestung")):
        return "ruestung_brust"
    if any(k in n for k in ("sharpen", "weight", "counterweight", "spike", "wetzstein", "schleifstein",
                            "grinding stone", "sharpening stone", "gewicht", "vergütung", "verguetung",
                            "veredelung", "weapon chain", "waffenkette", "zylinder")):
        return "verbesserungen"
    if any(k in n for k in ("bar", "barren", "ingot", "steel", "refine", "smelt", "verhütt", "verhuett")):
        return "materialien"
    return "sonstiges"


BS_GROUPS = [
    ("waffen_dolche", "Waffen – Dolche"),
    ("waffen_aexte", "Waffen – Äxte"),
    ("waffen_streitkolben", "Waffen – Streitkolben"),
    ("waffen_schwerter", "Waffen – Schwerter"),
    ("waffen_stangenwaffen", "Waffen – Stangenwaffen"),
    ("schilde", "Schilde"),
    ("ruestung_kopf", "Rüstung – Kopf"),
    ("ruestung_schulter", "Rüstung – Schulter"),
    ("ruestung_brust", "Rüstung – Brust"),
    ("ruestung_fuesse", "Rüstung – Füße"),
    ("ruestung_haende", "Rüstung – Hände"),
    ("ruestung_beine", "Rüstung – Beine"),
    ("ruestung_taille", "Rüstung – Taille"),
    ("ruestung_armschienen", "Rüstung – Armschienen"),
    ("verbesserungen", "Verbesserungen"),
    ("materialien", "Materialien"),
    ("sonstiges", "Sonstiges"),
]


def classify_lw(name: str) -> str:
    n = (name or "").lower()
    if any(k in n for k in ("cloak", "cape", "umhang", "drape", "tuch", "cover", "bedeckung")):
        return "ruestung_umhang"
    if any(k in n for k in (
        "helm", "hood", "kapuze", "kappe", "headband", "stirnband", "cowl", "gugel", "kutte",
        "kopf", "mask", "maske", "kopfschutz", "coif", "crown", "krone", "bandana",
    )) or re.search(r"\b(hat|hut|cap)\b", n):
        return "ruestung_kopf"
    if any(k in n for k in (
        "shoulder", "spaulders", "mantle", "mantel", "mantelung", "schulter", "pads",
        "schulterstück", "schulterstueck", "schiftung",
    )):
        return "ruestung_schulter"
    if any(k in n for k in (
        "chest", "tunic", "tunika", "vest", "weste", "jerkin", "breast", "brust", "hauberk",
        "wams", "harness", "harnisch", "suit", "anzug",
    )):
        return "ruestung_brust"
    # wrists before hands (DE often uses Handschutz for bracers)
    if any(k in n for k in (
        "bracer", "wrist", "armschiene", "armschien", "armband", "armschutz", "armguard",
        "armschützer", "armschuetzer", "wristguard", "handgelenk",
    )):
        return "ruestung_armschienen"
    if any(k in n for k in (
        "glove", "handschuh", "gauntlet", "stulpen", "handschutz", "handguard", "handschützer",
        "handschuetzer", "mitts", "fäustling", "faeustling", "claws", "klauen", "clencher", "klammerer",
    )):
        return "ruestung_haende"
    if any(k in n for k in (
        "boot", "stiefel", "schuhe", "tread", "treader", "treter", "schreiter", "sabaton",
        "footwrap", "fußlappen", "fusslappen", "slipper", "pantoffel", "sandal", "stomper",
        "stampfer", "hoofwarmer", "hufwärmer", "hufwaermer",
    )):
        return "ruestung_fuesse"
    if any(k in n for k in (
        "legging", "pants", "kilt", "bein", "hose", "chaps", "gamaschen", "beinlinge", "woolies", "wollwäsche", "wollwaesche",
    )):
        return "ruestung_beine"
    if any(k in n for k in (
        "belt", "gürtel", "guertel", "waist", "waistguard", "taillenschutz", "cord", "kordel",
        "hüftgurt", "hueftgurt", "girdle", "gurt", "strap", "riemen", "clasp", "schnalle", "waistcord",
    )):
        return "ruestung_taille"
    if any(k in n for k in ("bag", "quiver", "pouch", "tasche", "köcher", "koecher", "beutel", "ammo")):
        return "taschen"
    if any(k in n for k in (
        "armor kit", "rüstungsset", "ruestungsset", "rüstungsverstärkung", "ruestungsverstaerkung",
        "verstärkung", "verstaerkung",
    )):
        return "ruestungsverstaerkungen"
    if any(k in n for k in (
        "cured", "hardened", "thick leather", "rugged leather", "light leather", "medium leather",
        "heavy leather", "gegerbt", "gehärtet", "gehaertet", "geschmeidiger", "leichtes leder",
        "mittleres leder", "schweres leder", "dickes leder", "robustes leder", "unverwüstliches leder",
        "unverwuestliches leder", "leuchtendes leder", "glowing leather",
    )):
        return "materialien"
    # generic leather armor pieces without slot keywords
    if any(k in n for k in (
        "lederrüstung", "lederruestung", "ledertunika", "harnisch", "panzerung", "panzer",
        "rüstung", "ruestung", "robe", "tunika",
    )):
        return "ruestung_brust"
    return "sonstiges"


LW_GROUPS = [
    ("ruestung_umhang", "Rüstung – Umhang"),
    ("ruestung_kopf", "Rüstung – Kopf"),
    ("ruestung_schulter", "Rüstung – Schulter"),
    ("ruestung_brust", "Rüstung – Brust"),
    ("ruestung_fuesse", "Rüstung – Füße"),
    ("ruestung_haende", "Rüstung – Hände"),
    ("ruestung_beine", "Rüstung – Beine"),
    ("ruestung_taille", "Rüstung – Taille"),
    ("ruestung_armschienen", "Rüstung – Armschienen"),
    ("taschen", "Taschen"),
    ("ruestungsverstaerkungen", "Rüstungsverstärkungen"),
    ("materialien", "Materialien"),
    ("sonstiges", "Sonstiges"),
]


def classify_tailoring(name: str) -> str:
    n = (name or "").lower()
    if any(k in n for k in ("cloak", "cape", "umhang", "shawl", "schal", "drape", "tuch", "scarf")):
        return "ruestung_umhang"
    if any(k in n for k in (
        "helm", "hood", "circlet", "reif", "cowl", "gugel", "kutte", "kopf",
        "turban", "kapuze", "stirnband", "headband", "mütze", "muetze", "mask", "maske",
        "crown", "krone", "monocle", "monokel",
    )) or re.search(r"\b(hat|hut)\b", n):
        return "ruestung_kopf"
    if any(k in n for k in (
        "shoulder", "spaulders", "mantle", "mantel", "mantelung", "schulter", "pads",
        "amende", "epaulet", "schiftung",
    )):
        return "ruestung_schulter"
    if any(k in n for k in ("shirt", "hemd")):
        return "ruestung_hemd"
    if any(k in n for k in (
        "robe", "vest", "weste", "tunic", "tunika", "chest", "brust", "gown", "kleid",
        "overall", "harnisch", "rüstung", "ruestung", "panzer", "dress", "suit", "anzug",
        "jacket", "jacke", "vestment", "tracht", "gewänder", "gewaender",
    )):
        return "ruestung_brust"
    # wrists before hands (EN Wrists beats DE …handschutz); handwraps before bare "wraps"
    if any(k in n for k in (
        "bracer", "wrist", "armschiene", "cuffs", "bindings", "bindung", "manschetten",
        "handgelenk",
    )):
        return "ruestung_armschienen"
    if any(k in n for k in (
        "glove", "handschuh", "gauntlet", "stulpen", "handschutz", "handguard", "handschützer",
        "handschuetzer", "handwrap", "handwickel", "mitts", "fäustling", "faeustling",
        "hände der", "haende der", "hands of",
    )):
        return "ruestung_haende"
    if any(k in n for k in ("wraps", "wickeltücher", "wickeltuecher")):
        return "ruestung_armschienen"
    if any(k in n for k in (
        "boot", "stiefel", "slippers", "slipper", "schuhe", "sandal", "pantoffel",
        "sole", "sohle", "tread", "treter", "footpad", "fußpolster", "fusspolster",
    )):
        return "ruestung_fuesse"
    if any(k in n for k in (
        "legging", "pants", "hose", "bein", "kilt", "gamaschen", "pantaloon", "pantaloons",
    )):
        return "ruestung_beine"
    if any(k in n for k in (
        "belt", "sash", "gürtel", "guertel", "cord", "kordel", "schärpe", "schaerpe",
        "strap", "riemen", "waist",
    )):
        return "ruestung_taille"
    if any(k in n for k in (
        "bag", "pouch", "tasche", "beutel", "pack", "rucksack", "satchel", "ranzen",
        "knapsack", "knappsack",
    )):
        return "taschen"
    if any(k in n for k in (
        "cloth", "bolt", "stoff", "ballen", "mooncloth", "felcloth", "mageweave",
        "silk", "linen", "wool", "netherweave", "leinenballen", "wollballen", "seidenballen",
        "filament", "faden", "zwirn",
    )):
        return "stoffe"
    return "sonstiges"


TAILOR_GROUPS = [
    ("ruestung_umhang", "Rüstung – Umhang"),
    ("ruestung_kopf", "Rüstung – Kopf"),
    ("ruestung_schulter", "Rüstung – Schulter"),
    ("ruestung_brust", "Rüstung – Brust"),
    ("ruestung_hemd", "Rüstung – Hemd"),
    ("ruestung_fuesse", "Rüstung – Füße"),
    ("ruestung_haende", "Rüstung – Hände"),
    ("ruestung_beine", "Rüstung – Beine"),
    ("ruestung_taille", "Rüstung – Taille"),
    ("ruestung_armschienen", "Rüstung – Armschienen"),
    ("taschen", "Taschen"),
    ("stoffe", "Stoffe"),
    ("sonstiges", "Sonstiges"),
]


def classify_engineering(name: str) -> str:
    n = (name or "").lower()
    if any(k in n for k in (
        "gun", "rifle", "bow", "crossbow", "schusswaffe", "gewehr", "bogen", "armbrust",
        "blunderbuss", "donnerbüchse", "donnerbuechse", "schießeisen", "schiesseisen",
        "schrotflinte", "muskete", "mortar", "mörser", "moerser", "drachenwerfer",
    )) and "granate" not in n:
        return "schusswaffen"
    if any(k in n for k in ("scope", "zielfernrohr", "gyroscopic", "stabilizer", "visier")):
        return "waffenverbesserungen"
    if any(k in n for k in (
        "bullet", "shot", "arrow", "kugel", "pfeil", "munition", "ammo", "geschoss",
        "slug", "shell", "patrone", "patronen", "schuss",
    )) and "schusswaffe" not in n:
        return "munition"
    if any(k in n for k in (
        "bomb", "dynamite", "explosive", "charge", "mine", "bombe", "dynamit", "spreng",
        "ladung", "granate", "nitro", "seaforium", "ez-thro", "the big one", "der große", "der grosse",
        "fumigator", "ausräucherer", "ausraeucherer",
    )):
        return "sprengstoffe"
    if any(k in n for k in ("firework", "rocket", "feuerwerk", "rakete", "cluster", "leuchtzeichen", "signalrakete")):
        return "feuerwerk"
    # parts before devices so bolts/gears/triggers land in Bauteile (not "bot"/"net" false hits)
    if any(k in n for k in (
        "wrench", "cog", "gear", "zahnrad", "spring", "tube", "röhre", "roehre", "modulator",
        "flux", "frame", "framework", "gerüst", "geruest", "teil", "feder", "rohr",
        "gehäuse", "gehaeuse", "transistor", "gyro", "bolzen", "bolts", "strebe", "blech",
        "wiring", "throttle", "bronze tube", "iron strut", "gyrochronatom", "contact", "kontakt",
        "trigger", "auslöser", "ausloeser", "power core", "kraftkern", "widget", "apparat",
        "converter", "wandler", "transformer", "umwandler", "cylinder", "zylinder",
        "sandpaper", "sandpapier", "battery", "batterie", "gizmo", "dingsda", "pedal",
    )):
        return "bauteile"
    if any(k in n for k in (
        "goggles", "helmet", "helm", "brille", "monocle", "monokel", "lens", "linse",
        "target dummy", "dummy", "zielattrappe", "attrappe", "shield", "deflector", "deflektor",
        "reflector", "reflektor", "cloak", "umhang", "belt", "gürtel", "guertel", "boot", "glove",
        "vambrace", "unterarmschiene", "waistwrap", "hüfttuch", "huefttuch", "cord", "kordel",
        "strap", "riemen", "rekombobulator", "diskombobulator", "recombobulator", "discombobulator",
        "parachute", "fallschirm", "transporter", "teleporter", "teleport", "trinket", "strahl",
        "ray", "remote", "fernbedienung", "jumper cable", "überbrückungskabel", "ueberbrueckungskabel",
        "fish attractor", "fischanlocker", "practice lock", "übungsschloss", "uebungsschloss",
        "alarm", "radio", "box", "kasten", "disk", "scheibe", "ripper", "zerfetzer",
        "enlarger", "vergrößerer", "vergrosserer", "snowmaster", "schneemeister", "repair",
        "reparatur", "tonk", "controller", "steuerung", "poultryizer", "geflügelisierer",
        "gefluegelisierer", "glider", "gleiter", "weather", "wetter", "stealthman", "tarner",
        "tinker", "tüftel", "tueftel", "generator", "workbench", "werkbank", "saf-t",
        "army knife", "armeemesser", "loot-a-rang", "plünderang", "pluenderang", "carrier",
        "transportkorb", "deployment", "aufstell", "net-o-matic", "projector", "projektor",
        " mind control cap", "gedankenkontrollkappe", "kappe", "harvester", "ernteschnitter",
        "reaper", "salt shaker", "salzstreuer", "soul vessel", "seelengefäß", "seelengefaess",
        "sensor", "goldnetz", "goldwap", "signalcaster", "singalwirker", "reagent bot", "materialbot",
    )):
        return "geraete_und_ruestung"
    if any(k in n for k in (
        "pet", "mechanical", "squirrel", "dragonling", "drachling", "chicken", "huhn",
        "sheep", "schaf", "haustier", "mechanisch", "homing", "smoky", "critter", "kleintier",
        "shrub", "bäumchen", "baeumchen",
    )) or n.endswith("bot") or " bot" in n or "-bot" in n or "reparaturbot" in n or "alarm-o-bot" in n:
        return "haustiere"
    return "sonstiges"


ENG_GROUPS = [
    ("schusswaffen", "Schusswaffen"),
    ("waffenverbesserungen", "Waffenverbesserungen"),
    ("munition", "Munition"),
    ("sprengstoffe", "Sprengstoffe"),
    ("feuerwerk", "Feuerwerk"),
    ("geraete_und_ruestung", "Geräte und Rüstung"),
    ("bauteile", "Bauteile"),
    ("haustiere", "Haustiere"),
    ("sonstiges", "Sonstiges"),
]


def classify_cooking(name: str) -> str:
    n = (name or "").lower()
    if any(k in n for k in ("campfire", "lagerfeuer", "fire")) and "meat" not in n and "fleisch" not in n:
        return "sonstiges"
    if any(k in n for k in ("agility", "beweglichkeit")):
        return "beweglichkeit"
    if any(k in n for k in ("strength", "stärke", "staerke")):
        return "staerke"
    if any(k in n for k in ("intellect", "intelligenz")):
        return "intelligenz"
    if any(k in n for k in ("spirit", "willenskraft")) and "stamina" not in n and "ausdauer" not in n:
        return "willenskraft"
    if any(k in n for k in ("stamina", "ausdauer")):
        return "ausdauer"
    if "mana" in n:
        return "manaessen"
    # Default: crafted cooking recipes are food
    if any(k in n for k in (
        "meat", "fleisch", "steak", "soup", "suppe", "stew", "eintopf", "bread", "brot",
        "pie", "pastete", "cake", "küch", "kuech", "fish", "fisch", "crab", "krebs",
        "clam", "egg", "ei", "sausage", "wurst", "ribs", "ripp", "roast", "braten",
        "geröst", "geroest", "cooked", "gekocht", "grilled", "gegrill", "smoked",
        "geräuch", "geraeuch", "feast", "festmahl", "chowder", "goulash", "gulasch",
        "liver", "leber", "boar", "eber", "wolf", "pork", "schwein", "raven", "spider",
        "scorpid", "kodo", "rumsey", "dirge", "nightfin", "mightfish", "sagefish",
        "spiced", "gewürzt", "gewuerzt", "tender", "zart", "crunchy", "knuspr",
        "filet", "fillet", "bacon", "ham", "schinken", "tea", "tee", "juice", "saft",
        "milk", "milch", "cheese", "käse", "kaese", "cookie", "plätzchen", "plaetzchen",
    )):
        return "essen"
    return "essen"  # cooking skill recipes are food unless clearly not


COOK_GROUPS = [
    ("ausdauer", "Ausdauer"),
    ("beweglichkeit", "Beweglichkeit"),
    ("staerke", "Stärke"),
    ("intelligenz", "Intelligenz"),
    ("willenskraft", "Willenskraft"),
    ("manaessen", "Manaessen"),
    ("essen", "Essen"),
    ("sonstiges", "Sonstiges"),
]


def classify_firstaid(name: str) -> str:
    n = (name or "").lower()
    if any(k in n for k in ("bandage", "verband", "anti-venom", "antivenom", "gegengift")):
        return "verbaende_und_gifte"
    if "potion" in n or "trank" in n:
        return "heiltraenke"
    return "sonstiges"


FA_GROUPS = [
    ("verbaende_und_gifte", "Verbände und Gegengifte"),
    ("heiltraenke", "Heiltränke"),
    ("sonstiges", "Sonstiges"),
]


def classify_mining(name: str) -> str:
    n = (name or "").lower()
    if any(k in n for k in ("smelt", "schmelz", "verhütt", "verhuett", "barren", "ingot")):
        return "schmelzen"
    return "sonstiges"


MINING_GROUPS = [
    ("schmelzen", "Schmelzen"),
    ("sonstiges", "Sonstiges"),
]


def classify_generic(name: str) -> str:
    return "sonstiges"


CLASSIFIERS = {
    "Enchanting": (classify_enchanting, ENCHANT_GROUPS),
    "Alchemy": (classify_alchemy, ALCHEMY_GROUPS),
    "Blacksmithing": (classify_blacksmithing, BS_GROUPS),
    "Leatherworking": (classify_lw, LW_GROUPS),
    "Tailoring": (classify_tailoring, TAILOR_GROUPS),
    "Engineering": (classify_engineering, ENG_GROUPS),
    "Cooking": (classify_cooking, COOK_GROUPS),
    "FirstAid": (classify_firstaid, FA_GROUPS),
    "Mining": (classify_mining, MINING_GROUPS),
}


def write_module(key: str, de_name: str, group_defs: list[tuple[str, str]],
                 buckets: dict[str, list[int]], set_groups: list[tuple[str, str, list[int]]],
                 item_groups: list[tuple[str, str, list[int]]] | None = None) -> Path:
    out = CRAFT / f"{key}_complete.lua"
    lines = [
        "--[[",
        f"  TOXIQLOOT {de_name} – fachliche Gruppen + Forever-Rezepte.",
        f"  tools/rebuild_all_professions_complete.py · Wago {BUILD}",
        "  Anzeigenamen: SpellNames_deDE / Client. IDs unverändert.",
        "]]",
        "",
        "local R = TOXIQLOOT.Registry",
        "R:Add({",
        f'  id = "{key}",',
        '  category = "crafting",',
        f'  name = "{de_name}",',
        '  status = "confirmed",',
        f'  source = "AtlasLoot + Wago Forever DB2 {BUILD}",',
        "  groups = {",
    ]
    used: set[int] = set()
    for gid, gname in group_defs:
        ids = sorted(set(buckets.get(gid, [])))
        if not ids and gid.startswith("einhand"):
            continue
        if not ids:
            continue
        lines.append("    {")
        lines.append(f'      id = "{gid}",')
        lines.append(f'      name = "{gname}",')
        lines.append('      status = "confirmed",')
        lines.append("      items = {")
        for sid in ids:
            used.add(sid)
            lines.append(f'        {{ spellId = {sid}, status = "confirmed" }},')
        lines.append("      },")
        lines.append("    },")
    # Named forever sets (spells not already placed)
    for gid, gname, spells in set_groups:
        remaining = [s for s in spells if s not in used]
        if not remaining:
            continue
        lines.append("    {")
        lines.append(f'      id = "{gid}",')
        esc = gname.replace('"', '\\"')
        lines.append(f'      name = "{esc}",')
        lines.append('      status = "confirmed",')
        lines.append("      items = {")
        for sid in sorted(set(remaining)):
            used.add(sid)
            lines.append(f'        {{ spellId = {sid}, status = "confirmed" }},')
        lines.append("      },")
        lines.append("    },")
    # Item-only groups (herbalism/fishing)
    for gid, gname, items in (item_groups or []):
        if not items:
            continue
        lines.append("    {")
        lines.append(f'      id = "{gid}",')
        lines.append(f'      name = "{gname}",')
        lines.append('      status = "confirmed",')
        lines.append("      items = {")
        for iid in sorted(set(items)):
            lines.append(f'        {{ itemId = {iid}, status = "confirmed" }},')
        lines.append("      },")
        lines.append("    },")
    lines += ["  },", "})", ""]
    out.write_text("\n".join(lines), encoding="utf-8")
    return out


def main() -> int:
    sla = load_csv("SkillLineAbility")
    reagents = {int(r["SpellID"]) for r in load_csv("SpellReagents") if r.get("SpellID")}
    effects = load_csv("SpellEffect")
    created = set()
    for r in effects:
        try:
            if int(r.get("Effect") or 0) == 24 and int(r.get("EffectItemType") or 0) > 0:
                created.add(int(r["SpellID"]))
        except ValueError:
            pass
    en = load_names(CACHE / f"SpellName_{BUILD}.csv")
    de_path = CACHE / f"SpellName_{BUILD}_deDE.csv"
    de = load_names(de_path) if de_path.exists() else {}

    by_skill: dict[int, set[int]] = defaultdict(set)
    for r in sla:
        try:
            skill = int(r["SkillLine"])
            sid = int(r["Spell"])
        except ValueError:
            continue
        if skill in SKILL:
            by_skill[skill].add(sid)

    # Prefer Enchanting_complete as source if present else Enchanting.lua
    if not (CRAFT / "Enchanting_complete.lua").exists():
        SRC_FILE["Enchanting"] = "Enchanting.lua"

    summary = {"build": BUILD, "professions": {}}

    all_craft_spells: set[int] = set()

    for skill_id, key in SKILL.items():
        if key not in MODULE_META:
            continue
        mid, de_name = MODULE_META[key]
        src_name = SRC_FILE.get(key, f"{key}.lua")
        src = CRAFT / src_name
        # fallback
        if not src.exists():
            src = CRAFT / f"{key}.lua"

        existing = module_spells(src)
        # also absorb from non-complete if complete is source but we want all
        base = CRAFT / f"{key}.lua"
        if src.name.endswith("_complete.lua") and base.exists():
            existing |= module_spells(base)

        wago = by_skill.get(skill_id, set())
        recipe_like = {s for s in wago if s in reagents or s in created or s in existing}
        missing = sorted(recipe_like - existing)
        all_spells = sorted(existing | recipe_like)

        classifier, group_defs = CLASSIFIERS.get(key, (classify_generic, [("sonstiges", "Sonstiges")]))
        buckets: dict[str, list[int]] = {gid: [] for gid, _ in group_defs}
        unclear = []

        # Named sets first claim? Better: classify all into fach groups; sets as extra views would duplicate.
        # Spec: no duplicates. So place each spell once in fach group; keep named sets only for spells
        # that would otherwise sit in Sonstiges? Safer: fold everything into fach groups; attach set
        # groups only as documentation in summary, OR keep set groups with exclusive remainder.
        # Approach: classify all; sets omitted as separate groups to avoid dupes — but user liked sets.
        # Place spell in fach group; named set groups skipped for spells already used (write_module).

        for sid in all_spells:
            # Match EN+deDE keywords (Forever craft names often only hit one locale)
            label = f"{en.get(sid, '')} {de.get(sid, '')}".strip() or (de.get(sid) or en.get(sid) or "")
            if not label and sid not in existing:
                unclear.append((sid, "no name – skipped"))
                continue
            gid = classifier(label)
            if gid not in buckets:
                gid = "sonstiges"
            buckets[gid].append(sid)

        set_groups = parse_named_set_groups(base if base.exists() else src)
        # For item-heavy modules
        item_groups = None
        if key in ("Herbalism", "Fishing", "Skinning"):
            # preserve existing item structure with DE names
            item_groups = []
            if src.exists():
                text = src.read_text(encoding="utf-8")
                parts = list(re.finditer(r'id\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"', text))
                for i, m in enumerate(parts):
                    chunk = text[m.start() : parts[i + 1].start() if i + 1 < len(parts) else len(text)]
                    items = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", chunk)]
                    spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", chunk)]
                    gname = m.group(2)
                    # DE normalize
                    rename = {
                        "Apprentice": "Lehrling",
                        "Journeyman": "Geselle",
                        "Expert": "Experte",
                        "Artisan": "Fachmann",
                        "Fishing Pole": "Angelruten",
                        "Fishes": "Fische",
                        "Angeln": "Angeln",
                    }
                    gname = rename.get(gname, gname)
                    if spells:
                        for sid in spells:
                            buckets.setdefault("sonstiges", []).append(sid)
                    if items:
                        item_groups.append((m.group(1), gname, items))
            # also add missing recipe-like as spells in sonstiges
            for sid in missing:
                label = de.get(sid) or en.get(sid) or ""
                if label:
                    buckets.setdefault("sonstiges", []).append(sid)

        out = write_module(key, de_name, group_defs, buckets, set_groups, item_groups)
        placed = sum(len(set(v)) for v in buckets.values())
        all_craft_spells.update(int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", out.read_text(encoding="utf-8")))

        summary["professions"][key] = {
            "source": src.name,
            "existing": len(existing),
            "recipe_like": len(recipe_like),
            "missing_merged": len(missing),
            "written_spells": placed,
            "unclear": len(unclear),
            "groups": {gname: len(set(buckets.get(gid, []))) for gid, gname in group_defs if buckets.get(gid)},
            "set_groups_kept": len(set_groups),
            "out": out.name,
            "sample_missing": [
                {"id": s, "en": en.get(s, ""), "de": de.get(s, "")} for s in missing[:15]
            ],
            "sonstiges_sample": [
                {"id": s, "en": en.get(s, ""), "de": de.get(s, "")}
                for s in sorted(set(buckets.get("sonstiges", [])))[:20]
            ],
        }
        print(f"{key}: existing={len(existing)} +miss={len(missing)} -> {out.name} groups={summary['professions'][key]['groups']}")

    # RoguePoisons (not a SkillLine in SKILL map the same way — keep as complete copy with DE)
    rp = CRAFT / "RoguePoisons.lua"
    if rp.exists():
        spells = sorted(module_spells(rp))
        buckets = {"gifte": spells}
        write_module("RoguePoisons", "Gifte", [("gifte", "Gifte")], buckets, [])
        all_craft_spells.update(spells)
        summary["professions"]["RoguePoisons"] = {
            "written_spells": len(spells),
            "out": "RoguePoisons_complete.lua",
            "groups": {"Gifte": len(spells)},
        }

    # SpellNames_deDE for all craft spells
    nl = [
        "--[[ German spell display names (Wago SpellName deDE, Forever build). ]]",
        f"-- build {BUILD}",
        "local _, ns = ...",
        "ns.SpellNames_deDE = ns.SpellNames_deDE or {}",
        "local N = ns.SpellNames_deDE",
    ]
    de_count = 0
    for sid in sorted(all_craft_spells):
        name = de.get(sid) or ""
        if not name:
            continue
        esc = name.replace("\\", "\\\\").replace('"', '\\"')
        nl.append(f'N[{sid}] = "{esc}"')
        de_count += 1
    (ROOT / "Data" / "SpellNames_deDE.lua").write_text("\n".join(nl) + "\n", encoding="utf-8")
    summary["spell_names_de"] = de_count

    # Expanded group labels safety net
    labels = ROOT / "Data" / "CraftingGroupLabels_deDE.lua"
    labels.write_text(
        """--[[ Display labels for crafting group names (UI only; does not change IDs). ]]
local _, ns = ...

local EXACT = {
  ["Oil"] = "Öle",
  ["Bag"] = "Taschen",
  ["Fishing Pole"] = "Angelruten",
  ["Fishes"] = "Fische",
  ["Shields"] = "Schilde",
  ["Smelting"] = "Schmelzen",
  ["Poisons"] = "Gifte",
  ["Special"] = "Spezial",
  ["Stamina"] = "Ausdauer",
  ["Intellect"] = "Intelligenz",
  ["Agility"] = "Beweglichkeit",
  ["Strength"] = "Stärke",
  ["Spirit"] = "Willenskraft",
  ["Stamina – Spirit"] = "Ausdauer – Willenskraft",
  ["Mana Per 5 Sec."] = "Mana alle 5 Sek.",
  ["Health Per 5 Sec."] = "Gesundheit alle 5 Sek.",
  ["Apprentice"] = "Lehrling",
  ["Journeyman"] = "Geselle",
  ["Expert"] = "Experte",
  ["Artisan"] = "Fachmann",
  ["2H Weapon – Verbesserungen"] = "Zweihandwaffenverzauberungen",
  ["2H Weapon - Verbesserungen"] = "Zweihandwaffenverzauberungen",
  ["Waffe – Verbesserungen"] = "Waffenverzauberungen",
  ["Waffe - Verbesserungen"] = "Waffenverzauberungen",
  ["Umhang – Verbesserungen"] = "Umhangverzauberungen",
  ["Brust – Verbesserungen"] = "Brustverzauberungen",
  ["Füße – Verbesserungen"] = "Stiefelverzauberungen",
  ["Hände – Verbesserungen"] = "Handschuhverzauberungen",
  ["Schild – Verbesserungen"] = "Schildverzauberungen",
  ["Handgelenke – Verbesserungen"] = "Armschienenverzauberungen",
  ["Projektil – Bullet"] = "Munition",
  ["Waffen – Schusswaffen"] = "Schusswaffen",
  ["Teile"] = "Bauteile",
  ["Feuerwerk"] = "Feuerwerk",
  ["Sprengstoffe"] = "Sprengstoffe",
  ["Haustiere"] = "Haustiere",
  ["Rüstung"] = "Rüstung",
  ["Rüstung – Kopf"] = "Rüstung – Kopf",
  ["Rüstung – Schmuck"] = "Rüstung – Schmuck",
  ["Waffe – Verbesserungen"] = "Waffenverbesserungen",
  ["Essen"] = "Essen",
  ["Erste Hilfe"] = "Erste Hilfe",
  ["Sonstiges"] = "Sonstiges",
  ["Zauberstäbe"] = "Zauberstäbe",
}

function ns:CraftingGroupLabel(name)
  if not name or name == "" then return name end
  if EXACT[name] then return EXACT[name] end
  if name:find("^Forever ") then
    return name:gsub("^Forever ", "Forever: ")
  end
  return name
end
""",
        encoding="utf-8",
    )

    report_path = ROOT / "docs" / "PROFESSION-REBUILD-ALL-2026-11-22.json"
    report_path.write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"Wrote {report_path}")
    print(f"SpellNames_deDE={de_count}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

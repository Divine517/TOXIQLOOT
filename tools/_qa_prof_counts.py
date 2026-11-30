import re
from pathlib import Path
ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\Data\Crafting")
for name in ["Alchemy_complete_v3.lua", "Blacksmithing_complete_v3.lua", "Cooking_complete_v3.lua", "FirstAid_complete_v3.lua", "Leatherworking_complete_v3.lua", "Tailoring_complete_v3.lua"]:
    p = ROOT / name
    t = p.read_text(encoding="utf-8")
    spells = set(re.findall(r"spellId\s*=\s*(\d+)", t))
    m = re.search(r'id = "sonstiges"[\s\S]*?items = \{([\s\S]*?)\n\s*\},', t)
    sonst = len(re.findall(r"spellId", m.group(1))) if m else 0
    # also original
    orig = ROOT / name.replace("_v3", "")
    osonst = 0
    ospells = set()
    if orig.exists():
        ot = orig.read_text(encoding="utf-8")
        ospells = set(re.findall(r"spellId\s*=\s*(\d+)", ot))
        om = re.search(r'id = "sonstiges"[\s\S]*?items = \{([\s\S]*?)\n\s*\},', ot)
        osonst = len(re.findall(r"spellId", om.group(1))) if om else 0
    lost = sorted(ospells - spells) if ospells else []
    print(f"{name}: spells={len(spells)} sonst={sonst} orig_sonst={osonst} lost={len(lost)}")

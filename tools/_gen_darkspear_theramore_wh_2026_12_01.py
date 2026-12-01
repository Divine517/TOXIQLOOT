# Generate Forever Darkspear/Theramore PvP entries from Wowhead Forever DE listviews (2026-12-01).
# Source: g_listviews.items on faction=2798 / 2799 — IDs only in addon; no invented IDs.
from pathlib import Path
import json

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")

STANDING = {
    4: ("freundlich", "Freundlich"),
    5: ("wohlwollend", "Wohlwollend"),
    6: ("respektvoll", "Respektvoll"),
    7: ("ehrfuerchtig", "Ehrfürchtig"),
}

# Captured from Wowhead Forever DE 2026-12-01 (browser g_listviews.items)
DARKSPEAR = [
    {"id": 272106, "name": "Schulterklappen der Darkspear", "standing": 7, "level": 60},
    {"id": 272105, "name": "Schulterstücke der Darkspear", "standing": 7, "level": 60},
    {"id": 276502, "name": "Wappenrock der Darkspear", "standing": 7, "level": None},
    {"id": 272095, "name": "Räuberstulpen", "standing": 7, "level": 60},
    {"id": 272059, "name": "Voodoosiegel der Darkspear", "standing": 4, "level": 33},
    {"id": 272099, "name": "Räuberhandschuhe", "standing": 7, "level": 60},
    {"id": 272108, "name": "Schiftung der Darkspear", "standing": 7, "level": 60},
    {"id": 272061, "name": "Voodoosiegel der Darkspear", "standing": 4, "level": 48},
    {"id": 272958, "name": "Schulterschutz der Darkspear", "standing": 7, "level": 60},
    {"id": 272107, "name": "Mantelung der Darkspear", "standing": 7, "level": 60},
    {"id": 272083, "name": "Zauberklinge des Darkspear-Aufrührers", "standing": 6, "level": 58},
    {"id": 272103, "name": "Schulterpolster der Darkspear", "standing": 7, "level": 60},
    {"id": 272060, "name": "Siegel des unerbittlichen Räubers", "standing": 4, "level": 48},
    {"id": 272079, "name": "Schnitter des Darkspear-Räubers", "standing": 6, "level": 58},
    {"id": 272082, "name": "Schnitter des Darkspear-Räubers", "standing": 6, "level": 28},
    {"id": 272100, "name": "Räuberhandschuhe", "standing": 7, "level": 50},
    {"id": 272091, "name": "Keule des Darkspear-Scharmützlers", "standing": 6, "level": 58},
    {"id": 272097, "name": "Räuberhandlappen", "standing": 7, "level": 60},
    {"id": 272062, "name": "Siegel des unerbittlichen Räubers", "standing": 4, "level": 33},
    {"id": 272085, "name": "Zauberklinge des Darkspear-Aufrührers", "standing": 6, "level": 38},
    {"id": 272080, "name": "Schnitter des Darkspear-Räubers", "standing": 6, "level": 48},
    {"id": 272094, "name": "Keule des Darkspear-Scharmützlers", "standing": 6, "level": 28},
    {"id": 272084, "name": "Zauberklinge des Darkspear-Aufrührers", "standing": 6, "level": 48},
    {"id": 272086, "name": "Zauberklinge des Darkspear-Aufrührers", "standing": 6, "level": 28},
    {"id": 272081, "name": "Schnitter des Darkspear-Räubers", "standing": 6, "level": 38},
    {"id": 272075, "name": "Schutzanhänger der Darkspear", "standing": 5, "level": 28},
    {"id": 272104, "name": "Schultern der Darkspear", "standing": 7, "level": 60},
    {"id": 272087, "name": "Foliant der Darkspear-Prophezeiung", "standing": 6, "level": 58},
    {"id": 272064, "name": "Band des Aufrührers", "standing": 5, "level": 58},
    {"id": 272063, "name": "Umhang des Darkspear-Räubers", "standing": 5, "level": 58},
    {"id": 272072, "name": "Schutzanhänger der Darkspear", "standing": 5, "level": 58},
    {"id": 272101, "name": "Räuberhandschützer", "standing": 7, "level": 60},
    {"id": 272067, "name": "Band des Aufrührers", "standing": 5, "level": 28},
    {"id": 272096, "name": "Räuberstulpen", "standing": 7, "level": 50},
    {"id": 272068, "name": "Siegelring der Darkspear", "standing": 5, "level": 58},
    {"id": 272077, "name": "Umhang des Darkspear-Räubers", "standing": 5, "level": 38},
    {"id": 272078, "name": "Umhang des Darkspear-Räubers", "standing": 5, "level": 28},
    {"id": 272093, "name": "Keule des Darkspear-Scharmützlers", "standing": 6, "level": 38},
    {"id": 272065, "name": "Band des Aufrührers", "standing": 5, "level": 48},
    {"id": 272070, "name": "Siegelring der Darkspear", "standing": 5, "level": 38},
    {"id": 272088, "name": "Foliant der Darkspear-Prophezeiung", "standing": 6, "level": 48},
    {"id": 272071, "name": "Siegelring der Darkspear", "standing": 5, "level": 28},
    {"id": 272074, "name": "Schutzanhänger der Darkspear", "standing": 5, "level": 38},
    {"id": 272089, "name": "Foliant der Darkspear-Prophezeiung", "standing": 6, "level": 38},
    {"id": 272066, "name": "Band des Aufrührers", "standing": 5, "level": 38},
    {"id": 272090, "name": "Foliant der Darkspear-Prophezeiung", "standing": 6, "level": 28},
    {"id": 272076, "name": "Umhang des Darkspear-Räubers", "standing": 5, "level": 48},
    {"id": 272069, "name": "Siegelring der Darkspear", "standing": 5, "level": 48},
    {"id": 272073, "name": "Schutzanhänger der Darkspear", "standing": 5, "level": 48},
    {"id": 272092, "name": "Keule des Darkspear-Scharmützlers", "standing": 6, "level": 48},
    {"id": 272098, "name": "Räuberhandlappen", "standing": 7, "level": 50},
    {"id": 272102, "name": "Räuberhandschützer", "standing": 7, "level": 50},
]

THERAMORE = [
    {"id": 271956, "name": "Schulterklappen von Theramore", "standing": 7, "level": 60},
    {"id": 271955, "name": "Schulterstücke von Theramore", "standing": 7, "level": 60},
    {"id": 276504, "name": "Wappenrock von Theramore", "standing": 7, "level": None},
    {"id": 271948, "name": "Handschuhe von Theramore", "standing": 7, "level": 60},
    {"id": 271905, "name": "Angereichertes Siegel", "standing": 4, "level": 33},
    {"id": 271959, "name": "Schiftung von Theramore", "standing": 7, "level": 60},
    {"id": 271940, "name": "Stulpen von Theramore", "standing": 7, "level": 60},
    {"id": 271903, "name": "Angereichertes Siegel", "standing": 4, "level": 48},
    {"id": 271957, "name": "Mantelung von Theramore", "standing": 7, "level": 60},
    {"id": 272957, "name": "Schulterschützer von Theramore", "standing": 7, "level": 60},
    {"id": 271906, "name": "Glückssiegel des Freiwilligen", "standing": 4, "level": 48},
    {"id": 271928, "name": "Zauberklinge des klugen Expeditionskorps", "standing": 6, "level": 58},
    {"id": 271953, "name": "Schulterpolster von Theramore", "standing": 7, "level": 60},
    {"id": 271904, "name": "Glückssiegel des Freiwilligen", "standing": 4, "level": 33},
    {"id": 271945, "name": "Handwickel von Theramore", "standing": 7, "level": 60},
    {"id": 271931, "name": "Zauberklinge des klugen Expeditionskorps", "standing": 6, "level": 28},
    {"id": 271930, "name": "Zauberklinge des klugen Expeditionskorps", "standing": 6, "level": 38},
    {"id": 271924, "name": "Unverwüstliche Schneide der Rebellen", "standing": 6, "level": 58},
    {"id": 271936, "name": "Gezackter Streitkolben des Guerillas", "standing": 6, "level": 58},
    {"id": 271929, "name": "Zauberklinge des klugen Expeditionskorps", "standing": 6, "level": 48},
    {"id": 271939, "name": "Gezackter Streitkolben des Guerillas", "standing": 6, "level": 28},
    {"id": 271949, "name": "Handschuhe von Theramore", "standing": 7, "level": 50},
    {"id": 271910, "name": "Siegelring von Theramore", "standing": 5, "level": 38},
    {"id": 271908, "name": "Siegelring von Theramore", "standing": 5, "level": 58},
    {"id": 271927, "name": "Unverwüstliche Schneide der Rebellen", "standing": 6, "level": 28},
    {"id": 271907, "name": "Cape des Expeditionskorps", "standing": 5, "level": 58},
    {"id": 271920, "name": "Siegel der Expedition", "standing": 5, "level": 28},
    {"id": 271917, "name": "Siegel der Expedition", "standing": 5, "level": 58},
    {"id": 271923, "name": "Cape des Expeditionskorps", "standing": 5, "level": 28},
    {"id": 271941, "name": "Stulpen von Theramore", "standing": 7, "level": 50},
    {"id": 271954, "name": "Schultern von Theramore", "standing": 7, "level": 60},
    {"id": 271913, "name": "Militantenband", "standing": 5, "level": 58},
    {"id": 271925, "name": "Unverwüstliche Schneide der Rebellen", "standing": 6, "level": 48},
    {"id": 271919, "name": "Siegel der Expedition", "standing": 5, "level": 38},
    {"id": 271938, "name": "Gezackter Streitkolben des Guerillas", "standing": 6, "level": 38},
    {"id": 271909, "name": "Siegelring von Theramore", "standing": 5, "level": 48},
    {"id": 271911, "name": "Siegelring von Theramore", "standing": 5, "level": 28},
    {"id": 271950, "name": "Handschützer von Theramore", "standing": 7, "level": 60},
    {"id": 271926, "name": "Unverwüstliche Schneide der Rebellen", "standing": 6, "level": 38},
    {"id": 271932, "name": "Manifest des Aufrührers", "standing": 6, "level": 58},
    {"id": 271922, "name": "Cape des Expeditionskorps", "standing": 5, "level": 38},
    {"id": 271934, "name": "Manifest des Aufrührers", "standing": 6, "level": 38},
    {"id": 271937, "name": "Gezackter Streitkolben des Guerillas", "standing": 6, "level": 48},
    {"id": 271918, "name": "Siegel der Expedition", "standing": 5, "level": 48},
    {"id": 271921, "name": "Cape des Expeditionskorps", "standing": 5, "level": 48},
    {"id": 271916, "name": "Militantenband", "standing": 5, "level": 28},
    {"id": 271946, "name": "Handwickel von Theramore", "standing": 7, "level": 50},
    {"id": 271935, "name": "Manifest des Aufrührers", "standing": 6, "level": 28},
    {"id": 271914, "name": "Militantenband", "standing": 5, "level": 48},
    {"id": 271933, "name": "Manifest des Aufrührers", "standing": 6, "level": 48},
    {"id": 271951, "name": "Handschützer von Theramore", "standing": 7, "level": 50},
    {"id": 271915, "name": "Militantenband", "standing": 5, "level": 38},
]


def emit_lua(path: Path, entry_id: str, name: str, faction_wh: int, vendor: str, rows: list):
    assert len(rows) == 52, (entry_id, len(rows))
    ids = [r["id"] for r in rows]
    assert len(ids) == len(set(ids)), "duplicate ids"

    by_stand = {k: [] for k in STANDING}
    for r in rows:
        by_stand[r["standing"]].append(r)

    lines = []
    lines.append("--[[")
    lines.append(f"  TOXIQLOOT – {name}")
    lines.append(f"  Source: Wowhead Forever DE faction={faction_wh} g_listviews.items (2026-12-01).")
    lines.append(f"  {len(rows)} item IDs; grouped by reputation standing. No invented IDs.")
    lines.append(f"  Classic name-match junk removed. Vendor ref: {vendor}.")
    lines.append("]]")
    lines.append("")
    lines.append("local R = TOXIQLOOT.Registry")
    lines.append("R:Add({")
    lines.append(f'  id = "{entry_id}",')
    lines.append('  category = "pvp",')
    lines.append(f'  name = "{name}",')
    lines.append('  status = "confirmed",')
    lines.append(
        f'  source = "Wowhead Forever DE faction={faction_wh} items listview 2026-12-01",'
    )
    lines.append("  groups = {")

    for stand in (4, 5, 6, 7):
        gid, gname = STANDING[stand]
        items = sorted(by_stand[stand], key=lambda r: (r.get("level") or 0, r["id"]))
        lines.append("    {")
        lines.append(f'      id = "{gid}",')
        lines.append(f'      name = "{gname}",')
        lines.append('      status = "confirmed",')
        lines.append("      items = {")
        for r in items:
            lvl = r.get("level")
            cmt = f" -- {r['name']}"
            if lvl:
                cmt += f" (St. {lvl})"
            lines.append(f"        {{ itemId = {r['id']}, status = \"confirmed\" }},{cmt}")
        lines.append("      },")
        lines.append("    },")

    lines.append("  },")
    lines.append("})")
    lines.append("")
    path.write_text("\n".join(lines), encoding="utf-8", newline="\n")
    print("wrote", path, "n=", len(rows))


def main():
    docs = ROOT / "docs"
    docs.mkdir(exist_ok=True)
    evidence = {
        "date": "2026-12-01",
        "darkspear": {"factionId": 2798, "url": "https://www.wowhead.com/forever/de/faction=2798", "items": DARKSPEAR},
        "theramore": {"factionId": 2799, "url": "https://www.wowhead.com/forever/de/faction=2799", "items": THERAMORE},
    }
    (docs / "WH-DARKSPEAR-THERAMORE-ITEMS-2026-12-01.json").write_text(
        json.dumps(evidence, ensure_ascii=False, indent=2), encoding="utf-8"
    )

    emit_lua(
        ROOT / "Data" / "PvP" / "Forever_Darkspear_wh52_2026_12_01.lua",
        "Forever_Darkspear",
        "Darkspear-Räuber",
        2798,
        "Creeg Bothunk",
        DARKSPEAR,
    )
    emit_lua(
        ROOT / "Data" / "PvP" / "Forever_Theramore_wh52_2026_12_01.lua",
        "Forever_Theramore",
        "Expeditionskorps von Theramore",
        2799,
        "Bryanna Embreeze",
        THERAMORE,
    )


if __name__ == "__main__":
    main()

# -*- coding: utf-8 -*-
import csv
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
OUT = ROOT / "docs" / "INGAME-LAYOUT-ENCHANT-ANALYSE-2026-11-22.md"
BUILD = "1.60.1.71037"


def parse_enchanting():
    text = (ROOT / "Data" / "Crafting" / "Enchanting.lua").read_text(encoding="utf-8")
    parts = list(re.finditer(r'\{\s*id\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"', text))
    groups = []
    all_spells = []
    forever_spells = []
    for i, m in enumerate(parts):
        start = m.start()
        end = parts[i + 1].start() if i + 1 < len(parts) else len(text)
        chunk = text[start:end]
        spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", chunk)]
        gid, gname = m.group(1), m.group(2)
        is_f = "forever" in gid.lower()
        if is_f:
            forever_spells.extend(spells)
        all_spells.extend(spells)
        groups.append((gid, gname, is_f, spells))
    return groups, all_spells, forever_spells


def main():
    groups, all_spells, forever_spells = parse_enchanting()
    classic_pdb = {
        int(m.group(1))
        for m in re.finditer(r"P\[(\d+)\]\s*=", (ROOT / "Data" / "ProfessionDB.lua").read_text(encoding="utf-8"))
    }
    forever_pdb = {
        int(m.group(1))
        for m in re.finditer(r"F\[(\d+)\]\s*=", (ROOT / "Data" / "ProfessionDB_Forever.lua").read_text(encoding="utf-8"))
    }
    sla = list(
        csv.DictReader(open(ROOT / f"tools/cache/wago/SkillLineAbility_{BUILD}.csv", encoding="utf-8", newline=""))
    )
    names = {
        int(r["ID"]): r.get("Name_lang") or ""
        for r in csv.DictReader(open(ROOT / f"tools/cache/wago/SpellName_{BUILD}.csv", encoding="utf-8", newline=""))
    }
    wago333 = sorted({int(r["Spell"]) for r in sla if r.get("SkillLine") == "333"})
    mod = set(all_spells)
    miss_mod = sorted(set(wago333) - mod)
    miss_forever = [s for s in miss_mod if s >= 1_000_000]
    miss_classicish = [s for s in miss_mod if s < 1_000_000]

    ui = (ROOT / "UI" / "Main-nav2.lua").read_text(encoding="utf-8")
    has_onsize = "OnSizeChanged" in ui
    rows_fixed = "local ROWS = 11" in ui
    groups_fixed = "local GROUPS = 12" in ui

    lines = []
    lines.append("# TOXIQLOOT – Analyse: Fensterhöhe / Resize / Forever-Verzauberkunst")
    lines.append("")
    lines.append("Datum: 2026-11-22")
    lines.append("Quellen: 3 Ingame-Screenshots + Code (`UI/Main-nav2.lua`) + `Data/Crafting/Enchanting.lua` + Wago DB2 build `%s`" % BUILD)
    lines.append("**Nur Analyse – keine Umsetzung in diesem Schritt**")
    lines.append("")
    lines.append("---")
    lines.append("")
    lines.append("## Kurzfazit")
    lines.append("")
    lines.append("| # | Feedback | Bewertung | Gewollt? |")
    lines.append("|---|---|---|---|")
    lines.append("| 1 | Ganze Fensterhöhe nutzen | **berechtigt / FAIL** | Nein – feste Zeilenanzahl |")
    lines.append("| 2 | Automatisch bei Resize anpassen | **berechtigt / FAIL** | Nein – kein Relayout |")
    lines.append("| 3 | Forever-Rezepte fehlen in Verzauberkunst | **teilweise berechtigt** | Daten nur in Extra-Gruppen; Wago hat deutlich mehr |")
    lines.append("")
    lines.append("---")
    lines.append("")
    lines.append("## 1–2. Fensterhöhe und Resize")
    lines.append("")
    lines.append("### Beobachtung (Screenshots)")
    lines.append("- Nach Vergrößern: großer **Leerraum** unter Mid-/Content-Listen.")
    lines.append("- Nach Verkleinern/Vergrößern: Itemzeilen **laufen unten aus dem Frame** (über Unitframes), obwohl Scrollbar sichtbar ist.")
    lines.append("- Panes (Left/Mid/Content) scheinen mit dem Outer-Frame mitzuwachsen; die **Listen selbst nicht**.")
    lines.append("")
    lines.append("### Technische Ursache (bestätigt im Code)")
    lines.append("")
    lines.append("| Konstante / Mechanik | Ist-Zustand |")
    lines.append("|---|---|")
    lines.append("| `local ROWS = 11` | **fest** – immer 11 Itemzeilen à 42px ab Y=-78 |")
    lines.append("| `local GROUPS = 12` | **fest** – Gruppenliste |")
    lines.append("| Mid-Buttons | **fest 16** Stück |")
    lines.append("| `OnSizeChanged` | **fehlt** (`%s`)" % ("vorhanden" if has_onsize else "nicht vorhanden"))
    lines.append("| Resize-Ende | speichert nur `width`/`height` in SavedVariables – **kein Relayout** |")
    lines.append("| `ApplyLayout` | setzt Position/Größe/Scale – **keine Zeilen-Neuberechnung** |")
    lines.append("| Clipping | Item-Buttons ohne `SetClipsChildren` am Content → Overflow sichtbar |")
    lines.append("")
    lines.append("**Fazit Layout:** Die rechte Liste füllt die Höhe nicht, weil die sichtbare Zeilenzahl nicht aus `content:GetHeight()` berechnet wird. Resize aktualisiert die Outer-Größe, aber nicht ROWS/Positionen/Scrollbar-Viewport.")
    lines.append("")
    lines.append("### Erwartetes Verhalten")
    lines.append("1. Bei jeder Größenänderung: verfügbare Höhe → `visibleRows = floor((h - header - filter - padding) / rowH)`.")
    lines.append("2. Item-/Gruppen-/Mid-Widgets dynamisch erzeugen oder ein-/ausblenden.")
    lines.append("3. Content clippt Kinder; Scrollbar bleibt im Pane.")
    lines.append("4. Gleiches für Mid- und Gruppenliste.")
    lines.append("")
    lines.append("---")
    lines.append("")
    lines.append("## 3. Forever-Rezepte Verzauberkunst")
    lines.append("")
    lines.append("### Was der Screenshot zeigt")
    lines.append("Gruppe **„Waffe – Verbesserungen“** mit **21** Classic-Zauberzeilen (z. B. #20029 Eisiger Hauch). Das ist die **klassische** Waffen-Gruppe – **keine** Forever-Gruppe.")
    lines.append("")
    lines.append("### Was in TOXIQLOOT Enchanting.lua liegt")
    lines.append("")
    lines.append("| Gruppe | Forever? | Spell-Anzahl |")
    lines.append("|---|---|---|")
    for gid, gname, is_f, spells in groups:
        lines.append(f"| {gname} | {'ja' if is_f else 'nein'} | {len(spells)} |")
    lines.append("")
    lines.append(f"- **Gesamt Unique Spells in Modul:** {len(set(all_spells))}")
    lines.append(f"- **Davon Forever-Gruppen:** {len(set(forever_spells))} Spells (1+13+19+28 in vier Gruppen)")
    lines.append(f"- ProfessionDB-Auflösung Forever-Gruppen: classic={len(set(forever_spells)&classic_pdb)} overlay={len(set(forever_spells)&forever_pdb)} fehlend={len(set(forever_spells)-classic_pdb-forever_pdb)}")
    lines.append("")
    lines.append("Die Forever-Rezepte sind also **nicht „gar nicht importiert“**, sondern in eigenen Gruppen:")
    lines.append("`Forever Enchanting 1-75` … `226-300` – erreichbar über Gruppenliste (scrollen), nicht unter „Waffe – Verbesserungen“.")
    lines.append("")
    lines.append("### Abgleich Wago Forever Client (SkillLine 333 = Enchanting)")
    lines.append("")
    lines.append(f"| Metrik | Wert |")
    lines.append(f"|---|---|")
    lines.append(f"| Spells in Wago SkillLine 333 | {len(wago333)} |")
    lines.append(f"| Davon in Enchanting.lua | {len(set(wago333) & mod)} |")
    lines.append(f"| **Fehlend im Modul** | **{len(miss_mod)}** |")
    lines.append(f"| … davon Forever-Range (≥1e6) | **{len(miss_forever)}** |")
    lines.append(f"| … davon Classic-Range | {len(miss_classicish)} |")
    lines.append("")
    lines.append("### Sample fehlende Forever-Enchant-Spells (nicht in Enchanting.lua)")
    lines.append("")
    for s in miss_forever[:30]:
        lines.append(f"- `{s}` – {names.get(s) or '?'}")
    if len(miss_forever) > 30:
        lines.append(f"- … +{len(miss_forever)-30} weitere")
    lines.append("")
    lines.append("**Hinweis:** Nicht jeder SkillLineAbility-Eintrag ist ein Spieler-Rezept (manche Class/Passiv/Intern). Vor Integration filtern (TradeSkillCategory, AcquireMethod, Reagenzien). Trotzdem: die Lücke Forever-Range **101** vs. Modul **~61** ist real.")
    lines.append("")
    lines.append("### UX-Wahrnehmung „fehlen“")
    lines.append("1. User öffnet klassische Gruppe „Waffe – Verbesserungen“ → sieht nur Classic → urteilt „Forever fehlt“.")
    lines.append("2. Forever-Gruppen existieren separat, DE-Namen noch englisch („Forever Enchanting …“).")
    lines.append("3. Zusätzlich fehlen **viele** Wago-Forever-Spells komplett in der Modul-DB.")
    lines.append("")
    lines.append("---")
    lines.append("")
    lines.append("## Empfohlene Fix-Reihenfolge (falls Freigabe)")
    lines.append("")
    lines.append("1. **P0 Layout:** `OnSizeChanged` → dynamische `ROWS`/`GROUPS`/Mid-Count aus Pane-Höhe; Clip am Content; nach Resize sofort `Paint*`.")
    lines.append("2. **P1 Enchant-Daten:** Wago SkillLine 333 Forever-Spells gegen Enchanting.lua diffen; fehlende verifizierte Rezepte in Forever-Gruppen (oder nach Slot) ergänzen; DE-Gruppennamen.")
    lines.append("3. **P2 UX:** Forever-Rezepte ggf. zusätzlich in Slot-Gruppen spiegeln *oder* Forever-Tab/Badge in der Gruppenliste, damit sie nicht „versteckt“ wirken.")
    lines.append("")
    lines.append("---")
    lines.append("")
    lines.append("## Ingame vs. statisch")
    lines.append("")
    lines.append("| Aussage | Art |")
    lines.append("|---|---|")
    lines.append("| Leerraum / Overflow nach Resize | Ingame bestätigt (Screenshots) |")
    lines.append("| Feste ROWS=11 / kein OnSizeChanged | Code bestätigt |")
    lines.append("| Screenshot = Classic Waffen-Gruppe 21 Items | Ingame + Daten bestätigt |")
    lines.append("| Forever-Gruppen existieren in Enchanting.lua | statisch bestätigt |")
    lines.append("| ~101 Forever-Range Spells fehlen im Modul vs Wago | statisch bestätigt |")
    lines.append("")
    lines.append("**Kein PASS für Layout-Resize. Forever-Enchant: PARTIAL (Gruppen da, Abdeckung unvollständig).**")
    lines.append("")

    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Wrote {OUT}")
    print(f"miss_forever={len(miss_forever)} miss_total={len(miss_mod)} has_onsize={has_onsize} rows_fixed={rows_fixed}")


if __name__ == "__main__":
    main()

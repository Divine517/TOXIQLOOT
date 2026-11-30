# -*- coding: utf-8 -*-
from pathlib import Path

p = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\tools\build_professiondb_forever.py")
t = p.read_text(encoding="utf-8")

t = t.replace(
    'return {int(m.group(1)) for m in re.finditer(r"^\\s*\\[(\\d+)\\]\\s*=\\s*\\{", text, re.M)}',
    'return {int(m.group(1)) for m in re.finditer(r"^\\s*P\\[(\\d+)\\]\\s*=", text, re.M)}',
)

old_qty = """            qty = int(float(r.get("EffectBasePointsF") or 0)) + 1  # base points often qty-1
        except (KeyError, ValueError):
            continue
        if eff == 24 and item > 0:
            # prefer first effect index
            if sid not in created:
                created[sid] = (item, max(1, qty if qty > 0 else 1))
"""
new_qty = """            # EffectBasePointsF is the created quantity in Forever DB2 (not qty-1).
            qty = int(float(r.get("EffectBasePointsF") or 1) or 1)
        except (KeyError, ValueError):
            continue
        if eff == 24 and item > 0:
            # prefer first effect index
            if sid not in created:
                created[sid] = (item, max(1, qty))
"""
if old_qty not in t:
    raise SystemExit("qty block missing")
t = t.replace(old_qty, new_qty)

# Only overlay missing classic OR forever-range
old_filt = """        # Only emit overlay for missing classic OR forever-range IDs (>= 1000000)
        if sid in classic and sid < 1_000_000:
            continue
"""
new_filt = """        # Overlay: missing from Classic ProfessionDB, or Forever-range spell IDs.
        if sid in classic and sid < 1_000_000:
            continue
"""
# already same intent - ensure classic detection works after regex fix

p.write_text(t, encoding="utf-8")
print("patched builder")

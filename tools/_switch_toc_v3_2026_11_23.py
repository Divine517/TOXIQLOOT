"""Switch both TOCs from Data/VendorBuyPrices_v2.lua to v3 and load Services/BuyPrice_Costs_v3.lua (2026-11-23)."""
import pathlib

ROOT = pathlib.Path(__file__).resolve().parents[1]
for name in ("TOXIQLOOT.toc", "TOXIQLOOT_Forever.toc"):
    p = ROOT / name
    raw = p.read_bytes()
    nl = "\r\n" if b"\r\n" in raw else "\n"
    t = raw.decode("utf-8")
    reps = [
        ("Vendor costs (Data/VendorBuyPrices_v2.lua): Tradebook MIT",
         "Vendor costs (Data/VendorBuyPrices_v3.lua = v2 + Forever client ItemSparse BuyPrice only with "
         "AllTheThings/Spyglass vendor proof): Tradebook MIT"),
        ("Services\\BuyPrice_Costs.lua" + nl, "Services\\BuyPrice_Costs.lua" + nl + "Services\\BuyPrice_Costs_v3.lua" + nl),
        ("Data\\VendorBuyPrices_v2.lua" + nl,
         "# Data\\VendorBuyPrices_v2.lua  -- superseded 2026-11-23 by v3 (v2 + ItemSparse BuyPrice with vendor proof)"
         + nl + "Data\\VendorBuyPrices_v3.lua" + nl),
    ]
    for old, new in reps:
        assert t.count(old) == 1, (name, old)
        t = t.replace(old, new)
    p.write_bytes(t.encode("utf-8"))
    print(name, "ok", "crlf" if nl == "\r\n" else "lf")

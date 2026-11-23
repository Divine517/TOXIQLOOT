--[[ TOXIQLOOT – Kaufkosten von Händlern v3 (offline, generiert – nicht von Hand bearbeiten).
  = v2 (unverändert: Tradebook, Spyglass, AllTheThings, AtlasLoot-Düsterbruch) + 317 neue Zeilen
  mit ev="forever_itemsparse_buyprice": Grundpreis aus den Forever-Clientdaten (ItemSparse Build 1.60.1.70790,
  Feld BuyPrice) – nur wenn AllTheThings das Item unter einem klassischen Händler-NPC führt oder eine Spyglass-
  PvP-Händlerliste (AV/AB/WSG) es ohne costs enthält, BuyPrice > 0 und ungleich dem Client-Verkaufserlös ist und
  kein Tradebook-Scan eine Token-Währung meldet. Nur Forever-eigene Händler (NPC >= 250000) zählen nicht.
  Kein Community-Scan, kein Classic-Wowhead-Wert.
  Felder neu: ev, stack (Preis gilt für so viele Stück), rep (benötigter Ruf), npc (ATT-Händler-NPC-IDs).
  Rufrabatt ist nicht eingerechnet (Grundpreis). tools/datenabgleich_2026_11_23.py
]]
local _, ns = ...
local P, CI = {}, {}
ns.VendorBuyPrices = {
  byItem = P,
  costItems = CI,
  currencies = { [1792] = "Ehre", [3402] = "Gunst", [515] = "Ticket" },
  recipeItemBySpell = {},
  attribution = {
    { credit = "Tradebook (Decoupled Lane Studio) CommunityVendors", licence = "MIT" },
    { credit = "Spyglass (Karl-Heinz Schneider)", licence = "MIT" },
    { credit = "AllTheThings", licence = "MIT" },
    { credit = "AtlasLootClassic (Dire Maul PRICE_EXTRA)", licence = "GPL-2.0" },
    { credit = "Forever client ItemSparse BuyPrice (Build 1.60.1.70790), only with vendor proof", licence = "client data" },
  },
}
local R = ns.VendorBuyPrices.recipeItemBySpell
P[85]={copper=62,n=3,src="tradebook"}
P[117]={copperMin=23,copperMax=25,n=32,src="tradebook"}
P[159]={copperMin=23,copperMax=25,n=116,src="tradebook"}
P[193]={copper=48,n=3,src="tradebook"}
P[195]={copper=36,n=3,src="tradebook"}
P[200]={copper=2270,n=6,src="tradebook"}
P[202]={copper=1714,n=6,src="tradebook"}
P[203]={copper=1147,n=6,src="tradebook"}
P[210]={copper=45,n=3,src="tradebook"}
P[236]={copperMin=2516,copperMax=2795,n=9,src="tradebook"}
P[237]={copperMin=2525,copperMax=2805,n=9,src="tradebook"}
P[239]={copperMin=1272,copperMax=1413,n=9,src="tradebook"}
P[285]={copperMin=3200,copperMax=3555,n=10,src="tradebook"}
P[414]={copper=125,n=8,src="tradebook"}
P[422]={copper=500,n=8,src="tradebook"}
P[728]={copper=200,n=1,src="tradebook"}
P[785]={copper=80,n=1,src="tradebook"}
P[837]={copperMin=1012,copperMax=1124,n=11,src="tradebook"}
P[838]={copperMin=1016,copperMax=1128,n=11,src="tradebook"}
P[839]={copperMin=510,copperMax=566,n=11,src="tradebook"}
P[840]={copperMin=768,copperMax=853,n=11,src="tradebook"}
P[843]={copperMin=970,copperMax=1077,n=15,src="tradebook"}
P[844]={copperMin=648,copperMax=720,n=15,src="tradebook"}
P[845]={copperMin=1303,copperMax=1447,n=15,src="tradebook"}
P[846]={copperMin=1307,copperMax=1452,n=15,src="tradebook"}
P[848]={copperMin=1580,copperMax=1755,n=12,src="tradebook"}
P[849]={copperMin=1194,copperMax=1326,n=12,src="tradebook"}
P[854]={copper=3022,n=20,src="tradebook"}
P[858]={copperMin=90,copperMax=100,n=4,src="tradebook"}
P[922]={copperMin=10835,copperMax=12038,n=14,src="tradebook"}
P[924]={copperMin=9875,copperMax=10972,n=12,src="tradebook"}
P[927]={copperMin=6258,copperMax=6953,n=12,src="tradebook"}
P[928]={copperMin=8874,copperMax=9860,n=14,src="tradebook"}
P[929]={copperMin=270,copperMax=300,n=3,src="tradebook"}
P[954]={copper=200,n=2,src="tradebook"}
P[955]={copper=150,n=2,src="tradebook"}
P[1179]={copperMin=113,copperMax=125,n=87,src="tradebook"}
P[1181]={copper=100,n=1,src="tradebook"}
P[1196]={copper=2214,n=18,src="tradebook"}
P[1200]={copper=82,n=3,src="tradebook"}
P[1205]={copperMin=450,copperMax=500,n=83,src="tradebook"}
P[1477]={copper=350,n=1,src="tradebook"}
P[1645]={copperMin=1800,copperMax=2000,n=75,src="tradebook"}
P[1707]={copper=1000,n=8,src="tradebook"}
P[1708]={copperMin=900,copperMax=1000,n=75,src="tradebook"}
P[1711]={copper=300,n=2,src="tradebook"}
P[1836]={copper=31,n=3,src="tradebook"}
P[1844]={copperMin=656,copperMax=728,n=15,src="tradebook"}
P[1853]={copperMin=1521,copperMax=1690,n=10,src="tradebook"}
P[2026]={copper=6286,n=14,src="tradebook"}
P[2070]={copper=25,n=8,src="tradebook"}
P[2120]={copper=50,n=6,src="tradebook"}
P[2132]={copper=102,n=13,src="tradebook"}
P[2143]={copperMin=3550,copperMax=3944,n=6,src="tradebook"}
P[2149]={copperMin=3958,copperMax=4397,n=13,src="tradebook"}
P[2152]={copperMin=5316,copperMax=5906,n=13,src="tradebook"}
P[2153]={copperMin=5335,copperMax=5927,n=13,src="tradebook"}
P[2158]={copper=2066,n=6,src="tradebook"}
P[2159]={copper=4148,n=6,src="tradebook"}
P[2160]={copper=4163,n=6,src="tradebook"}
P[2287]={copperMin=113,copperMax=125,n=32,src="tradebook"}
P[2289]={copper=350,n=1,src="tradebook"}
P[2290]={copper=300,n=3,src="tradebook"}
P[2319]={copper=200,n=1,src="tradebook"}
P[2320]={copperMin=9,copperMax=10,n=71,src="tradebook"}
P[2321]={copperMin=90,copperMax=100,n=53,src="tradebook"}
P[2324]={copperMin=23,copperMax=25,n=49,src="tradebook"}
P[2325]={copperMin=900,copperMax=1000,n=40,src="tradebook"}
P[2372]={copperMin=309,copperMax=343,n=5,src="tradebook"}
P[2373]={copperMin=234,copperMax=259,n=5,src="tradebook"}
P[2374]={copperMin=156,copperMax=173,n=5,src="tradebook"}
P[2375]={copperMin=156,copperMax=173,n=5,src="tradebook"}
P[2376]={copper=447,n=6,src="tradebook"}
P[2380]={copper=37,n=5,src="tradebook"}
P[2381]={copper=75,n=5,src="tradebook"}
P[2383]={copper=57,n=5,src="tradebook"}
P[2384]={copper=37,n=5,src="tradebook"}
P[2385]={copper=37,n=5,src="tradebook"}
P[2386]={copper=77,n=3,src="tradebook"}
P[2387]={copper=38,n=3,src="tradebook"}
P[2389]={copper=59,n=3,src="tradebook"}
P[2391]={copper=38,n=3,src="tradebook"}
P[2392]={copper=413,n=10,src="tradebook"}
P[2393]={copper=206,n=10,src="tradebook"}
P[2394]={copper=416,n=10,src="tradebook"}
P[2395]={copper=322,n=10,src="tradebook"}
P[2396]={copper=215,n=10,src="tradebook"}
P[2397]={copper=215,n=10,src="tradebook"}
P[2399]={copper=217,n=6,src="tradebook"}
P[2401]={copper=330,n=6,src="tradebook"}
P[2402]={copper=219,n=6,src="tradebook"}
P[2403]={copper=220,n=6,src="tradebook"}
P[2423]={copper=42770,n=7,src="tradebook"}
P[2427]={copper=20146,n=7,src="tradebook"}
P[2428]={copper=20222,n=7,src="tradebook"}
P[2431]={copper=10215,n=9,src="tradebook"}
P[2434]={copper=5165,n=9,src="tradebook"}
P[2447]={copper=40,n=1,src="tradebook"}
P[2448]={copper=16158,n=13,src="tradebook"}
P[2451]={copper=43629,n=9,src="tradebook"}
P[2453]={copper=100,n=2,src="tradebook"}
P[2455]={copper=40,n=1,src="tradebook"}
P[2463]={copper=13695,n=9,src="tradebook"}
P[2464]={copper=6871,n=9,src="tradebook"}
P[2465]={copper=12477,n=9,src="tradebook"}
P[2467]={copper=9430,n=10,src="tradebook"}
P[2468]={copper=6310,n=9,src="tradebook"}
P[2469]={copper=6334,n=9,src="tradebook"}
P[2470]={copper=33952,n=8,src="tradebook"}
P[2471]={copper=17040,n=8,src="tradebook"}
P[2472]={copper=34211,n=8,src="tradebook"}
P[2473]={copper=25753,n=9,src="tradebook"}
P[2474]={copper=17233,n=8,src="tradebook"}
P[2475]={copper=17298,n=8,src="tradebook"}
P[2479]={copper=107,n=13,src="tradebook"}
P[2480]={copper=72,n=13,src="tradebook"}
P[2488]={copper=536,n=15,src="tradebook"}
P[2489]={copper=342,n=15,src="tradebook"}
P[2490]={copper=540,n=15,src="tradebook"}
P[2491]={copper=484,n=15,src="tradebook"}
P[2492]={copper=284,n=16,src="tradebook"}
P[2495]={copper=504,n=17,src="tradebook"}
P[2504]={copper=29,n=3,src="tradebook"}
P[2505]={copper=60,n=3,src="tradebook"}
P[2506]={copper=285,n=8,src="tradebook"}
P[2509]={copper=414,n=13,src="tradebook"}
P[2510]={copper=41,n=7,src="tradebook"}
P[2511]={copper=1324,n=7,src="tradebook"}
P[2512]={copperMin=9,copperMax=10,n=62,src="tradebook"}
P[2515]={copperMin=45,copperMax=50,n=59,src="tradebook"}
P[2516]={copperMin=9,copperMax=10,n=47,src="tradebook"}
P[2519]={copperMin=45,copperMax=50,n=44,src="tradebook"}
P[2520]={copperMin=22166,copperMax=24628,n=12,src="tradebook"}
P[2521]={copperMin=27807,copperMax=30896,n=11,src="tradebook"}
P[2522]={copperMin=20294,copperMax=22548,n=10,src="tradebook"}
P[2523]={copperMin=25457,copperMax=28285,n=15,src="tradebook"}
P[2524]={copperMin=17273,copperMax=19192,n=6,src="tradebook"}
P[2525]={copperMin=23841,copperMax=26489,n=11,src="tradebook"}
P[2526]={copperMin=17403,copperMax=19336,n=12,src="tradebook"}
P[2527]={copperMin=26421,copperMax=29356,n=11,src="tradebook"}
P[2528]={copper=51836,n=8,src="tradebook"}
P[2529]={copper=65031,n=7,src="tradebook"}
P[2530]={copper=52219,n=6,src="tradebook"}
P[2531]={copper=56169,n=11,src="tradebook"}
P[2533]={copper=61107,n=7,src="tradebook"}
P[2535]={copper=61556,n=7,src="tradebook"}
P[2593]={copperMin=135,copperMax=150,n=16,src="tradebook"}
P[2594]={copperMin=1350,copperMax=1500,n=17,src="tradebook"}
P[2595]={copperMin=1800,copperMax=2000,n=16,src="tradebook"}
P[2596]={copperMin=108,copperMax=120,n=16,src="tradebook"}
P[2604]={copperMin=45,copperMax=50,n=52,src="tradebook"}
P[2605]={copperMin=90,copperMax=100,n=38,src="tradebook"}
P[2618]={copper=26639,n=7,src="tradebook"}
P[2678]={copperMin=9,copperMax=10,n=46,src="tradebook"}
P[2686]={copper=50,n=2,src="tradebook"}
P[2692]={copperMin=36,copperMax=40,n=37,src="tradebook"}
P[2697]={copper=400,n=1,src="tradebook"}
P[2698]={copper=400,n=1,src="tradebook"}
P[2699]={copper=800,n=1,src="tradebook"}
P[2700]={copper=400,n=1,src="tradebook"}
P[2701]={copper=1600,n=1,src="tradebook"}
P[2880]={copperMin=90,copperMax=100,n=63,src="tradebook"}
P[2889]={copper=240,n=1,src="tradebook"}
P[2894]={copper=50,n=2,src="tradebook"}
P[2928]={copperMin=18,copperMax=20,n=29,src="tradebook"}
P[2930]={copperMin=45,copperMax=50,n=11,src="tradebook"}
P[3013]={copper=100,n=2,src="tradebook"}
P[3026]={copperMin=3431,copperMax=3812,n=20,src="tradebook"}
P[3027]={copperMin=5715,copperMax=6349,n=13,src="tradebook"}
P[3111]={copperMin=38,copperMax=42,n=31,src="tradebook"}
P[3137]={copperMin=6834,copperMax=7593,n=22,src="tradebook"}
P[3355]={copper=200,n=1,src="tradebook"}
P[3371]={copperMin=18,copperMax=20,n=64,src="tradebook"}
P[3372]={copperMin=180,copperMax=200,n=52,src="tradebook"}
P[3385]={copper=120,n=3,src="tradebook"}
P[3420]={copper=5000,n=3,src="tradebook"}
P[3421]={copper=200,n=3,src="tradebook"}
P[3466]={copperMin=1800,copperMax=2000,n=48,src="tradebook"}
P[3587]={copper=14314,n=9,src="tradebook"}
P[3588]={copper=14365,n=9,src="tradebook"}
P[3589]={copperMin=519,copperMax=576,n=11,src="tradebook"}
P[3597]={copper=1081,n=6,src="tradebook"}
P[3600]={copper=24,n=6,src="tradebook"}
P[3603]={copper=145,n=8,src="tradebook"}
P[3606]={copper=147,n=2,src="tradebook"}
P[3678]={copper=400,n=1,src="tradebook"}
P[3679]={copper=400,n=1,src="tradebook"}
P[3680]={copper=1600,n=1,src="tradebook"}
P[3681]={copper=1600,n=1,src="tradebook"}
P[3682]={copperMin=1440,copperMax=1600,n=3,src="tradebook"}
P[3683]={copper=1600,n=1,src="tradebook"}
P[3703]={copper=131,n=1,src="tradebook"}
P[3713]={copperMin=144,copperMax=160,n=31,src="tradebook"}
P[3735]={copper=1800,n=1,src="tradebook"}
P[3770]={copperMin=450,copperMax=500,n=32,src="tradebook"}
P[3771]={copperMin=900,copperMax=1000,n=32,src="tradebook"}
P[3857]={copperMin=450,copperMax=500,n=41,src="tradebook"}
P[3927]={copper=2000,n=8,src="tradebook"}
P[3928]={copper=1000,n=1,src="tradebook"}
P[4289]={copperMin=45,copperMax=50,n=56,src="tradebook"}
P[4291]={copperMin=450,copperMax=500,n=47,src="tradebook"}
P[4304]={copper=1200,n=1,src="tradebook"}
P[4340]={copperMin=315,copperMax=350,n=40,src="tradebook"}
P[4341]={copperMin=450,copperMax=500,n=40,src="tradebook"}
P[4342]={copperMin=2250,copperMax=2500,n=40,src="tradebook"}
P[4357]={copper=16,n=7,src="tradebook"}
P[4361]={copper=480,n=1,src="tradebook"}
P[4363]={copper=200,n=1,src="tradebook"}
P[4364]={copper=48,n=5,src="tradebook"}
P[4371]={copper=800,n=1,src="tradebook"}
P[4382]={copper=2400,n=1,src="tradebook"}
P[4389]={copper=3000,n=2,src="tradebook"}
P[4399]={copperMin=180,copperMax=200,n=28,src="tradebook"}
P[4400]={copperMin=1800,copperMax=2000,n=28,src="tradebook"}
P[4404]={copper=100,n=1,src="tradebook"}
P[4424]={copper=400,n=1,src="tradebook"}
P[4470]={copperMin=35,copperMax=38,n=56,src="tradebook"}
P[4499]={copper=100000,n=6,src="tradebook"}
P[4536]={copperMin=23,copperMax=25,n=39,src="tradebook"}
P[4537]={copper=125,n=12,src="tradebook"}
P[4538]={copper=500,n=12,src="tradebook"}
P[4539]={copper=1000,n=12,src="tradebook"}
P[4540]={copperMin=23,copperMax=25,n=31,src="tradebook"}
P[4541]={copperMin=113,copperMax=125,n=21,src="tradebook"}
P[4542]={copperMin=450,copperMax=500,n=21,src="tradebook"}
P[4544]={copperMin=900,copperMax=1000,n=21,src="tradebook"}
P[4599]={copperMin=1800,copperMax=2000,n=32,src="tradebook"}
P[4601]={copperMin=1800,copperMax=2000,n=21,src="tradebook"}
P[4602]={copper=2000,n=12,src="tradebook"}
P[4603]={copper=80,n=8,src="tradebook"}
P[4605]={copperMin=113,copperMax=125,n=11,src="tradebook"}
P[4606]={copperMin=450,copperMax=500,n=11,src="tradebook"}
P[4607]={copperMin=900,copperMax=1000,n=11,src="tradebook"}
P[4608]={copperMin=1800,copperMax=2000,n=11,src="tradebook"}
P[4782]={copperMin=1869,copperMax=2076,n=2,src="tradebook"}
P[4788]={copperMin=2370,copperMax=2633,n=2,src="tradebook"}
P[4798]={copper=5832,n=1,src="tradebook"}
P[4820]={copper=8320,n=2,src="tradebook"}
P[4821]={copper=6541,n=1,src="tradebook"}
P[4827]={copper=3748,n=2,src="tradebook"}
P[4829]={copper=4153,n=1,src="tradebook"}
P[5173]={copperMin=90,copperMax=100,n=11,src="tradebook"}
P[5236]={copper=14394,n=4,src="tradebook"}
P[5483]={copper=140,n=1,src="tradebook"}
P[5484]={copper=240,n=1,src="tradebook"}
P[5485]={copper=400,n=1,src="tradebook"}
P[5486]={copper=440,n=1,src="tradebook"}
P[5488]={copper=400,n=1,src="tradebook"}
P[5565]={copperMin=4500,copperMax=5000,n=23,src="tradebook"}
P[5640]={copper=100,n=3,src="tradebook"}
P[5642]={copper=1800,n=3,src="tradebook"}
P[5643]={copper=2000,n=1,src="tradebook"}
P[5771]={copper=200,n=4,src="tradebook"}
P[5772]={copperMin=450,copperMax=500,n=8,src="tradebook"}
P[5786]={copper=550,n=3,src="tradebook"}
P[5787]={copper=600,n=3,src="tradebook"}
P[5788]={copper=650,n=1,src="tradebook"}
P[5973]={copperMin=585,copperMax=650,n=3,src="tradebook"}
P[6039]={copper=5000,n=1,src="tradebook"}
P[6047]={copper=4400,n=1,src="tradebook"}
P[6053]={copper=800,n=2,src="tradebook"}
P[6054]={copper=900,n=1,src="tradebook"}
P[6055]={copper=1500,n=1,src="tradebook"}
P[6068]={copper=1500,n=1,src="tradebook"}
P[6217]={copperMin=112,copperMax=124,n=44,src="tradebook"}
P[6256]={copperMin=21,copperMax=23,n=45,src="tradebook"}
P[6260]={copperMin=45,copperMax=50,n=47,src="tradebook"}
P[6261]={copperMin=900,copperMax=1000,n=27,src="tradebook"}
P[6270]={copper=200,n=5,src="tradebook"}
P[6272]={copper=300,n=4,src="tradebook"}
P[6274]={copperMin=360,copperMax=400,n=5,src="tradebook"}
P[6275]={copper=800,n=3,src="tradebook"}
P[6289]={copper=20,n=7,src="tradebook"}
P[6303]={copper=20,n=8,src="tradebook"}
P[6308]={copper=40,n=8,src="tradebook"}
P[6325]={copper=40,n=7,src="tradebook"}
P[6326]={copper=40,n=3,src="tradebook"}
P[6328]={copper=400,n=7,src="tradebook"}
P[6330]={copperMin=1080,copperMax=1200,n=6,src="tradebook"}
P[6342]={copper=300,n=9,src="tradebook"}
P[6349]={copper=500,n=3,src="tradebook"}
P[6362]={copper=80,n=7,src="tradebook"}
P[6368]={copper=400,n=6,src="tradebook"}
P[6369]={copper=2200,n=6,src="tradebook"}
P[6377]={copper=1000,n=2,src="tradebook"}
P[6401]={copper=990,n=1,src="tradebook"}
P[6474]={copper=550,n=1,src="tradebook"}
P[6475]={copper=1500,n=1,src="tradebook"}
P[6530]={copperMin=90,copperMax=100,n=41,src="tradebook"}
P[6532]={copperMin=225,copperMax=250,n=35,src="tradebook"}
P[6533]={copperMin=225,copperMax=250,n=8,src="tradebook"}
P[6892]={copper=250,n=1,src="tradebook"}
P[7087]={copper=1200,n=1,src="tradebook"}
P[7089]={copper=1500,n=1,src="tradebook"}
P[7362]={copper=2000,n=1,src="tradebook"}
P[7371]={copper=2000,n=3,src="tradebook"}
P[7451]={copper=2800,n=2,src="tradebook"}
P[7560]={copper=1200,n=1,src="tradebook"}
P[7613]={copper=1800,n=1,src="tradebook"}
P[7733]={items={{7740,1},{7741,1}},trade=true,src="att"}
P[7968]={items={{7970,1}},trade=true,src="att"}
P[8343]={copperMin=1800,copperMax=2000,n=40,src="tradebook"}
P[8485]={copper=4000,n=1,src="tradebook"}
P[8486]={copper=4000,n=1,src="tradebook"}
P[8487]={copper=4000,n=1,src="tradebook"}
P[8488]={copper=4000,n=1,src="tradebook"}
P[8489]={copper=6000,n=1,src="tradebook"}
P[8500]={copper=5000,n=1,src="tradebook"}
P[8501]={copper=5000,n=1,src="tradebook"}
P[8766]={copperMin=3600,copperMax=4000,n=64,src="tradebook"}
P[8923]={copperMin=180,copperMax=200,n=11,src="tradebook"}
P[8924]={copperMin=90,copperMax=100,n=11,src="tradebook"}
P[8925]={copperMin=2250,copperMax=2500,n=33,src="tradebook"}
P[9240]={items={{9241,1}},trade=true,src="att"}
P[9260]={copper=1600,src="atlasloot"}
P[9301]={copper=10000,n=2,src="tradebook"}
P[9372]={items={{9379,1},{11086,1}},trade=true,src="att"}
P[9718]={items={{3466,4},{3486,2},{3859,4},{7068,2},{9719,1}},trade=true,src="att"}
P[10284]={copperMin=180,copperMax=200,n=11,src="tradebook"}
P[10290]={copperMin=2250,copperMax=2500,n=27,src="tradebook"}
P[10311]={copper=3000,n=2,src="tradebook"}
P[10314]={copper=4000,n=2,src="tradebook"}
P[10317]={copper=4000,n=2,src="tradebook"}
P[10321]={copper=4500,n=2,src="tradebook"}
P[10323]={copper=4500,n=2,src="tradebook"}
P[10325]={copper=10000,n=2,src="tradebook"}
P[10326]={copper=5000,n=2,src="tradebook"}
P[10393]={copper=5000,n=1,src="tradebook"}
P[10394]={copper=5000,n=1,src="tradebook"}
P[10647]={copper=2000,n=10,src="tradebook"}
P[10648]={copper=500,n=10,src="tradebook"}
P[10938]={copper=800,n=8,src="tradebook"}
P[10940]={copper=800,n=7,src="tradebook"}
P[11023]={copper=10000,n=1,src="tradebook"}
P[11039]={copper=800,n=1,src="tradebook"}
P[11101]={copper=2500,n=1,src="tradebook"}
P[11163]={copper=3000,n=1,src="tradebook"}
P[11223]={copper=5800,n=1,src="tradebook"}
P[11291]={copperMin=4050,copperMax=4500,n=39,src="tradebook"}
P[12162]={copper=3000,n=2,src="tradebook"}
P[12164]={copper=4400,n=1,src="tradebook"}
P[12226]={copper=25,n=1,src="tradebook"}
P[12228]={copperMin=4500,copperMax=5000,n=5,src="tradebook"}
P[12231]={copperMin=2700,copperMax=3000,n=2,src="tradebook"}
P[12232]={copper=5000,n=1,src="tradebook"}
P[12363]={copper=500000,n=1,src="tradebook"}
P[12731]={items={{12709,1},{19901,1}},trade=true,src="att"}
P[13310]={copper=2000,n=1,src="tradebook"}
P[13354]={items={{13370,1}},trade=true,src="att"}
P[13356]={items={{13370,1}},trade=true,src="att"}
P[13357]={items={{13370,1}},trade=true,src="att"}
P[13464]={copper=400,n=1,src="tradebook"}
P[13468]={copper=500000,n=1,src="tradebook"}
P[13477]={copper=12000,n=2,src="tradebook"}
P[13478]={copper=13000,n=2,src="tradebook"}
P[13517]={items={{263439,10}},src="spyglass"}
P[13626]={items={{13752,1}},trade=true,src="att"}
P[13898]={copper=288699,n=3,src="tradebook"}
P[13940]={copper=16000,n=1,src="tradebook"}
P[13941]={copper=16000,n=1,src="tradebook"}
P[13943]={copper=16000,n=1,src="tradebook"}
P[14341]={copperMin=4500,copperMax=5000,n=27,src="tradebook"}
P[14630]={copper=1000,n=1,src="tradebook"}
P[15198]={copper=36000,side="A",src="spyglass"}
P[15902]={copper=80000,src="att"}
P[15906]={copper=2138,n=3,src="tradebook"}
P[15909]={copper=22107,n=3,src="tradebook"}
P[16041]={copper=12000,n=2,src="tradebook"}
P[16042]={copper=12000,n=2,src="tradebook"}
P[16060]={copperMin=360,copperMax=400,n=7,src="tradebook"}
P[16072]={copperMin=9000,copperMax=10000,n=2,src="tradebook"}
P[16084]={copper=10000,n=1,src="tradebook"}
P[16112]={copper=2200,n=1,src="tradebook"}
P[16113]={copper=5000,n=1,src="tradebook"}
P[16217]={copper=12000,n=2,src="tradebook"}
P[17034]={copperMin=180,copperMax=200,n=23,src="tradebook"}
P[17035]={copperMin=360,copperMax=400,n=23,src="tradebook"}
P[17062]={copper=2200,n=6,src="tradebook"}
P[17187]={copper=1078,n=6,src="tradebook"}
P[17348]={copper=1000,n=1,src="tradebook"}
P[17349]={copper=500,n=1,src="tradebook"}
P[17351]={copper=1000,n=1,src="tradebook"}
P[17352]={copper=500,n=1,src="tradebook"}
P[17696]={items={{17693,1}},trade=true,src="att"}
P[18046]={copper=12000,n=1,src="tradebook"}
P[18241]={copper=1000000,n=1,side="A",src="tradebook+att"}
P[18242]={copper=1000000,n=1,side="A",src="tradebook+att"}
P[18243]={copper=1000000,n=1,side="A",src="tradebook+att"}
P[18244]={copper=1000000,n=1,side="A",src="tradebook+att"}
P[18256]={copper=30000,n=13,src="tradebook"}
P[18269]={copper=1500,src="atlasloot"}
P[18284]={copper=1500,src="atlasloot"}
P[18287]={copper=200,src="atlasloot"}
P[18288]={copper=1500,src="atlasloot"}
P[18487]={copper=40000,src="atlasloot"}
P[18567]={copper=150000,n=11,src="tradebook"}
P[18606]={copper=45000,side="A",rank=7,src="spyglass"}
P[18607]={copper=50000,side="H",rank=7,src="spyglass"}
P[18629]={copper=500000,src="att"}
P[18647]={copper=1800,n=1,src="tradebook"}
P[18648]={copper=1800,n=1,src="tradebook"}
P[18649]={copper=1800,n=2,src="tradebook"}
P[18650]={copper=5000,n=1,src="tradebook"}
P[18651]={copper=12000,n=1,src="tradebook"}
P[18663]={copper=1500000,src="att"}
P[18670]={copper=500000,src="att"}
P[18687]={copper=1500000,src="att"}
P[18731]={copper=2000,n=2,src="tradebook"}
P[18802]={copper=60000,src="att"}
P[18839]={copper=900,rank=5,src="spyglass"}
P[18841]={copper=990,rank=5,src="spyglass"}
P[19228]={items={{19227,1},{19230,1},{19231,1},{19232,1},{19233,1},{19234,1},{19235,1},{19236,1}},trade=true,src="att"}
P[19257]={items={{19258,1},{19259,1},{19260,1},{19261,1},{19262,1},{19263,1},{19264,1},{19265,1}},trade=true,src="att"}
P[19267]={items={{19268,1},{19269,1},{19270,1},{19271,1},{19272,1},{19273,1},{19274,1},{19275,1}},trade=true,src="att"}
P[19277]={items={{19276,1},{19278,1},{19279,1},{19280,1},{19281,1},{19282,1},{19283,1},{19284,1}},trade=true,src="att"}
P[19291]={cur={{515,50}},src="att"}
P[19292]={cur={{515,10}},src="att"}
P[19293]={cur={{515,50}},src="att"}
P[19295]={cur={{515,5}},src="att"}
P[19296]={cur={{515,40}},src="att"}
P[19297]={cur={{515,12}},src="att"}
P[19298]={cur={{515,5}},src="att"}
P[19426]={cur={{515,1200}},src="att"}
P[19491]={cur={{515,1200}},src="att"}
P[19979]={items={{274026,1}},src="att"}
P[20068]={copper=131769,n=1,src="tradebook"}
P[20072]={copper=41230,n=1,src="tradebook"}
P[20075]={copper=2000,n=1,src="tradebook"}
P[20150]={copper=83877,n=1,src="tradebook"}
P[20151]={copper=49292,n=1,src="tradebook"}
P[20152]={copper=8774,n=1,src="tradebook"}
P[20153]={copper=24557,n=1,src="tradebook"}
P[20154]={copper=128288,n=1,src="tradebook"}
P[20155]={copper=75386,n=1,src="tradebook"}
P[20156]={copper=38412,n=1,src="tradebook"}
P[20157]={copper=13766,n=1,src="tradebook"}
P[20158]={copper=196466,n=1,src="tradebook"}
P[20159]={copper=89016,n=1,src="tradebook"}
P[20160]={copper=52306,n=1,src="tradebook"}
P[20161]={copper=25955,n=1,src="tradebook"}
P[20162]={copper=11211,n=1,src="tradebook"}
P[20163]={copper=60191,n=1,src="tradebook"}
P[20164]={copper=7526,n=1,src="tradebook"}
P[20165]={copper=32116,n=1,src="tradebook"}
P[20166]={copper=15939,n=1,src="tradebook"}
P[20167]={copper=103637,n=1,src="tradebook"}
P[20168]={copper=30118,n=1,src="tradebook"}
P[20169]={copper=13013,n=1,src="tradebook"}
P[20170]={copper=61374,n=1,src="tradebook"}
P[20171]={copper=70149,n=1,src="tradebook"}
P[20172]={copper=9011,n=1,src="tradebook"}
P[20173]={copper=21014,n=1,src="tradebook"}
P[20174]={copper=42652,n=1,src="tradebook"}
P[20175]={copper=161219,n=1,src="tradebook"}
P[20176]={copper=129445,n=1,src="tradebook"}
P[20186]={copper=103227,n=1,src="tradebook"}
P[20187]={copper=29999,n=1,src="tradebook"}
P[20188]={copper=13318,n=1,src="tradebook"}
P[20189]={copper=62809,n=1,src="tradebook"}
P[20190]={copper=71783,n=1,src="tradebook"}
P[20191]={copper=8977,n=1,src="tradebook"}
P[20192]={copper=20935,n=1,src="tradebook"}
P[20193]={copper=42492,n=1,src="tradebook"}
P[20194]={copper=160616,n=1,src="tradebook"}
P[20195]={copper=87729,n=1,src="tradebook"}
P[20196]={copper=51547,n=1,src="tradebook"}
P[20197]={copper=9174,n=1,src="tradebook"}
P[20198]={copper=25672,n=1,src="tradebook"}
P[20199]={copper=134092,n=1,src="tradebook"}
P[20200]={copper=38954,n=1,src="tradebook"}
P[20201]={copper=13960,n=1,src="tradebook"}
P[20202]={copper=79348,n=1,src="tradebook"}
P[20203]={copper=199928,n=1,src="tradebook"}
P[20204]={copper=56148,n=1,src="tradebook"}
P[20205]={copper=32999,n=1,src="tradebook"}
P[20206]={copper=16378,n=1,src="tradebook"}
P[20207]={copper=10613,n=1,src="tradebook"}
P[20208]={copper=85492,n=1,src="tradebook"}
P[20209]={copper=24842,n=1,src="tradebook"}
P[20210]={copper=16170,n=1,src="tradebook"}
P[20211]={copper=50612,n=1,src="tradebook"}
P[20212]={copper=127540,n=1,src="tradebook"}
P[20214]={copper=428268,n=1,src="tradebook"}
P[20220]={copper=504598,n=1,src="tradebook"}
P[20222]={copper=2000,n=1,src="tradebook"}
P[20223]={copper=1000,n=1,src="tradebook"}
P[20224]={copper=1500,n=1,src="tradebook"}
P[20232]={copper=1500,n=1,src="tradebook"}
P[20234]={copper=2000,n=1,src="tradebook"}
P[20235]={copper=1000,n=1,src="tradebook"}
P[20416]={items={{4625,1},{8170,1},{20518,1}},trade=true,src="att"}
P[20418]={items={{7069,1},{8170,1},{20526,1}},trade=true,src="att"}
P[20419]={items={{8170,1},{12365,1},{20527,1}},trade=true,src="att"}
P[20420]={items={{4791,1},{8170,1},{20528,1}},trade=true,src="att"}
P[20432]={items={{4625,5},{20520,1},{20531,1}},trade=true,src="att"}
P[20433]={items={{7069,5},{20520,1},{20532,1}},trade=true,src="att"}
P[20435]={items={{12365,5},{20520,1},{20533,1}},trade=true,src="att"}
P[20436]={items={{4791,5},{20520,1},{20535,1}},trade=true,src="att"}
P[20447]={items={{4625,20},{11144,1},{20540,1}},trade=true,src="att"}
P[20448]={items={{7069,20},{11144,1},{20542,1}},trade=true,src="att"}
P[20449]={items={{11144,1},{12365,20},{20543,1}},trade=true,src="att"}
P[20450]={items={{4791,20},{11144,1},{20544,1}},trade=true,src="att"}
P[20469]={items={{20404,10}},trade=true,src="att"}
P[20751]={copper=500,n=7,src="tradebook"}
P[20752]={copper=3000,n=7,src="tradebook"}
P[20753]={copper=4000,n=7,src="tradebook"}
P[20758]={copper=500,n=7,src="tradebook"}
P[21099]={copperMin=450,copperMax=500,n=12,src="tradebook"}
P[21115]={copper=28230,n=1,src="tradebook"}
P[21116]={copper=15230,n=1,src="tradebook"}
P[21120]={copper=7230,n=1,src="tradebook"}
P[21219]={copperMin=4500,copperMax=5000,n=12,src="tradebook"}
P[21939]={copper=400000,src="att"}
P[22014]={copper=1500000,src="att"}
P[22131]={items={{22283,1},{22284,1},{22285,1}},trade=true,side="A",src="att"}
P[22132]={items={{22286,1},{22287,1},{22288,1}},trade=true,side="A",src="att"}
P[22133]={items={{22289,1},{22290,1},{22291,1}},trade=true,side="A",src="att"}
P[22134]={items={{22298,1},{22299,1},{22300,1}},trade=true,side="H",src="att"}
P[22135]={items={{22295,1},{22296,1},{22297,1}},trade=true,side="H",src="att"}
P[22136]={items={{22292,1},{22293,1},{22294,1}},trade=true,side="H",src="att"}
P[22262]={items={{22131,1},{22132,1},{22133,1}},trade=true,side="A",src="att"}
P[22263]={items={{22134,1},{22135,1},{22136,1}},trade=true,side="H",src="att"}
P[22283]={items={{22176,5}},trade=true,side="A",src="att"}
P[22284]={items={{22143,5}},trade=true,side="A",src="att"}
P[22285]={items={{22117,5}},trade=true,side="A",src="att"}
P[22286]={items={{22119,5}},trade=true,side="A",src="att"}
P[22287]={items={{22141,5}},trade=true,side="A",src="att"}
P[22288]={items={{22173,5}},trade=true,side="A",src="att"}
P[22289]={items={{22140,5}},trade=true,side="A",src="att"}
P[22290]={items={{22120,5}},trade=true,side="A",src="att"}
P[22291]={items={{21960,5}},trade=true,side="A",src="att"}
P[22292]={items={{22175,5}},trade=true,side="H",src="att"}
P[22293]={items={{22142,5}},trade=true,side="H",src="att"}
P[22294]={items={{22123,5}},trade=true,side="H",src="att"}
P[22295]={items={{22144,5}},trade=true,side="H",src="att"}
P[22296]={items={{22177,5}},trade=true,side="H",src="att"}
P[22297]={items={{22122,5}},trade=true,side="H",src="att"}
P[22298]={items={{22174,5}},trade=true,side="H",src="att"}
P[22299]={items={{22145,5}},trade=true,side="H",src="att"}
P[22300]={items={{22121,5}},trade=true,side="H",src="att"}
P[22307]={copper=6000,n=7,src="tradebook"}
P[22729]={cur={{515,40}},src="att"}
P[217496]={items={{7714,1}},trade=true,src="att"}
P[228175]={items={{226404,15}},src="spyglass"}
P[228176]={items={{226404,15}},src="spyglass"}
P[233998]={favor=240,n=1,src="tradebook"}
P[233999]={favor=240,n=1,src="tradebook"}
P[247786]={copper=10,n=9,src="tradebook"}
P[248819]={copper=500000,n=1,src="tradebook"}
P[248820]={copper=500000,n=1,src="tradebook"}
P[248822]={copper=500000,n=1,src="tradebook"}
P[249274]={copper=500000,n=1,src="tradebook"}
P[249391]={copper=50000,n=1,src="tradebook"}
P[249399]={copper=50000,n=1,src="tradebook"}
P[249424]={copper=200000,n=1,src="tradebook"}
P[249425]={copper=200000,n=1,src="tradebook"}
P[249426]={copper=500000,n=1,src="tradebook"}
P[249427]={copper=50000,n=1,src="tradebook"}
P[249428]={copper=200000,n=1,src="tradebook"}
P[249429]={copper=500000,n=1,src="tradebook"}
P[249476]={favor=45,n=1,src="tradebook"}
P[249477]={favor=45,n=1,src="tradebook"}
P[249478]={favor=45,n=1,src="tradebook"}
P[249479]={favor=45,n=1,src="tradebook"}
P[249480]={favor=45,n=1,src="tradebook"}
P[249481]={favor=45,n=1,src="tradebook"}
P[249482]={favor=45,n=1,src="tradebook"}
P[249483]={favor=45,n=1,src="tradebook"}
P[249484]={favor=45,n=1,src="tradebook"}
P[249485]={favor=45,n=1,src="tradebook"}
P[249486]={X={{items={{254432,15}}},{items={{254432,60}}}},Xmulti=true,src="att"}
P[249489]={X={{items={{254432,15}}},{items={{254432,60}}}},Xmulti=true,src="att"}
P[249493]={favor=120,n=1,src="tradebook"}
P[249494]={favor=120,n=1,src="tradebook"}
P[249495]={favor=120,n=1,src="tradebook"}
P[249496]={favor=120,n=1,src="tradebook"}
P[249502]={favor=120,n=1,src="tradebook"}
P[249503]={favor=120,n=1,src="tradebook"}
P[249504]={favor=120,n=1,src="tradebook"}
P[249505]={favor=120,n=1,src="tradebook"}
P[249506]={favor=120,n=1,src="tradebook"}
P[249507]={favor=120,n=1,src="tradebook"}
P[249508]={favor=120,n=1,src="tradebook"}
P[249509]={favor=120,n=1,src="tradebook"}
P[249510]={favor=120,n=1,src="tradebook"}
P[249525]={favor=240,n=1,src="tradebook"}
P[249526]={favor=240,n=1,src="tradebook"}
P[249529]={favor=240,n=1,src="tradebook"}
P[249530]={favor=240,n=1,src="tradebook"}
P[249532]={favor=240,n=1,src="tradebook"}
P[249533]={favor=240,n=1,src="tradebook"}
P[249535]={favor=240,n=1,src="tradebook"}
P[249537]={favor=180,n=1,src="tradebook"}
P[249538]={favor=240,n=1,src="tradebook"}
P[249539]={favor=240,n=1,src="tradebook"}
P[249885]={favor=30,n=1,side="A",src="tradebook+att"}
P[249886]={favor=30,n=1,side="A",src="tradebook+att"}
P[249887]={favor=30,n=1,side="A",src="tradebook+att"}
P[249888]={favor=60,n=1,side="A",src="tradebook+att"}
P[249889]={favor=60,n=1,side="A",src="tradebook+att"}
P[249890]={favor=90,n=1,side="A",src="tradebook+att"}
P[250364]={favor=180,n=1,src="tradebook"}
P[250365]={favor=180,n=1,src="tradebook"}
P[250367]={favor=45,n=1,src="tradebook"}
P[250369]={favor=120,n=1,src="tradebook"}
P[250371]={favor=120,n=1,src="tradebook"}
P[250372]={favor=180,n=1,src="tradebook"}
P[250373]={favor=180,n=1,src="tradebook"}
P[250374]={favor=180,n=1,src="tradebook"}
P[250376]={favor=45,n=1,src="tradebook"}
P[250377]={favor=120,n=1,src="tradebook"}
P[250378]={favor=45,n=1,src="tradebook"}
P[250379]={favor=180,n=1,src="tradebook"}
P[250381]={favor=45,n=1,src="tradebook"}
P[250383]={favor=120,n=1,src="tradebook"}
P[250384]={favor=180,n=1,src="tradebook"}
P[250386]={favor=180,n=1,src="tradebook"}
P[250387]={favor=240,n=1,src="tradebook"}
P[250388]={favor=45,n=1,src="tradebook"}
P[250978]={favor=45,n=1,src="tradebook"}
P[250979]={X={{items={{254432,15}}},{items={{254432,60}}}},Xmulti=true,src="att"}
P[250981]={favor=180,n=1,src="tradebook"}
P[250984]={favor=45,n=1,src="tradebook"}
P[250985]={X={{items={{254432,15}}},{items={{254432,60}}}},Xmulti=true,src="att"}
P[250987]={favor=240,n=1,src="tradebook"}
P[250990]={favor=45,n=1,src="tradebook"}
P[250993]={favor=180,n=1,src="tradebook"}
P[250994]={favor=180,n=1,src="tradebook"}
P[250995]={favor=180,n=1,src="tradebook"}
P[250997]={favor=120,n=1,src="tradebook"}
P[250998]={favor=180,n=1,src="tradebook"}
P[251355]={favor=30,n=1,src="tradebook"}
P[251356]={favor=30,n=1,src="tradebook"}
P[251357]={favor=30,n=1,src="tradebook"}
P[251358]={favor=30,n=1,src="tradebook"}
P[251359]={favor=30,n=1,src="tradebook"}
P[251360]={favor=30,n=1,src="tradebook"}
P[251361]={favor=30,n=1,src="tradebook"}
P[251362]={favor=30,n=1,src="tradebook"}
P[251363]={favor=30,n=1,src="tradebook"}
P[251364]={favor=30,n=1,src="tradebook"}
P[251365]={favor=30,n=1,src="tradebook"}
P[251366]={favor=30,n=1,src="tradebook"}
P[251367]={favor=30,n=1,src="tradebook"}
P[251368]={favor=30,n=1,src="tradebook"}
P[251369]={favor=30,n=1,src="tradebook"}
P[251370]={favor=30,n=1,src="tradebook"}
P[251371]={favor=30,n=1,src="tradebook"}
P[251372]={favor=30,n=1,src="tradebook"}
P[251373]={favor=30,n=1,src="tradebook"}
P[251374]={favor=30,n=1,src="tradebook"}
P[251375]={favor=30,n=1,src="tradebook"}
P[251376]={favor=30,n=1,src="tradebook"}
P[251377]={favor=30,n=1,src="tradebook"}
P[251378]={favor=30,n=1,src="tradebook"}
P[251379]={favor=30,n=1,src="tradebook"}
P[251380]={favor=30,n=1,src="tradebook"}
P[251381]={favor=30,n=1,src="tradebook"}
P[251382]={favor=30,n=1,src="tradebook"}
P[251383]={favor=30,n=1,src="tradebook"}
P[251384]={favor=30,n=1,src="tradebook"}
P[251390]={X={{items={{254432,15}}},{items={{254432,60}}}},Xmulti=true,src="att"}
P[251413]={favor=90,n=1,src="tradebook"}
P[251414]={favor=90,n=1,src="tradebook"}
P[251415]={favor=90,n=1,src="tradebook"}
P[251416]={favor=90,n=1,src="tradebook"}
P[251417]={favor=90,n=1,src="tradebook"}
P[251418]={favor=60,n=1,src="tradebook"}
P[251419]={favor=60,n=1,src="tradebook"}
P[251420]={favor=60,n=1,src="tradebook"}
P[251421]={favor=60,n=1,src="tradebook"}
P[251422]={favor=60,n=1,src="tradebook"}
P[251423]={favor=90,n=1,src="tradebook"}
P[251424]={favor=90,n=1,src="tradebook"}
P[251425]={favor=90,n=1,src="tradebook"}
P[251426]={favor=90,n=1,src="tradebook"}
P[251427]={favor=90,n=1,src="tradebook"}
P[251428]={favor=60,n=1,src="tradebook"}
P[251429]={favor=60,n=1,src="tradebook"}
P[251430]={favor=60,n=1,src="tradebook"}
P[251431]={favor=60,n=1,src="tradebook"}
P[251432]={favor=60,n=1,src="tradebook"}
P[251433]={favor=90,n=1,src="tradebook"}
P[251434]={favor=90,n=1,src="tradebook"}
P[251435]={favor=90,n=1,src="tradebook"}
P[251436]={favor=90,n=1,src="tradebook"}
P[251437]={favor=90,n=1,src="tradebook"}
P[251447]={favor=120,n=1,src="tradebook"}
P[251448]={favor=120,n=1,src="tradebook"}
P[251449]={favor=120,n=1,src="tradebook"}
P[251458]={X={{items={{254432,15}}},{items={{254432,60}}}},Xmulti=true,src="att"}
P[251460]={copper=7500,n=1,src="tradebook"}
P[251465]={favor=90,n=1,src="tradebook"}
P[251466]={favor=90,n=1,src="tradebook"}
P[251471]={favor=120,n=1,src="tradebook"}
P[252030]={copper=125,n=2,src="tradebook"}
P[252032]={copper=125,n=2,src="tradebook"}
P[252761]={copper=500,n=1,src="tradebook"}
P[252762]={copper=500,n=1,src="tradebook"}
P[252763]={copper=500,n=1,src="tradebook"}
P[252764]={copper=500,n=1,src="tradebook"}
P[252765]={favor=30,n=1,src="tradebook"}
P[252766]={favor=30,n=1,src="tradebook"}
P[252767]={favor=30,n=1,src="tradebook"}
P[252768]={favor=30,n=1,src="tradebook"}
P[252769]={favor=30,n=1,src="tradebook"}
P[252770]={favor=30,n=1,src="tradebook"}
P[252777]={favor=30,n=1,src="tradebook"}
P[252778]={favor=30,n=1,src="tradebook"}
P[252779]={favor=30,n=1,src="tradebook"}
P[252780]={favor=30,n=1,src="tradebook"}
P[252781]={favor=30,n=1,src="tradebook"}
P[252782]={favor=30,n=1,src="tradebook"}
P[252783]={copper=500,n=6,src="tradebook"}
P[252784]={copper=500,n=6,src="tradebook"}
P[252786]={favor=30,n=1,src="tradebook"}
P[252787]={favor=30,n=1,src="tradebook"}
P[252788]={favor=30,n=1,src="tradebook"}
P[252789]={favor=30,n=1,src="tradebook"}
P[252790]={favor=30,n=1,src="tradebook"}
P[252791]={favor=30,n=1,src="tradebook"}
P[252798]={favor=30,n=1,src="tradebook"}
P[252799]={favor=30,n=1,src="tradebook"}
P[252800]={favor=30,n=1,src="tradebook"}
P[252801]={favor=30,n=1,src="tradebook"}
P[252802]={favor=30,n=1,src="tradebook"}
P[252803]={favor=30,n=1,src="tradebook"}
P[252805]={favor=30,n=1,src="tradebook"}
P[252806]={favor=30,n=1,src="tradebook"}
P[252807]={favor=30,n=1,src="tradebook"}
P[252808]={favor=30,n=1,src="tradebook"}
P[252809]={favor=30,n=1,src="tradebook"}
P[252810]={favor=30,n=1,src="tradebook"}
P[252811]={copper=2000,n=2,src="tradebook"}
P[252812]={copper=2000,n=2,src="tradebook"}
P[252820]={favor=30,n=1,src="tradebook"}
P[252821]={favor=30,n=1,src="tradebook"}
P[252822]={favor=30,n=1,src="tradebook"}
P[252823]={favor=30,n=1,src="tradebook"}
P[252824]={favor=30,n=1,src="tradebook"}
P[252825]={favor=30,n=1,src="tradebook"}
P[252826]={copper=2000,n=1,src="tradebook"}
P[252827]={copper=2000,n=1,src="tradebook"}
P[252828]={copper=2000,n=1,src="tradebook"}
P[252829]={copper=2000,n=1,src="tradebook"}
P[252830]={copper=2000,n=1,src="tradebook"}
P[252831]={copper=2000,n=1,src="tradebook"}
P[252832]={copper=2000,n=1,src="tradebook"}
P[252833]={X={{items={{254432,15}}},{items={{254432,60}}}},Xmulti=true,src="att"}
P[252834]={favor=60,n=1,src="tradebook"}
P[252836]={favor=60,n=1,src="tradebook"}
P[252837]={favor=60,n=1,src="tradebook"}
P[252838]={favor=60,n=1,src="tradebook"}
P[252839]={favor=60,n=1,src="tradebook"}
P[252840]={favor=60,n=1,src="tradebook"}
P[252841]={favor=60,n=1,src="tradebook"}
P[252842]={favor=60,n=1,src="tradebook"}
P[252848]={favor=60,n=1,src="tradebook"}
P[252849]={favor=60,n=1,src="tradebook"}
P[252850]={favor=60,n=1,src="tradebook"}
P[252851]={favor=60,n=1,src="tradebook"}
P[252852]={favor=60,n=1,src="tradebook"}
P[252853]={favor=90,n=1,src="tradebook"}
P[252854]={favor=90,n=1,src="tradebook"}
P[252855]={favor=90,n=1,src="tradebook"}
P[252856]={favor=90,n=1,src="tradebook"}
P[252857]={favor=90,n=1,src="tradebook"}
P[252860]={favor=90,n=1,src="tradebook"}
P[252861]={favor=90,n=1,src="tradebook"}
P[252862]={favor=90,n=1,src="tradebook"}
P[252863]={favor=90,n=1,src="tradebook"}
P[252864]={favor=90,n=1,src="tradebook"}
P[252872]={favor=90,n=1,src="tradebook"}
P[252873]={favor=90,n=1,src="tradebook"}
P[252874]={favor=90,n=1,src="tradebook"}
P[252875]={favor=90,n=1,src="tradebook"}
P[252876]={favor=90,n=1,src="tradebook"}
P[252900]={favor=60,n=1,src="tradebook"}
P[252901]={favor=60,n=1,src="tradebook"}
P[252902]={favor=60,n=1,src="tradebook"}
P[252903]={favor=60,n=1,src="tradebook"}
P[252904]={favor=90,n=1,src="tradebook"}
P[252905]={favor=90,n=1,src="tradebook"}
P[252906]={favor=90,n=1,src="tradebook"}
P[252907]={favor=90,n=1,src="tradebook"}
P[252910]={favor=90,n=1,src="tradebook"}
P[252911]={favor=90,n=1,src="tradebook"}
P[252912]={favor=90,n=1,src="tradebook"}
P[252913]={favor=90,n=1,src="tradebook"}
P[252922]={favor=90,n=1,src="tradebook"}
P[252923]={favor=90,n=1,src="tradebook"}
P[252924]={favor=90,n=1,src="tradebook"}
P[252925]={favor=90,n=1,src="tradebook"}
P[252941]={favor=90,n=1,src="tradebook"}
P[253665]={copperMin=135,copperMax=150,n=24,src="tradebook"}
P[253668]={copperMin=225,copperMax=250,n=24,src="tradebook"}
P[253711]={items={{216483,1}},trade=true,src="att"}
P[253890]={favor=30,n=1,src="tradebook"}
P[253892]={favor=30,n=1,src="tradebook"}
P[253894]={favor=30,n=1,src="tradebook"}
P[253896]={favor=30,n=1,src="tradebook"}
P[253898]={favor=30,n=1,src="tradebook"}
P[253900]={favor=30,n=1,src="tradebook"}
P[253914]={favor=30,n=1,src="tradebook"}
P[253916]={favor=30,n=1,src="tradebook"}
P[253918]={favor=30,n=1,src="tradebook"}
P[253920]={favor=30,n=1,src="tradebook"}
P[253922]={favor=30,n=1,src="tradebook"}
P[253924]={favor=30,n=1,src="tradebook"}
P[253926]={favor=30,n=1,src="tradebook"}
P[253928]={favor=30,n=1,src="tradebook"}
P[253930]={favor=30,n=1,src="tradebook"}
P[253932]={favor=30,n=1,src="tradebook"}
P[253934]={favor=30,n=1,src="tradebook"}
P[253936]={favor=30,n=1,src="tradebook"}
P[253950]={favor=30,n=1,src="tradebook"}
P[253952]={favor=30,n=1,src="tradebook"}
P[253954]={favor=30,n=1,src="tradebook"}
P[253956]={favor=30,n=1,src="tradebook"}
P[253958]={favor=30,n=1,src="tradebook"}
P[253960]={favor=30,n=1,src="tradebook"}
P[253962]={favor=30,n=1,src="tradebook"}
P[253964]={favor=30,n=1,src="tradebook"}
P[253966]={favor=30,n=1,src="tradebook"}
P[253968]={favor=30,n=1,src="tradebook"}
P[253970]={favor=30,n=1,src="tradebook"}
P[253972]={favor=30,n=1,src="tradebook"}
P[253974]={X={{items={{254432,15}}},{items={{254432,60}}}},Xmulti=true,src="att"}
P[253988]={favor=30,n=1,src="tradebook"}
P[253990]={favor=30,n=1,src="tradebook"}
P[253992]={favor=30,n=1,src="tradebook"}
P[253994]={favor=30,n=1,src="tradebook"}
P[253996]={favor=30,n=1,src="tradebook"}
P[253998]={favor=30,n=1,src="tradebook"}
P[254024]={favor=60,n=1,src="tradebook"}
P[254026]={favor=60,n=1,src="tradebook"}
P[254028]={favor=60,n=1,src="tradebook"}
P[254030]={favor=60,n=1,src="tradebook"}
P[254032]={favor=60,n=1,src="tradebook"}
P[254036]={favor=60,n=1,src="tradebook"}
P[254050]={favor=60,n=1,src="tradebook"}
P[254052]={favor=60,n=1,src="tradebook"}
P[254054]={favor=60,n=1,src="tradebook"}
P[254056]={favor=60,n=1,src="tradebook"}
P[254058]={favor=60,n=1,src="tradebook"}
P[254060]={favor=60,n=1,src="tradebook"}
P[254062]={favor=60,n=1,src="tradebook"}
P[254064]={favor=60,n=1,src="tradebook"}
P[254066]={favor=60,n=1,src="tradebook"}
P[254068]={favor=60,n=1,src="tradebook"}
P[254070]={favor=60,n=1,src="tradebook"}
P[254072]={favor=60,n=1,src="tradebook"}
P[254080]={favor=60,n=1,src="tradebook"}
P[254082]={favor=60,n=1,src="tradebook"}
P[254084]={favor=60,n=1,src="tradebook"}
P[254086]={favor=60,n=1,src="tradebook"}
P[254088]={favor=60,n=1,src="tradebook"}
P[254090]={favor=60,n=1,src="tradebook"}
P[254092]={favor=60,n=1,src="tradebook"}
P[254108]={favor=90,n=1,src="tradebook"}
P[254110]={favor=90,n=1,src="tradebook"}
P[254112]={favor=90,n=1,src="tradebook"}
P[254114]={favor=90,n=1,src="tradebook"}
P[254116]={favor=90,n=1,src="tradebook"}
P[254118]={favor=90,n=1,src="tradebook"}
P[254134]={items={{263439,10}},src="spyglass+att"}
P[254682]={X={{items={{254432,15}}},{items={{254432,60}}}},Xmulti=true,src="att"}
P[262764]={favor=200,side="H",src="att"}
P[262765]={favor=200,side="A",src="att"}
P[262766]={favor=6000,src="att"}
P[262801]={items={{263439,15}},src="spyglass+att"}
P[262896]={favor=15,src="att"}
P[262902]={favor=15,src="att"}
P[264201]={favor=45,n=1,src="tradebook"}
P[264202]={favor=45,n=1,src="tradebook"}
P[264203]={favor=45,n=1,src="tradebook"}
P[264204]={favor=45,n=1,src="tradebook"}
P[264205]={favor=45,n=1,src="tradebook"}
P[264206]={favor=45,n=1,src="tradebook"}
P[264209]={favor=180,n=1,src="tradebook"}
P[264211]={favor=180,n=1,src="tradebook"}
P[264216]={favor=270,n=1,src="tradebook"}
P[264217]={favor=270,n=1,src="tradebook"}
P[264220]={favor=270,n=1,src="tradebook"}
P[264232]={favor=360,n=1,src="tradebook"}
P[264234]={favor=360,n=1,src="tradebook"}
P[264235]={favor=360,n=1,src="tradebook"}
P[264237]={favor=360,n=1,src="tradebook"}
P[268873]={items={{263439,25}},src="spyglass+att"}
P[269901]={X={{items={{254432,15}}},{items={{254432,60}}}},Xmulti=true,src="att"}
P[269903]={X={{items={{254432,15}}},{items={{254432,60}}}},Xmulti=true,src="att"}
P[270887]={favor=1200,side="H",src="att"}
P[270888]={favor=1200,side="A",src="att"}
P[271871]={copper=1500000,src="att"}
P[272393]={items={{226404,100}},src="spyglass"}
P[272394]={items={{226404,100}},src="spyglass"}
P[272395]={items={{226404,100}},src="spyglass"}
P[272396]={items={{226404,100}},src="spyglass"}
P[272397]={items={{226404,100}},src="spyglass"}
P[272398]={items={{226404,100}},src="spyglass"}
P[272399]={items={{226404,100}},src="spyglass"}
P[272401]={items={{226404,100}},src="spyglass"}
P[272402]={items={{226404,100}},src="spyglass"}
P[272403]={items={{226404,100}},src="spyglass"}
P[272404]={items={{226404,100}},src="spyglass"}
P[272405]={items={{226404,100}},src="spyglass"}
P[272406]={items={{226404,75}},src="spyglass"}
P[272407]={items={{226404,75}},src="spyglass"}
P[272408]={items={{226404,75}},src="spyglass"}
P[272409]={items={{226404,75}},src="spyglass"}
P[272410]={items={{226404,100}},src="spyglass"}
P[272411]={items={{226404,75}},src="spyglass"}
P[272413]={items={{226404,75}},src="spyglass"}
P[272414]={items={{226404,75}},src="spyglass"}
P[272415]={items={{226404,75}},src="spyglass"}
P[272427]={items={{226404,50}},src="spyglass"}
P[272428]={items={{226404,50}},src="spyglass"}
P[272429]={items={{226404,50}},src="spyglass"}
P[272430]={items={{226404,50}},src="spyglass"}
P[272431]={items={{226404,50}},src="spyglass"}
P[272432]={items={{226404,50}},src="spyglass"}
P[272433]={items={{226404,50}},src="spyglass"}
P[272434]={items={{226404,50}},src="spyglass"}
P[272435]={items={{226404,50}},src="spyglass"}
P[272436]={items={{226404,50}},src="spyglass"}
P[272437]={items={{226404,125}},src="spyglass"}
P[272438]={items={{226404,125}},src="spyglass"}
P[272439]={items={{226404,125}},src="spyglass"}
P[272440]={items={{226404,125}},src="spyglass"}
P[272449]={copper=10000,side="H",rank=1,src="spyglass"}
P[272450]={copper=40000,side="H",rank=6,src="spyglass"}
P[272452]={honor=12000,items={{274895,10}},side="H",rank=14,src="spyglass"}
P[272453]={honor=7500,items={{274895,10}},side="H",src="spyglass"}
P[272454]={honor=4500,items={{20558,10}},side="H",src="spyglass"}
P[272455]={honor=7500,items={{20558,10}},side="H",src="spyglass"}
P[272456]={honor=6000,items={{20559,10}},side="H",src="spyglass"}
P[272457]={honor=9000,items={{20560,15}},side="H",src="spyglass"}
P[272458]={honor=9000,items={{20558,15}},side="H",src="spyglass"}
P[272459]={honor=9350,items={{20559,15}},side="H",src="spyglass"}
P[272461]={honor=4500,items={{20558,10}},side="H",src="spyglass"}
P[272462]={honor=7500,items={{274895,10}},side="H",src="spyglass"}
P[272463]={honor=6000,items={{20559,10}},side="H",src="spyglass"}
P[272464]={honor=7500,items={{20558,10}},side="H",src="spyglass"}
P[272465]={honor=4500,items={{20558,10}},side="H",src="spyglass"}
P[272467]={honor=7500,items={{20558,10}},side="H",src="spyglass"}
P[272468]={honor=6000,items={{20559,10}},side="H",src="spyglass"}
P[272469]={honor=6350,items={{20559,10}},side="H",src="spyglass"}
P[272470]={honor=9000,items={{20558,15}},side="H",src="spyglass"}
P[272471]={honor=9000,items={{20560,15}},side="H",src="spyglass"}
P[272472]={honor=9350,items={{20559,15}},side="H",src="spyglass"}
P[272473]={honor=9350,items={{20559,15}},side="H",src="spyglass"}
P[272474]={honor=9000,items={{20560,15}},side="H",src="spyglass"}
P[272475]={honor=6350,items={{20559,10}},side="H",src="spyglass"}
P[272476]={honor=9000,items={{20558,15}},side="H",src="spyglass"}
P[272477]={honor=7500,items={{274895,10}},side="H",src="spyglass"}
P[272478]={honor=7500,items={{20558,10}},side="H",src="spyglass"}
P[272479]={honor=9350,items={{20559,15}},side="H",src="spyglass"}
P[272480]={honor=9000,items={{20560,15}},side="H",src="spyglass"}
P[272481]={honor=9000,items={{20558,15}},side="H",src="spyglass"}
P[272483]={honor=4500,items={{20558,10}},side="H",src="spyglass"}
P[272484]={honor=7500,items={{274895,10}},side="H",src="spyglass"}
P[272485]={honor=7500,items={{20558,10}},side="H",src="spyglass"}
P[272486]={honor=9000,items={{20560,15}},side="H",src="spyglass"}
P[272487]={honor=9350,items={{20559,15}},side="H",src="spyglass"}
P[272488]={honor=9000,items={{20558,15}},side="H",src="spyglass"}
P[272489]={honor=6350,items={{20559,10}},side="H",src="spyglass"}
P[272490]={honor=9350,items={{20559,15}},side="H",src="spyglass"}
P[272491]={honor=9000,items={{20560,15}},side="H",src="spyglass"}
P[272492]={honor=9000,items={{20558,15}},side="H",src="spyglass"}
P[272494]={honor=6000,items={{20559,10}},side="H",src="spyglass"}
P[272495]={honor=7500,items={{20558,10}},side="H",src="spyglass"}
P[272496]={honor=7500,items={{274895,10}},side="H",src="spyglass"}
P[272497]={honor=4500,items={{20558,10}},side="H",src="spyglass"}
P[272498]={items={{272457,1},{275241,1}},side="H",rank=13,src="spyglass"}
P[272499]={items={{272458,1},{275242,1}},side="H",rank=12,src="spyglass"}
P[272500]={items={{272459,1},{275238,1}},side="H",rank=13,src="spyglass"}
P[272501]={items={{272680,1},{275229,1}},side="H",rank=12,src="spyglass"}
P[272504]={items={{272453,1},{275243,1}},side="H",rank=9,src="spyglass"}
P[272505]={items={{272455,1},{275239,1}},side="H",rank=10,src="spyglass"}
P[272506]={items={{272479,1},{275238,1}},side="H",rank=13,src="spyglass"}
P[272507]={items={{272480,1},{275241,1}},side="H",rank=13,src="spyglass"}
P[272508]={items={{272481,1},{275242,1}},side="H",rank=12,src="spyglass"}
P[272509]={items={{272637,1},{275229,1}},side="H",rank=12,src="spyglass"}
P[272510]={items={{272477,1},{275243,1}},side="H",rank=9,src="spyglass"}
P[272513]={items={{272478,1},{275239,1}},side="H",rank=10,src="spyglass"}
P[272514]={items={{272472,1},{275238,1}},side="H",rank=13,src="spyglass"}
P[272515]={items={{272471,1},{275241,1}},side="H",rank=13,src="spyglass"}
P[272516]={items={{272469,1},{275229,1}},side="H",rank=12,src="spyglass"}
P[272517]={items={{272470,1},{275242,1}},side="H",rank=12,src="spyglass"}
P[272519]={items={{272462,1},{275243,1}},side="H",rank=9,src="spyglass"}
P[272520]={items={{272614,1},{275239,1}},side="H",rank=10,src="spyglass"}
P[272523]={items={{272608,1},{275243,1}},side="H",rank=9,src="spyglass"}
P[272525]={items={{272467,1},{275239,1}},side="H",rank=10,src="spyglass"}
P[272526]={items={{272474,1},{275241,1}},side="H",rank=13,src="spyglass"}
P[272527]={items={{272475,1},{275229,1}},side="H",rank=12,src="spyglass"}
P[272528]={items={{272473,1},{275238,1}},side="H",rank=13,src="spyglass"}
P[272529]={items={{272476,1},{275242,1}},side="H",rank=12,src="spyglass"}
P[272530]={items={{272490,1},{275238,1}},side="H",rank=13,src="spyglass"}
P[272531]={items={{272491,1},{275241,1}},side="H",rank=13,src="spyglass"}
P[272532]={items={{272492,1},{275242,1}},side="H",rank=12,src="spyglass"}
P[272533]={items={{272640,1},{275229,1}},side="H",rank=12,src="spyglass"}
P[272534]={items={{272496,1},{275243,1}},side="H",rank=9,src="spyglass"}
P[272536]={items={{272495,1},{275239,1}},side="H",rank=10,src="spyglass"}
P[272538]={items={{272609,1},{275243,1}},side="H",rank=9,src="spyglass"}
P[272539]={items={{272485,1},{275239,1}},side="H",rank=10,src="spyglass"}
P[272542]={items={{272625,1},{275238,1}},side="H",rank=13,src="spyglass"}
P[272543]={items={{272647,1},{275241,1}},side="H",rank=13,src="spyglass"}
P[272544]={items={{272488,1},{275242,1}},side="H",rank=12,src="spyglass"}
P[272545]={items={{272489,1},{275229,1}},side="H",rank=12,src="spyglass"}
P[272548]={honor=9350,items={{20559,15}},side="H",src="spyglass"}
P[272549]={honor=6350,items={{20559,10}},side="H",src="spyglass"}
P[272550]={honor=6000,items={{20559,10}},side="H",src="spyglass"}
P[272551]={honor=4500,items={{20558,10}},side="H",src="spyglass"}
P[272552]={honor=7500,items={{274895,10}},side="H",src="spyglass"}
P[272553]={honor=7500,items={{20558,10}},side="H",src="spyglass"}
P[272554]={items={{272552,1},{275243,1}},side="H",rank=9,src="spyglass"}
P[272556]={items={{272553,1},{275239,1}},side="H",rank=10,src="spyglass"}
P[272558]={items={{272549,1},{275229,1}},side="H",rank=12,src="spyglass"}
P[272559]={items={{272643,1},{275241,1}},side="H",rank=13,src="spyglass"}
P[272560]={items={{272548,1},{275238,1}},side="H",rank=13,src="spyglass"}
P[272561]={items={{272630,1},{275242,1}},side="H",rank=12,src="spyglass"}
P[272562]={honor=9000,items={{20560,15}},side="H",src="spyglass"}
P[272563]={honor=9000,items={{20558,15}},side="H",src="spyglass"}
P[272564]={honor=9350,items={{20559,15}},side="H",src="spyglass"}
P[272565]={honor=6350,items={{20559,10}},side="H",src="spyglass"}
P[272566]={honor=6000,items={{20559,10}},side="H",src="spyglass"}
P[272567]={honor=4500,items={{20558,10}},side="H",src="spyglass"}
P[272568]={honor=7500,items={{274895,10}},side="H",src="spyglass"}
P[272569]={honor=7500,items={{20558,10}},side="H",src="spyglass"}
P[272570]={items={{272568,1},{275243,1}},side="H",rank=9,src="spyglass"}
P[272572]={items={{272569,1},{275239,1}},side="H",rank=10,src="spyglass"}
P[272574]={items={{272565,1},{275229,1}},side="H",rank=12,src="spyglass"}
P[272575]={items={{272562,1},{275241,1}},side="H",rank=13,src="spyglass"}
P[272576]={items={{272564,1},{275238,1}},side="H",rank=13,src="spyglass"}
P[272577]={items={{272563,1},{275242,1}},side="H",rank=12,src="spyglass"}
P[272578]={honor=4500,items={{20559,10}},side="H",rank=3,src="spyglass"}
P[272579]={honor=4500,items={{20558,10}},side="H",src="spyglass"}
P[272582]={honor=4500,items={{20558,10}},side="H",src="spyglass"}
P[272589]={honor=4500,items={{20559,10}},side="H",rank=3,src="spyglass"}
P[272591]={honor=10500,items={{274895,10}},side="H",rank=14,src="spyglass"}
P[272592]={honor=12000,items={{274895,10}},side="H",rank=14,src="spyglass"}
P[272593]={honor=22500,items={{20560,20}},side="H",rank=14,src="spyglass"}
P[272594]={honor=12000,items={{274895,10}},side="H",rank=14,src="spyglass"}
P[272595]={honor=12000,items={{274895,10}},side="H",rank=14,src="spyglass"}
P[272596]={honor=12000,items={{274895,10}},side="H",rank=14,src="spyglass"}
P[272597]={honor=12000,items={{274895,10}},side="H",rank=14,src="spyglass"}
P[272598]={honor=12000,items={{274895,10}},side="H",rank=14,src="spyglass"}
P[272599]={honor=12000,items={{274895,10}},side="H",rank=14,src="spyglass"}
P[272600]={honor=12000,items={{274895,10}},side="H",rank=14,src="spyglass"}
P[272601]={honor=22500,items={{20560,20}},side="H",rank=14,src="spyglass"}
P[272602]={honor=22500,items={{20560,20}},side="H",rank=14,src="spyglass"}
P[272603]={honor=22500,items={{20560,20}},side="H",rank=14,src="spyglass"}
P[272604]={honor=22500,items={{20560,20}},side="H",rank=14,src="spyglass"}
P[272606]={honor=7500,items={{274895,10}},side="H",src="spyglass"}
P[272608]={honor=7500,items={{274895,10}},side="H",src="spyglass"}
P[272609]={honor=7500,items={{274895,10}},side="H",src="spyglass"}
P[272611]={honor=7500,items={{274895,10}},side="H",src="spyglass"}
P[272614]={honor=7500,items={{20558,10}},side="H",src="spyglass"}
P[272617]={honor=7500,items={{20558,10}},side="H",src="spyglass"}
P[272619]={honor=7500,items={{20558,10}},side="H",src="spyglass"}
P[272625]={honor=9350,items={{20559,15}},side="H",src="spyglass"}
P[272626]={honor=9350,items={{20559,15}},side="H",src="spyglass"}
P[272627]={honor=9000,items={{20558,15}},side="H",src="spyglass"}
P[272630]={honor=9000,items={{20558,15}},side="H",src="spyglass"}
P[272634]={honor=9350,items={{20559,15}},side="H",src="spyglass"}
P[272636]={honor=9000,items={{20558,15}},side="H",src="spyglass"}
P[272637]={honor=6350,items={{20559,10}},side="H",src="spyglass"}
P[272640]={honor=6350,items={{20559,10}},side="H",src="spyglass"}
P[272641]={honor=9000,items={{20560,15}},side="H",src="spyglass"}
P[272642]={honor=6350,items={{20559,10}},side="H",src="spyglass"}
P[272643]={honor=9000,items={{20560,15}},side="H",src="spyglass"}
P[272647]={honor=9000,items={{20560,15}},side="H",src="spyglass"}
P[272648]={honor=6350,items={{20559,10}},side="H",src="spyglass"}
P[272649]={honor=9000,items={{20560,15}},side="H",src="spyglass"}
P[272650]={honor=6350,items={{20559,10}},side="H",src="spyglass"}
P[272656]={honor=9000,items={{20558,15}},side="A",src="spyglass+att"}
P[272657]={honor=9000,items={{20558,15}},side="A",src="spyglass+att"}
P[272663]={honor=9000,items={{20558,15}},side="H",src="spyglass"}
P[272669]={honor=9000,items={{20560,15}},side="A",src="spyglass+att"}
P[272670]={honor=6350,items={{20559,10}},side="A",src="spyglass+att"}
P[272671]={honor=9000,items={{20560,15}},side="A",src="spyglass+att"}
P[272677]={honor=9000,items={{20560,15}},side="A",src="spyglass+att"}
P[272678]={honor=6350,items={{20559,10}},side="A",src="spyglass+att"}
P[272680]={honor=6350,items={{20559,10}},side="H",src="spyglass"}
P[272681]={honor=12000,items={{274895,10}},side="H",rank=14,src="spyglass"}
P[272682]={honor=22500,items={{20560,20}},side="H",rank=14,src="spyglass"}
P[272683]={honor=12000,items={{274895,10}},side="H",rank=14,src="spyglass"}
P[272684]={honor=12000,items={{274895,10}},side="H",rank=14,src="spyglass"}
P[272685]={honor=10500,items={{274895,10}},side="H",rank=14,src="spyglass"}
P[272686]={honor=10500,items={{274895,10}},side="H",rank=14,src="spyglass"}
P[272693]={honor=12000,items={{274895,10}},side="A",rank=14,src="spyglass+att"}
P[272694]={copper=9000,side="A",rank=1,src="spyglass"}
P[272695]={copper=36000,side="A",rank=6,src="spyglass"}
P[272698]={honor=4500,items={{20559,10}},side="A",rank=3,src="spyglass+att"}
P[272699]={honor=4500,items={{20559,10}},side="A",rank=3,src="spyglass+att"}
P[272700]={honor=6000,items={{20559,10}},side="A",src="spyglass+att"}
P[272701]={honor=7500,items={{274895,10}},side="A",src="spyglass+att"}
P[272702]={honor=4500,items={{20558,10}},side="A",src="spyglass+att"}
P[272703]={honor=7500,items={{20558,10}},side="A",src="spyglass+att"}
P[272704]={honor=7500,items={{274895,10}},side="A",src="spyglass+att"}
P[272705]={honor=7500,items={{274895,10}},side="A",src="spyglass+att"}
P[272706]={honor=4500,items={{20558,10}},side="A",src="spyglass+att"}
P[272707]={honor=4500,items={{20558,10}},side="A",src="spyglass+att"}
P[272708]={honor=7500,items={{20558,10}},side="A",src="spyglass+att"}
P[272709]={honor=7500,items={{20558,10}},side="A",src="spyglass+att"}
P[272710]={honor=6000,items={{20559,10}},side="A",src="spyglass+att"}
P[272711]={honor=6000,items={{20559,10}},side="A",src="spyglass+att"}
P[272712]={honor=6000,items={{20559,10}},side="A",src="spyglass+att"}
P[272713]={honor=7500,items={{274895,10}},side="A",src="spyglass+att"}
P[272715]={honor=7500,items={{20558,10}},side="A",src="spyglass+att"}
P[272716]={honor=7500,items={{274895,10}},side="A",src="spyglass+att"}
P[272717]={honor=7500,items={{20558,10}},side="A",src="spyglass+att"}
P[272718]={honor=7500,items={{274895,10}},side="A",src="spyglass+att"}
P[272719]={honor=7500,items={{20558,10}},side="A",src="spyglass+att"}
P[272720]={honor=6000,items={{20559,10}},side="A",src="spyglass+att"}
P[272721]={honor=4500,items={{20558,10}},side="A",src="spyglass+att"}
P[272722]={honor=9350,items={{20559,15}},side="A",src="spyglass+att"}
P[272723]={honor=9000,items={{20558,15}},side="A",src="spyglass+att"}
P[272724]={honor=6350,items={{20559,10}},side="A",src="spyglass+att"}
P[272725]={honor=9000,items={{20560,15}},side="A",src="spyglass+att"}
P[272726]={honor=9350,items={{20559,15}},side="A",src="spyglass+att"}
P[272727]={honor=9000,items={{20560,15}},side="A",src="spyglass+att"}
P[272728]={honor=9000,items={{20558,15}},side="A",src="spyglass+att"}
P[272729]={honor=6350,items={{20559,10}},side="A",src="spyglass+att"}
P[272730]={honor=9350,items={{20559,15}},side="A",src="spyglass+att"}
P[272731]={honor=9000,items={{20558,15}},side="A",src="spyglass+att"}
P[272732]={honor=6350,items={{20559,10}},side="A",src="spyglass+att"}
P[272733]={honor=9000,items={{20560,15}},side="A",src="spyglass+att"}
P[272734]={honor=9350,items={{20559,15}},side="A",src="spyglass+att"}
P[272735]={honor=9000,items={{20558,15}},side="A",src="spyglass+att"}
P[272736]={honor=6350,items={{20559,10}},side="A",src="spyglass+att"}
P[272737]={honor=9000,items={{20560,15}},side="A",src="spyglass+att"}
P[272738]={honor=9000,items={{20560,15}},side="A",src="spyglass+att"}
P[272739]={honor=9350,items={{20559,15}},side="A",src="spyglass+att"}
P[272740]={honor=9000,items={{20558,15}},side="A",src="spyglass+att"}
P[272741]={honor=6350,items={{20559,10}},side="A",src="spyglass+att"}
P[272742]={honor=9350,items={{20559,15}},side="A",src="spyglass+att"}
P[272743]={honor=9000,items={{20560,15}},side="A",src="spyglass+att"}
P[272744]={honor=9000,items={{20558,15}},side="A",src="spyglass+att"}
P[272745]={honor=6350,items={{20559,10}},side="A",src="spyglass+att"}
P[272746]={items={{272701,1},{275243,1}},side="A",rank=9,src="spyglass"}
P[272749]={items={{272703,1},{275239,1}},side="A",rank=10,src="spyglass"}
P[272750]={items={{272725,1},{275241,1}},side="A",rank=13,src="spyglass"}
P[272751]={items={{272723,1},{275242,1}},side="A",rank=12,src="spyglass"}
P[272752]={items={{272722,1},{275238,1}},side="A",rank=13,src="spyglass"}
P[272753]={items={{272724,1},{275229,1}},side="A",rank=12,src="spyglass"}
P[272755]={items={{272704,1},{275243,1}},side="A",rank=9,src="spyglass"}
P[272757]={items={{272709,1},{275239,1}},side="A",rank=10,src="spyglass"}
P[272758]={items={{272732,1},{275229,1}},side="A",rank=12,src="spyglass"}
P[272759]={items={{272731,1},{275242,1}},side="A",rank=12,src="spyglass"}
P[272760]={items={{272733,1},{275241,1}},side="A",rank=13,src="spyglass"}
P[272761]={items={{272730,1},{275238,1}},side="A",rank=13,src="spyglass"}
P[272762]={items={{272726,1},{275238,1}},side="A",rank=13,src="spyglass"}
P[272763]={items={{272708,1},{275239,1}},side="A",rank=10,src="spyglass"}
P[272764]={items={{272727,1},{275241,1}},side="A",rank=13,src="spyglass"}
P[272765]={items={{272728,1},{275242,1}},side="A",rank=12,src="spyglass"}
P[272766]={items={{272729,1},{275229,1}},side="A",rank=12,src="spyglass"}
P[272768]={items={{272705,1},{275243,1}},side="A",rank=9,src="spyglass"}
P[272771]={items={{272713,1},{275243,1}},side="A",rank=9,src="spyglass"}
P[272772]={items={{272715,1},{275239,1}},side="A",rank=10,src="spyglass"}
P[272774]={items={{272737,1},{275241,1}},side="A",rank=13,src="spyglass"}
P[272775]={items={{272734,1},{275238,1}},side="A",rank=13,src="spyglass"}
P[272776]={items={{272735,1},{275242,1}},side="A",rank=12,src="spyglass"}
P[272777]={items={{272736,1},{275229,1}},side="A",rank=12,src="spyglass"}
P[272780]={items={{272719,1},{275239,1}},side="A",rank=10,src="spyglass"}
P[272781]={items={{272718,1},{275243,1}},side="A",rank=9,src="spyglass"}
P[272782]={items={{272742,1},{275238,1}},side="A",rank=13,src="spyglass"}
P[272783]={items={{272743,1},{275241,1}},side="A",rank=13,src="spyglass"}
P[272784]={items={{272744,1},{275242,1}},side="A",rank=12,src="spyglass"}
P[272785]={items={{272745,1},{275229,1}},side="A",rank=12,src="spyglass"}
P[272786]={items={{272739,1},{275238,1}},side="A",rank=13,src="spyglass"}
P[272787]={items={{272738,1},{275241,1}},side="A",rank=13,src="spyglass"}
P[272788]={items={{272740,1},{275242,1}},side="A",rank=12,src="spyglass"}
P[272789]={items={{272741,1},{275229,1}},side="A",rank=12,src="spyglass"}
P[272792]={items={{272716,1},{275243,1}},side="A",rank=9,src="spyglass"}
P[272793]={items={{272717,1},{275239,1}},side="A",rank=10,src="spyglass"}
P[272794]={honor=7500,items={{274895,10}},side="A",src="spyglass+att"}
P[272795]={honor=4500,items={{20558,10}},side="A",src="spyglass+att"}
P[272796]={honor=7500,items={{20558,10}},side="A",src="spyglass+att"}
P[272797]={honor=6000,items={{20559,10}},side="A",src="spyglass+att"}
P[272800]={honor=9350,items={{20559,15}},side="A",src="spyglass+att"}
P[272801]={honor=6350,items={{20559,10}},side="A",src="spyglass+att"}
P[272802]={items={{272671,1},{275241,1}},side="A",rank=13,src="spyglass"}
P[272803]={items={{272657,1},{275242,1}},side="A",rank=12,src="spyglass"}
P[272804]={items={{272801,1},{275229,1}},side="A",rank=12,src="spyglass"}
P[272805]={items={{272800,1},{275238,1}},side="A",rank=13,src="spyglass"}
P[272807]={items={{272794,1},{275243,1}},side="A",rank=9,src="spyglass"}
P[272808]={items={{272796,1},{275239,1}},side="A",rank=10,src="spyglass"}
P[272810]={honor=7500,items={{274895,10}},side="A",src="spyglass+att"}
P[272811]={honor=4500,items={{20558,10}},side="A",src="spyglass+att"}
P[272812]={honor=7500,items={{20558,10}},side="A",src="spyglass+att"}
P[272813]={honor=6000,items={{20559,10}},side="A",src="spyglass+att"}
P[272814]={honor=9000,items={{20560,15}},side="A",src="spyglass+att"}
P[272815]={honor=9000,items={{20558,15}},side="A",src="spyglass+att"}
P[272816]={honor=9350,items={{20559,15}},side="A",src="spyglass+att"}
P[272817]={honor=6350,items={{20559,10}},side="A",src="spyglass+att"}
P[272818]={items={{272814,1},{275241,1}},side="A",rank=13,src="spyglass"}
P[272819]={items={{272815,1},{275242,1}},side="A",rank=12,src="spyglass"}
P[272820]={items={{272817,1},{275229,1}},side="A",rank=12,src="spyglass"}
P[272821]={items={{272816,1},{275238,1}},side="A",rank=13,src="spyglass"}
P[272823]={items={{272810,1},{275243,1}},side="A",rank=9,src="spyglass"}
P[272824]={items={{272812,1},{275239,1}},side="A",rank=10,src="spyglass"}
P[272828]={honor=4500,items={{20558,10}},side="A",src="spyglass+att"}
P[272830]={honor=4500,items={{20558,10}},side="A",src="spyglass+att"}
P[272834]={honor=4500,items={{20558,10}},side="A",src="spyglass+att"}
P[272835]={honor=4500,items={{20558,10}},side="A",src="spyglass+att"}
P[272838]={honor=10500,items={{274895,10}},side="A",rank=14,src="spyglass+att"}
P[272839]={honor=12000,items={{274895,10}},side="A",rank=14,src="spyglass+att"}
P[272840]={honor=22500,items={{20560,20}},side="A",rank=14,src="spyglass+att"}
P[272841]={honor=12000,items={{274895,10}},side="A",rank=14,src="spyglass+att"}
P[272842]={honor=12000,items={{274895,10}},side="A",rank=14,src="spyglass+att"}
P[272843]={honor=12000,items={{274895,10}},side="A",rank=14,src="spyglass+att"}
P[272844]={honor=12000,items={{274895,10}},side="A",rank=14,src="spyglass+att"}
P[272845]={honor=12000,items={{274895,10}},side="A",rank=14,src="spyglass+att"}
P[272846]={honor=12000,items={{274895,10}},side="A",rank=14,src="spyglass+att"}
P[272847]={honor=12000,items={{274895,10}},side="A",rank=14,src="spyglass+att"}
P[272848]={honor=22500,items={{20560,20}},side="A",rank=14,src="spyglass+att"}
P[272849]={honor=22500,items={{20560,20}},side="A",rank=14,src="spyglass+att"}
P[272850]={honor=22500,items={{20560,20}},side="A",rank=14,src="spyglass+att"}
P[272851]={honor=22500,items={{20560,20}},side="A",rank=14,src="spyglass+att"}
P[272852]={honor=9350,items={{20559,15}},side="A",src="spyglass+att"}
P[272853]={honor=9000,items={{20558,15}},side="A",src="spyglass+att"}
P[272854]={honor=9000,items={{20560,15}},side="A",src="spyglass+att"}
P[272855]={honor=6350,items={{20559,10}},side="A",src="spyglass+att"}
P[272856]={honor=12000,items={{274895,10}},side="A",rank=14,src="spyglass+att"}
P[272857]={honor=12000,items={{274895,10}},side="A",rank=14,src="spyglass+att"}
P[272858]={honor=22500,items={{20560,20}},side="A",rank=14,src="spyglass+att"}
P[272859]={honor=12000,items={{274895,10}},side="A",rank=14,src="spyglass+att"}
P[272941]={copperMin=180000,copperMax=200000,n=11,src="tradebook"}
P[273324]={honor=6000,items={{20559,10}},side="H",src="spyglass"}
P[273325]={honor=6000,items={{20559,10}},side="A",src="spyglass+att"}
P[273329]={items={{273363,1},{275239,1}},side="A",rank=10,src="spyglass"}
P[273330]={items={{273365,1},{275243,1}},side="A",rank=9,src="spyglass"}
P[273331]={items={{272852,1},{275238,1}},side="A",rank=13,src="spyglass"}
P[273332]={items={{272854,1},{275241,1}},side="A",rank=13,src="spyglass"}
P[273333]={items={{272853,1},{275242,1}},side="A",rank=12,src="spyglass"}
P[273334]={items={{272855,1},{275229,1}},side="A",rank=12,src="spyglass"}
P[273336]={items={{272484,1},{275243,1}},side="H",rank=9,src="spyglass"}
P[273337]={items={{272617,1},{275239,1}},side="H",rank=10,src="spyglass"}
P[273340]={items={{272487,1},{275238,1}},side="H",rank=13,src="spyglass"}
P[273341]={items={{272486,1},{275241,1}},side="H",rank=13,src="spyglass"}
P[273342]={items={{272636,1},{275242,1}},side="H",rank=12,src="spyglass"}
P[273343]={items={{272648,1},{275229,1}},side="H",rank=12,src="spyglass"}
P[273344]={items={{273355,1},{275243,1}},side="H",rank=9,src="spyglass"}
P[273345]={items={{273358,1},{275239,1}},side="H",rank=10,src="spyglass"}
P[273348]={items={{273357,1},{275238,1}},side="H",rank=13,src="spyglass"}
P[273349]={items={{273356,1},{275241,1}},side="H",rank=13,src="spyglass"}
P[273350]={items={{273359,1},{275242,1}},side="H",rank=12,src="spyglass"}
P[273351]={items={{273360,1},{275229,1}},side="H",rank=12,src="spyglass"}
P[273352]={honor=6000,items={{20559,10}},side="H",src="spyglass"}
P[273353]={honor=4500,items={{20558,10}},side="H",src="spyglass"}
P[273355]={honor=7500,items={{274895,10}},side="H",src="spyglass"}
P[273356]={honor=9000,items={{20560,15}},side="H",src="spyglass"}
P[273357]={honor=9350,items={{20559,15}},side="H",src="spyglass"}
P[273358]={honor=7500,items={{20558,10}},side="H",src="spyglass"}
P[273359]={honor=9000,items={{20558,15}},side="H",src="spyglass"}
P[273360]={honor=6350,items={{20559,10}},side="H",src="spyglass"}
P[273361]={honor=4500,items={{20558,10}},side="H",src="spyglass"}
P[273362]={honor=6000,items={{20559,10}},side="H",src="spyglass"}
P[273363]={honor=7500,items={{20558,10}},side="A",src="spyglass+att"}
P[273364]={honor=4500,items={{20558,10}},side="A",src="spyglass+att"}
P[273365]={honor=7500,items={{274895,10}},side="A",src="spyglass+att"}
P[273366]={honor=6000,items={{20559,10}},side="A",src="spyglass+att"}
P[273367]={honor=6000,items={{20559,10}},side="H",src="spyglass"}
P[273368]={honor=7500,items={{20558,10}},side="A",src="spyglass+att"}
P[273369]={honor=6000,items={{20559,10}},side="A",src="spyglass+att"}
P[273370]={honor=7500,items={{274895,10}},side="A",src="spyglass+att"}
P[273371]={honor=9350,items={{20559,15}},side="A",src="spyglass+att"}
P[273372]={honor=6000,items={{20559,10}},side="H",src="spyglass"}
P[273373]={honor=9000,items={{20558,15}},side="A",src="spyglass+att"}
P[273374]={honor=9000,items={{20560,15}},side="A",src="spyglass+att"}
P[273375]={honor=6350,items={{20559,10}},side="A",src="spyglass+att"}
P[273377]={honor=7500,items={{20558,10}},side="A",src="spyglass+att"}
P[273378]={honor=6000,items={{20559,10}},side="A",src="spyglass+att"}
P[273379]={honor=7500,items={{274895,10}},side="A",src="spyglass+att"}
P[273380]={honor=9350,items={{20559,15}},side="A",src="spyglass+att"}
P[273381]={honor=4500,items={{20558,10}},side="H",src="spyglass"}
P[273382]={honor=7500,items={{20558,10}},side="H",src="spyglass"}
P[273383]={honor=7500,items={{274895,10}},side="H",src="spyglass"}
P[273384]={honor=9350,items={{20559,15}},side="H",src="spyglass"}
P[273385]={honor=9000,items={{20558,15}},side="H",src="spyglass"}
P[273386]={honor=9000,items={{20560,15}},side="H",src="spyglass"}
P[273387]={honor=6350,items={{20559,10}},side="H",src="spyglass"}
P[273388]={honor=6000,items={{20559,10}},side="H",src="spyglass"}
P[273391]={items={{273368,1},{275239,1}},side="A",rank=10,src="spyglass"}
P[273392]={items={{272670,1},{275229,1}},side="A",rank=12,src="spyglass"}
P[273393]={items={{272656,1},{275242,1}},side="A",rank=12,src="spyglass"}
P[273394]={items={{272669,1},{275241,1}},side="A",rank=13,src="spyglass"}
P[273395]={items={{273371,1},{275238,1}},side="A",rank=13,src="spyglass"}
P[273396]={items={{273370,1},{275243,1}},side="A",rank=9,src="spyglass"}
P[273399]={items={{273377,1},{275239,1}},side="A",rank=10,src="spyglass"}
P[273400]={items={{273375,1},{275229,1}},side="A",rank=12,src="spyglass"}
P[273401]={items={{273373,1},{275242,1}},side="A",rank=12,src="spyglass"}
P[273402]={items={{273374,1},{275241,1}},side="A",rank=13,src="spyglass"}
P[273403]={items={{273380,1},{275238,1}},side="A",rank=13,src="spyglass"}
P[273404]={items={{273379,1},{275243,1}},side="A",rank=9,src="spyglass"}
P[273405]={items={{273384,1},{275238,1}},side="H",rank=13,src="spyglass"}
P[273406]={items={{273386,1},{275241,1}},side="H",rank=13,src="spyglass"}
P[273407]={items={{273387,1},{275229,1}},side="H",rank=12,src="spyglass"}
P[273408]={items={{273385,1},{275242,1}},side="H",rank=12,src="spyglass"}
P[273410]={items={{273383,1},{275243,1}},side="H",rank=9,src="spyglass"}
P[273411]={items={{273382,1},{275239,1}},side="H",rank=10,src="spyglass"}
P[273413]={items={{272626,1},{275238,1}},side="H",rank=13,src="spyglass"}
P[273414]={items={{272641,1},{275241,1}},side="H",rank=13,src="spyglass"}
P[273415]={items={{272642,1},{275229,1}},side="H",rank=12,src="spyglass"}
P[273416]={items={{272627,1},{275242,1}},side="H",rank=12,src="spyglass"}
P[273418]={items={{272606,1},{275243,1}},side="H",rank=9,src="spyglass"}
P[273419]={items={{272464,1},{275239,1}},side="H",rank=10,src="spyglass"}
P[273421]={items={{272677,1},{275241,1}},side="A",rank=13,src="spyglass"}
P[273422]={items={{273447,1},{275242,1}},side="A",rank=12,src="spyglass"}
P[273423]={items={{272678,1},{275229,1}},side="A",rank=12,src="spyglass"}
P[273424]={items={{273448,1},{275238,1}},side="A",rank=13,src="spyglass"}
P[273426]={items={{273443,1},{275243,1}},side="A",rank=9,src="spyglass"}
P[273427]={items={{273445,1},{275239,1}},side="A",rank=10,src="spyglass"}
P[273429]={items={{272611,1},{275243,1}},side="H",rank=9,src="spyglass"}
P[273431]={items={{272619,1},{275239,1}},side="H",rank=10,src="spyglass"}
P[273433]={items={{272650,1},{275229,1}},side="H",rank=12,src="spyglass"}
P[273434]={items={{272649,1},{275241,1}},side="H",rank=13,src="spyglass"}
P[273435]={items={{272634,1},{275238,1}},side="H",rank=13,src="spyglass"}
P[273436]={items={{272663,1},{275242,1}},side="H",rank=12,src="spyglass"}
P[273443]={honor=7500,items={{274895,10}},side="A",src="spyglass+att"}
P[273444]={honor=4500,items={{20558,10}},side="A",src="spyglass+att"}
P[273445]={honor=7500,items={{20558,10}},side="A",src="spyglass+att"}
P[273447]={honor=9000,items={{20558,15}},side="A",src="spyglass+att"}
P[273448]={honor=9350,items={{20559,15}},side="A",src="spyglass+att"}
P[273449]={honor=6000,items={{20559,10}},side="A",src="spyglass+att"}
P[273450]={honor=4500,items={{20558,10}},side="H",src="spyglass"}
P[274176]={honor=7500,items={{274895,10}},side="A",src="spyglass+att"}
P[274177]={honor=7500,items={{20558,10}},side="A",src="spyglass+att"}
P[274178]={honor=9000,items={{20560,15}},side="A",src="spyglass+att"}
P[274179]={honor=9350,items={{20559,15}},side="A",src="spyglass+att"}
P[274180]={honor=9000,items={{20558,15}},side="A",src="spyglass+att"}
P[274181]={honor=6350,items={{20559,10}},side="A",src="spyglass+att"}
P[274182]={honor=4500,items={{20558,10}},side="A",src="spyglass+att"}
P[274183]={items={{274192,1},{275243,1}},side="A",rank=9,src="spyglass"}
P[274184]={items={{274177,1},{275239,1}},side="A",rank=10,src="spyglass"}
P[274187]={items={{274194,1},{275238,1}},side="A",rank=13,src="spyglass"}
P[274188]={items={{274196,1},{275241,1}},side="A",rank=13,src="spyglass"}
P[274189]={items={{274180,1},{275242,1}},side="A",rank=12,src="spyglass"}
P[274190]={items={{274181,1},{275229,1}},side="A",rank=12,src="spyglass"}
P[274192]={honor=7500,items={{274895,10}},side="A",src="spyglass+att"}
P[274193]={honor=7500,items={{20558,10}},side="A",src="spyglass+att"}
P[274194]={honor=9350,items={{20559,15}},side="A",src="spyglass+att"}
P[274195]={honor=9000,items={{20558,15}},side="A",src="spyglass+att"}
P[274196]={honor=9000,items={{20560,15}},side="A",src="spyglass+att"}
P[274197]={honor=6350,items={{20559,10}},side="A",src="spyglass+att"}
P[274198]={items={{274176,1},{275243,1}},side="A",rank=9,src="spyglass"}
P[274199]={items={{274193,1},{275239,1}},side="A",rank=10,src="spyglass"}
P[274202]={items={{274179,1},{275238,1}},side="A",rank=13,src="spyglass"}
P[274203]={items={{274178,1},{275241,1}},side="A",rank=13,src="spyglass"}
P[274204]={items={{274195,1},{275242,1}},side="A",rank=12,src="spyglass"}
P[274205]={items={{274197,1},{275229,1}},side="A",rank=12,src="spyglass"}
P[274206]={items={{274217,1},{275243,1}},side="A",rank=9,src="spyglass"}
P[274207]={items={{274220,1},{275239,1}},side="A",rank=10,src="spyglass"}
P[274210]={items={{274219,1},{275238,1}},side="A",rank=13,src="spyglass"}
P[274211]={items={{274218,1},{275241,1}},side="A",rank=13,src="spyglass"}
P[274212]={items={{274221,1},{275242,1}},side="A",rank=12,src="spyglass"}
P[274213]={items={{274222,1},{275229,1}},side="A",rank=12,src="spyglass"}
P[274214]={honor=6000,items={{20559,10}},side="A",src="spyglass+att"}
P[274215]={honor=4500,items={{20558,10}},side="A",src="spyglass+att"}
P[274217]={honor=7500,items={{274895,10}},side="A",src="spyglass+att"}
P[274218]={honor=9000,items={{20560,15}},side="A",src="spyglass+att"}
P[274219]={honor=9350,items={{20559,15}},side="A",src="spyglass+att"}
P[274220]={honor=7500,items={{20558,10}},side="A",src="spyglass+att"}
P[274221]={honor=9000,items={{20558,15}},side="A",src="spyglass+att"}
P[274222]={honor=6350,items={{20559,10}},side="A",src="spyglass+att"}
P[274223]={honor=4500,items={{20558,10}},side="A",src="spyglass+att"}
P[274224]={honor=6000,items={{20559,10}},side="A",src="spyglass+att"}
P[274225]={honor=6000,items={{20559,10}},side="A",src="spyglass+att"}
P[274226]={honor=7500,items={{274895,10}},side="H",src="spyglass"}
P[274227]={honor=7500,items={{20558,10}},side="H",src="spyglass"}
P[274228]={honor=6000,items={{20559,10}},side="H",src="spyglass"}
P[274229]={honor=4500,items={{20558,10}},side="H",src="spyglass"}
P[274230]={honor=9350,items={{20559,15}},side="H",src="spyglass"}
P[274231]={honor=9000,items={{20560,15}},side="H",src="spyglass"}
P[274232]={honor=9000,items={{20558,15}},side="H",src="spyglass"}
P[274233]={honor=6350,items={{20559,10}},side="H",src="spyglass"}
P[274236]={items={{274227,1},{275239,1}},side="H",rank=10,src="spyglass"}
P[274237]={items={{274226,1},{275243,1}},side="H",rank=9,src="spyglass"}
P[274238]={items={{274230,1},{275238,1}},side="H",rank=13,src="spyglass"}
P[274239]={items={{274231,1},{275241,1}},side="H",rank=13,src="spyglass"}
P[274240]={items={{274232,1},{275242,1}},side="H",rank=12,src="spyglass"}
P[274241]={items={{274233,1},{275229,1}},side="H",rank=12,src="spyglass"}
P[274244]={honor=9350,items={{20559,15}},side="H",src="spyglass"}
P[274245]={honor=9000,items={{20558,15}},side="H",src="spyglass"}
P[274246]={honor=9000,items={{20560,15}},side="H",src="spyglass"}
P[274247]={honor=6350,items={{20559,10}},side="H",src="spyglass"}
P[274250]={items={{274256,1},{275239,1}},side="H",rank=10,src="spyglass"}
P[274251]={items={{274258,1},{275243,1}},side="H",rank=9,src="spyglass"}
P[274252]={items={{274244,1},{275238,1}},side="H",rank=13,src="spyglass"}
P[274253]={items={{274246,1},{275241,1}},side="H",rank=13,src="spyglass"}
P[274254]={items={{274245,1},{275242,1}},side="H",rank=12,src="spyglass"}
P[274255]={items={{274247,1},{275229,1}},side="H",rank=12,src="spyglass"}
P[274256]={honor=7500,items={{20558,10}},side="H",src="spyglass"}
P[274257]={honor=4500,items={{20558,10}},side="H",src="spyglass"}
P[274258]={honor=7500,items={{274895,10}},side="H",src="spyglass"}
P[274259]={honor=6000,items={{20559,10}},side="H",src="spyglass"}
P[274393]={favor=240,n=1,src="tradebook"}
P[274394]={favor=240,n=1,src="tradebook"}
P[274399]={favor=240,n=1,src="tradebook"}
P[274401]={favor=240,n=1,src="tradebook"}
P[274415]={items={{263439,5}},src="spyglass+att"}
P[274417]={items={{263439,10}},src="spyglass+att"}
P[274418]={items={{263439,10}},src="spyglass+att"}
P[274419]={items={{263439,20}},src="spyglass+att"}
P[274420]={items={{263439,20}},src="spyglass+att"}
P[274424]={items={{263439,10}},src="spyglass+att"}
P[274444]={copper=15000,honor=5250,side="H",rank=2,src="spyglass"}
P[274445]={A={{copper=13500,honor=5250},{copper=15000,honor=5250}},Amulti=true,unc=true,rank=2,src="spyglass+att"}
P[274491]={X={{items={{254432,15}}},{items={{254432,60}}}},Xmulti=true,src="att"}
P[274968]={honor=7500,items={{274895,10}},side="H",rank=4,src="spyglass"}
P[274969]={honor=7500,items={{274895,10}},side="A",rank=4,src="spyglass+att"}
P[274974]={items={{19807,20}},src="att"}
P[274977]={copper=2000,n=1,src="tradebook"}
P[275229]={honor=2250,rank=12,src="spyglass+att"}
P[275238]={honor=2650,rank=13,src="spyglass+att"}
P[275239]={honor=2250,rank=10,src="spyglass+att"}
P[275240]={honor=1200,rank=8,src="spyglass+att"}
P[275241]={honor=2650,rank=13,src="spyglass+att"}
P[275242]={honor=2650,rank=12,src="spyglass+att"}
P[275243]={honor=1500,rank=9,src="spyglass+att"}
P[275244]={honor=1500,rank=8,src="spyglass+att"}
P[275437]={honor=6000,items={{20559,10}},side="H",src="spyglass"}
P[275989]={items={{276561,1}},trade=true,src="att"}
P[276272]={items={{274026,1}},src="att"}
P[276273]={items={{274026,1}},src="att"}
P[276274]={items={{274026,1}},src="att"}
P[276275]={items={{274026,1}},src="att"}
P[276278]={items={{19807,1}},src="att"}
P[276279]={items={{19807,5}},src="att"}
P[276280]={items={{19807,10}},src="att"}
P[276542]={items={{274030,8}},src="att"}
P[276543]={items={{274030,6}},src="att"}
P[276544]={items={{274030,6}},src="att"}
P[276545]={items={{274030,6}},src="att"}
P[276928]={copper=1250,n=1,src="tradebook"}
P[276929]={copper=950,n=1,src="tradebook"}
P[276930]={copper=1100,n=1,src="tradebook"}
P[276931]={copper=950,n=1,src="tradebook"}
P[276932]={copper=1250,n=1,src="tradebook"}
P[276933]={copper=1100,n=1,src="tradebook"}
P[276934]={copper=1250,n=1,src="tradebook"}
P[276935]={copper=950,n=1,src="tradebook"}
P[276936]={copper=1100,n=1,src="tradebook"}
P[276937]={copper=950,n=1,src="tradebook"}
P[276938]={copper=1250,n=1,src="tradebook"}
P[276939]={copper=1100,n=1,src="tradebook"}
P[276940]={copper=1250,n=1,src="tradebook"}
P[276941]={copper=950,n=1,src="tradebook"}
P[276942]={copper=1100,n=1,src="tradebook"}
P[276943]={copper=950,n=1,src="tradebook"}
P[276944]={copper=1250,n=1,src="tradebook"}
P[276945]={copper=1100,n=1,src="tradebook"}
P[276946]={copper=1250,n=1,src="tradebook"}
P[276947]={copper=950,n=1,src="tradebook"}
P[276948]={copper=1100,n=1,src="tradebook"}
P[276949]={copper=950,n=1,src="tradebook"}
P[276950]={copper=1250,n=1,src="tradebook"}
P[276951]={copper=1100,n=1,src="tradebook"}
P[276952]={copper=1250,n=1,src="tradebook"}
P[276953]={copper=950,n=1,src="tradebook"}
P[276954]={copper=1100,n=1,src="tradebook"}
P[276955]={copper=950,n=1,src="tradebook"}
P[276956]={copper=1250,n=1,src="tradebook"}
P[276957]={copper=1100,n=1,src="tradebook"}
P[276958]={copper=1250,n=1,src="tradebook"}
P[276959]={copper=950,n=1,src="tradebook"}
P[276960]={copper=1100,n=1,src="tradebook"}
P[276961]={copper=950,n=1,src="tradebook"}
P[276962]={copper=1250,n=1,src="tradebook"}
P[276963]={copper=1100,n=1,src="tradebook"}
P[276964]={copper=1250,n=1,src="tradebook"}
P[276965]={copper=950,n=1,src="tradebook"}
P[276966]={copper=1100,n=1,src="tradebook"}
P[276967]={copper=950,n=1,src="tradebook"}
P[276968]={copper=1250,n=1,src="tradebook"}
P[276969]={copper=1100,n=1,src="tradebook"}
P[276970]={copper=1250,n=1,src="tradebook"}
P[276971]={copper=950,n=1,src="tradebook"}
P[276972]={copper=1100,n=1,src="tradebook"}
P[276973]={copper=950,n=1,src="tradebook"}
P[276974]={copper=1250,n=1,src="tradebook"}
P[276975]={copper=1100,n=1,src="tradebook"}
P[276976]={copper=100000,n=1,src="tradebook"}
P[276977]={copper=100000,n=1,src="tradebook"}
P[276978]={copper=100000,n=1,src="tradebook"}
P[276979]={copper=100000,n=1,src="tradebook"}
P[276980]={copper=100000,n=1,src="tradebook"}
P[276981]={copper=100000,n=1,src="tradebook"}
P[276982]={copper=100000,n=1,src="tradebook"}
P[276983]={copper=100000,n=1,src="tradebook"}
P[277716]={copper=150,n=1,src="tradebook"}
P[278157]={honor=10500,items={{274895,10}},side="A",rank=14,src="spyglass+att"}
P[278158]={honor=10500,items={{274895,10}},side="A",rank=14,src="spyglass+att"}
P[278468]={honor=10500,items={{274895,10}},side="A",rank=14,src="spyglass+att"}
P[278469]={honor=10500,items={{274895,10}},side="H",rank=14,src="spyglass"}
P[279277]={items={{279276,20}},trade=true,src="att"}
P[279471]={items={{279450,6}},trade=true,src="att"}
P[280321]={favor=180,n=1,src="tradebook"}
P[280322]={favor=180,n=1,src="tradebook"}
P[280323]={favor=180,n=1,src="tradebook"}
P[280325]={favor=180,n=1,src="tradebook"}
P[280326]={favor=180,n=1,src="tradebook"}
P[280327]={favor=180,n=1,src="tradebook"}
P[280328]={favor=180,n=1,src="tradebook"}
P[282283]={items={{279537,1}},trade=true,src="att"}
P[284664]={favor=1500,src="att"}
P[285285]={favor=45,n=1,src="tradebook"}
P[285286]={favor=180,n=1,src="tradebook"}
P[285287]={favor=270,n=1,src="tradebook"}
P[285288]={favor=270,n=1,src="tradebook"}
P[285289]={favor=30,n=1,src="tradebook"}
P[285290]={favor=60,n=1,src="tradebook"}
P[285291]={favor=90,n=1,src="tradebook"}
P[289560]={favor=180,n=1,src="tradebook"}
P[1132]={copper=200000,ev="forever_itemsparse_buyprice",side="H",npc={3362},src="itemsparse+att_vendor"}
P[2411]={copper=200000,ev="forever_itemsparse_buyprice",side="A",npc={1460},src="itemsparse+att_vendor"}
P[2414]={copper=200000,ev="forever_itemsparse_buyprice",side="A",npc={384,1460,2357,4885},src="itemsparse+att_vendor"}
P[5655]={copper=200000,ev="forever_itemsparse_buyprice",side="A",npc={384,1460,2357,4885},src="itemsparse+att_vendor"}
P[5656]={copper=200000,ev="forever_itemsparse_buyprice",side="A",npc={384,1460,2357,4885},src="itemsparse+att_vendor"}
P[5665]={copper=200000,ev="forever_itemsparse_buyprice",side="H",npc={3362},src="itemsparse+att_vendor"}
P[5668]={copper=200000,ev="forever_itemsparse_buyprice",side="H",npc={3362},src="itemsparse+att_vendor"}
P[5864]={copper=200000,ev="forever_itemsparse_buyprice",side="A",npc={1261},src="itemsparse+att_vendor"}
P[5872]={copper=200000,ev="forever_itemsparse_buyprice",side="A",npc={1261},src="itemsparse+att_vendor"}
P[5873]={copper=200000,ev="forever_itemsparse_buyprice",side="A",npc={1261},src="itemsparse+att_vendor"}
P[7742]={copper=2400,ev="forever_itemsparse_buyprice",npc={6777},src="itemsparse+att_vendor"}
P[8495]={copper=4000,ev="forever_itemsparse_buyprice",npc={2663},src="itemsparse+att_vendor"}
P[8496]={copper=4000,ev="forever_itemsparse_buyprice",npc={2663},src="itemsparse+att_vendor"}
P[8497]={copper=2000,ev="forever_itemsparse_buyprice",side="A",npc={1263},src="itemsparse+att_vendor"}
P[8563]={copper=200000,ev="forever_itemsparse_buyprice",side="A",npc={7955},src="itemsparse+att_vendor"}
P[8588]={copper=200000,ev="forever_itemsparse_buyprice",side="H",npc={7952},src="itemsparse+att_vendor"}
P[8591]={copper=200000,ev="forever_itemsparse_buyprice",side="H",npc={7952},src="itemsparse+att_vendor"}
P[8592]={copper=200000,ev="forever_itemsparse_buyprice",side="H",npc={7952},src="itemsparse+att_vendor"}
P[8595]={copper=200000,ev="forever_itemsparse_buyprice",side="A",npc={7955},src="itemsparse+att_vendor"}
P[8629]={copper=200000,ev="forever_itemsparse_buyprice",side="A",npc={4730},src="itemsparse+att_vendor"}
P[8631]={copper=200000,ev="forever_itemsparse_buyprice",side="A",npc={4730},src="itemsparse+att_vendor"}
P[8632]={copper=200000,ev="forever_itemsparse_buyprice",side="A",npc={4730},src="itemsparse+att_vendor"}
P[10360]={copper=5000,ev="forever_itemsparse_buyprice",side="H",npc={8404},src="itemsparse+att_vendor"}
P[10361]={copper=5000,ev="forever_itemsparse_buyprice",side="H",npc={8404},src="itemsparse+att_vendor"}
P[10392]={copper=5000,ev="forever_itemsparse_buyprice",side="H",npc={8404},src="itemsparse+att_vendor"}
P[11026]={copper=10000,ev="forever_itemsparse_buyprice",npc={14860},src="itemsparse+att_vendor"}
P[11027]={copper=10000,ev="forever_itemsparse_buyprice",npc={14860},src="itemsparse+att_vendor"}
P[11325]={copper=600,ev="forever_itemsparse_buyprice",npc={9499},src="itemsparse+att_vendor"}
P[13086]={copper=2000000,ev="forever_itemsparse_buyprice",side="A",npc={10618},src="itemsparse+att_vendor"}
P[13321]={copper=200000,ev="forever_itemsparse_buyprice",side="A",npc={7955},src="itemsparse+att_vendor"}
P[13322]={copper=200000,ev="forever_itemsparse_buyprice",side="A",npc={7955},src="itemsparse+att_vendor"}
P[13331]={copper=200000,ev="forever_itemsparse_buyprice",side="H",npc={4731},src="itemsparse+att_vendor"}
P[13332]={copper=200000,ev="forever_itemsparse_buyprice",side="H",npc={4731},src="itemsparse+att_vendor"}
P[13333]={copper=200000,ev="forever_itemsparse_buyprice",side="H",npc={4731},src="itemsparse+att_vendor"}
P[13334]={copper=2000000,ev="forever_itemsparse_buyprice",side="H",npc={4731},src="itemsparse+att_vendor"}
P[13482]={copper=15000,ev="forever_itemsparse_buyprice",rep="Honored",npc={11536},src="itemsparse+att_vendor"}
P[13484]={copper=15000,ev="forever_itemsparse_buyprice",rep="Friendly",npc={11557},src="itemsparse+att_vendor"}
P[13501]={copper=30000,ev="forever_itemsparse_buyprice",npc={11278},src="itemsparse+att_vendor"}
P[13724]={copper=6000,ev="forever_itemsparse_buyprice",stack=5,rep="Friendly",npc={11536},src="itemsparse+att_vendor"}
P[13810]={copper=6000,ev="forever_itemsparse_buyprice",stack=5,rep="Revered",npc={11536},src="itemsparse+att_vendor"}
P[13813]={copper=6000,ev="forever_itemsparse_buyprice",stack=5,rep="Revered",npc={11536},src="itemsparse+att_vendor"}
P[15277]={copper=200000,ev="forever_itemsparse_buyprice",side="H",npc={3685},src="itemsparse+att_vendor"}
P[15290]={copper=200000,ev="forever_itemsparse_buyprice",side="H",npc={3685},src="itemsparse+att_vendor"}
P[16768]={copper=150000,ev="forever_itemsparse_buyprice",npc={11555},src="itemsparse+att_vendor"}
P[16769]={copper=133081,ev="forever_itemsparse_buyprice",npc={11555},src="itemsparse+att_vendor"}
P[18169]={copper=100000,ev="forever_itemsparse_buyprice",npc={11536},src="itemsparse+att_vendor"}
P[18170]={copper=100000,ev="forever_itemsparse_buyprice",npc={11536},src="itemsparse+att_vendor"}
P[18171]={copper=100000,ev="forever_itemsparse_buyprice",npc={11536},src="itemsparse+att_vendor"}
P[18172]={copper=100000,ev="forever_itemsparse_buyprice",npc={11536},src="itemsparse+att_vendor"}
P[18173]={copper=100000,ev="forever_itemsparse_buyprice",npc={11536},src="itemsparse+att_vendor"}
P[18182]={copper=400000,ev="forever_itemsparse_buyprice",npc={11536},src="itemsparse+att_vendor"}
P[18245]={copper=1000000,ev="forever_itemsparse_buyprice",side="H",npc={12796},src="itemsparse+att_vendor"}
P[18246]={copper=1000000,ev="forever_itemsparse_buyprice",side="H",npc={12796},src="itemsparse+att_vendor"}
P[18247]={copper=1000000,ev="forever_itemsparse_buyprice",side="H",npc={12796},src="itemsparse+att_vendor"}
P[18248]={copper=1000000,ev="forever_itemsparse_buyprice",side="H",npc={12796},src="itemsparse+att_vendor"}
P[18766]={copper=2000000,ev="forever_itemsparse_buyprice",side="A",npc={4730},src="itemsparse+att_vendor"}
P[18767]={copper=2000000,ev="forever_itemsparse_buyprice",side="A",npc={4730},src="itemsparse+att_vendor"}
P[18772]={copper=2000000,ev="forever_itemsparse_buyprice",side="A",npc={7955},src="itemsparse+att_vendor"}
P[18773]={copper=2000000,ev="forever_itemsparse_buyprice",side="A",npc={7955},src="itemsparse+att_vendor"}
P[18774]={copper=2000000,ev="forever_itemsparse_buyprice",side="A",npc={7955},src="itemsparse+att_vendor"}
P[18776]={copper=2000000,ev="forever_itemsparse_buyprice",side="A",npc={384,2357,4885},src="itemsparse+att_vendor"}
P[18777]={copper=2000000,ev="forever_itemsparse_buyprice",side="A",npc={384,2357,4885},src="itemsparse+att_vendor"}
P[18778]={copper=2000000,ev="forever_itemsparse_buyprice",side="A",npc={384,2357,4885},src="itemsparse+att_vendor"}
P[18785]={copper=2000000,ev="forever_itemsparse_buyprice",side="A",npc={1261},src="itemsparse+att_vendor"}
P[18786]={copper=2000000,ev="forever_itemsparse_buyprice",side="A",npc={1261},src="itemsparse+att_vendor"}
P[18787]={copper=2000000,ev="forever_itemsparse_buyprice",side="A",npc={1261},src="itemsparse+att_vendor"}
P[18788]={copper=2000000,ev="forever_itemsparse_buyprice",side="H",npc={7952},src="itemsparse+att_vendor"}
P[18789]={copper=2000000,ev="forever_itemsparse_buyprice",side="H",npc={7952},src="itemsparse+att_vendor"}
P[18790]={copper=2000000,ev="forever_itemsparse_buyprice",side="H",npc={7952},src="itemsparse+att_vendor"}
P[18791]={copper=2000000,ev="forever_itemsparse_buyprice",side="H",npc={4731},src="itemsparse+att_vendor"}
P[18793]={copper=2000000,ev="forever_itemsparse_buyprice",side="H",npc={3685},src="itemsparse+att_vendor"}
P[18794]={copper=2000000,ev="forever_itemsparse_buyprice",side="H",npc={3685},src="itemsparse+att_vendor"}
P[18795]={copper=2000000,ev="forever_itemsparse_buyprice",side="H",npc={3685},src="itemsparse+att_vendor"}
P[18796]={copper=2000000,ev="forever_itemsparse_buyprice",side="H",npc={3362},src="itemsparse+att_vendor"}
P[18797]={copper=2000000,ev="forever_itemsparse_buyprice",side="H",npc={3362},src="itemsparse+att_vendor"}
P[18798]={copper=2000000,ev="forever_itemsparse_buyprice",side="H",npc={3362},src="itemsparse+att_vendor"}
P[18902]={copper=2000000,ev="forever_itemsparse_buyprice",side="A",npc={4730},src="itemsparse+att_vendor"}
P[19029]={copper=2000000,ev="forever_itemsparse_buyprice",rep="Exalted",side="H",npc={13218},src="itemsparse+att_vendor+spyglass_av"}
P[19030]={copper=2000000,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={13216},src="itemsparse+att_vendor+spyglass_av"}
P[19031]={copper=10000,ev="forever_itemsparse_buyprice",rep="Friendly",side="H",npc={13218},src="itemsparse+att_vendor+spyglass_av"}
P[19032]={copper=10000,ev="forever_itemsparse_buyprice",rep="Friendly",side="A",npc={13216},src="itemsparse+att_vendor+spyglass_av"}
P[19045]={copper=50000,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={13216},src="itemsparse+att_vendor+spyglass_av"}
P[19046]={copper=50000,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={13218},src="itemsparse+att_vendor+spyglass_av"}
P[19060]={copper=2000,ev="forever_itemsparse_buyprice",stack=5,rep="Friendly",src="itemsparse+spyglass_wsg"}
P[19061]={copper=1500,ev="forever_itemsparse_buyprice",stack=5,rep="Friendly",src="itemsparse+spyglass_wsg"}
P[19062]={copper=1000,ev="forever_itemsparse_buyprice",stack=5,rep="Friendly",src="itemsparse+spyglass_wsg"}
P[19066]={copper=2000,ev="forever_itemsparse_buyprice",stack=5,rep="Friendly",src="itemsparse+spyglass_wsg"}
P[19067]={copper=1500,ev="forever_itemsparse_buyprice",stack=5,rep="Friendly",src="itemsparse+spyglass_wsg"}
P[19068]={copper=1000,ev="forever_itemsparse_buyprice",stack=5,rep="Friendly",src="itemsparse+spyglass_wsg"}
P[19083]={copper=75224,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={13218},src="itemsparse+att_vendor+spyglass_av"}
P[19084]={copper=75500,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={13216},src="itemsparse+att_vendor+spyglass_av"}
P[19085]={copper=75776,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={13218},src="itemsparse+att_vendor+spyglass_av"}
P[19086]={copper=76045,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={13216},src="itemsparse+att_vendor+spyglass_av"}
P[19087]={copper=50881,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={13218},src="itemsparse+att_vendor+spyglass_av"}
P[19088]={copper=76597,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={13218},src="itemsparse+att_vendor+spyglass_av"}
P[19089]={copper=59304,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={13218},src="itemsparse+att_vendor+spyglass_av"}
P[19090]={copper=51428,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={13218},src="itemsparse+att_vendor+spyglass_av"}
P[19091]={copper=47443,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={13216},src="itemsparse+att_vendor+spyglass_av"}
P[19092]={copper=71165,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={13216},src="itemsparse+att_vendor+spyglass_av"}
P[19093]={copper=59304,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={13216},src="itemsparse+att_vendor+spyglass_av"}
P[19094]={copper=47443,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={13216},src="itemsparse+att_vendor+spyglass_av"}
P[19095]={copper=71648,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={13218},src="itemsparse+att_vendor+spyglass_av"}
P[19096]={copper=71648,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={13218},src="itemsparse+att_vendor+spyglass_av"}
P[19097]={copper=71648,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={13216},src="itemsparse+att_vendor+spyglass_av"}
P[19098]={copper=71648,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={13216},src="itemsparse+att_vendor+spyglass_av"}
P[19099]={copper=315329,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={13218},src="itemsparse+att_vendor+spyglass_av"}
P[19100]={copper=316503,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={13216},src="itemsparse+att_vendor+spyglass_av"}
P[19101]={copper=397057,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={13218},src="itemsparse+att_vendor+spyglass_av"}
P[19102]={copper=398525,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={13216},src="itemsparse+att_vendor+spyglass_av"}
P[19103]={copper=319995,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={13218},src="itemsparse+att_vendor+spyglass_av"}
P[19104]={copper=321137,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={13216},src="itemsparse+att_vendor+spyglass_av"}
P[19202]={copper=22000,ev="forever_itemsparse_buyprice",rep="Honored",npc={11557},src="itemsparse+att_vendor"}
P[19204]={copper=40000,ev="forever_itemsparse_buyprice",rep="Revered",npc={11557},src="itemsparse+att_vendor"}
P[19215]={copper=22000,ev="forever_itemsparse_buyprice",rep="Honored",npc={11557},src="itemsparse+att_vendor"}
P[19218]={copper=40000,ev="forever_itemsparse_buyprice",rep="Revered",npc={11557},src="itemsparse+att_vendor"}
P[19301]={copper=7000,ev="forever_itemsparse_buyprice",stack=5,rep="Honored",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19307]={copper=8000,ev="forever_itemsparse_buyprice",stack=20,rep="Friendly",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19308]={copper=500000,ev="forever_itemsparse_buyprice",rep="Exalted",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19309]={copper=500000,ev="forever_itemsparse_buyprice",rep="Exalted",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19310]={copper=500000,ev="forever_itemsparse_buyprice",rep="Exalted",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19311]={copper=500000,ev="forever_itemsparse_buyprice",rep="Exalted",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19312]={copper=500000,ev="forever_itemsparse_buyprice",rep="Exalted",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19315]={copper=500000,ev="forever_itemsparse_buyprice",rep="Exalted",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19316]={copper=6000,ev="forever_itemsparse_buyprice",stack=200,rep="Honored",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19317]={copper=6000,ev="forever_itemsparse_buyprice",stack=200,rep="Honored",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19318]={copper=5000,ev="forever_itemsparse_buyprice",stack=5,rep="Friendly",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19319]={copper=350000,ev="forever_itemsparse_buyprice",rep="Revered",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19320]={copper=350000,ev="forever_itemsparse_buyprice",rep="Revered",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19321]={copper=795297,ev="forever_itemsparse_buyprice",rep="Exalted",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19323]={copper=1564900,ev="forever_itemsparse_buyprice",rep="Exalted",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19324]={copper=1256618,ev="forever_itemsparse_buyprice",rep="Exalted",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19325]={copper=755555,ev="forever_itemsparse_buyprice",rep="Exalted",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[19326]={copper=22000,ev="forever_itemsparse_buyprice",rep="Honored",npc={11557},src="itemsparse+att_vendor"}
P[19327]={copper=40000,ev="forever_itemsparse_buyprice",rep="Revered",npc={11557},src="itemsparse+att_vendor"}
P[19445]={copper=30000,ev="forever_itemsparse_buyprice",rep="Honored",npc={11557},src="itemsparse+att_vendor"}
P[19505]={copper=50000,ev="forever_itemsparse_buyprice",rep="Exalted",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19506]={copper=50000,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19510]={copper=75000,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19511]={copper=60000,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19512]={copper=45000,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19513]={copper=20000,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19514]={copper=75000,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19515]={copper=45000,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19516]={copper=60000,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19517]={copper=20000,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19518]={copper=75000,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19519]={copper=60000,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19520]={copper=45000,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19521]={copper=20000,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19522]={copper=75000,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19523]={copper=60000,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19524]={copper=45000,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19525]={copper=20000,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19526]={copper=90580,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19527]={copper=48159,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19528]={copper=23904,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19529]={copper=10613,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19530]={copper=85492,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19531]={copper=50242,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19532]={copper=24934,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19533]={copper=10772,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19534]={copper=75000,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19535]={copper=60000,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19536]={copper=45000,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19537]={copper=20000,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19538]={copper=75000,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19539]={copper=60000,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19540]={copper=45000,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19541]={copper=20000,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19542]={copper=297673,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19543]={copper=174910,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19544]={copper=86791,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19545]={copper=34845,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19546]={copper=280715,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19547]={copper=164981,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19548]={copper=81882,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19549]={copper=35372,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19550]={copper=274611,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19551]={copper=160783,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19552]={copper=79498,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19553]={copper=34217,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19554]={copper=274611,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19555]={copper=160783,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19556]={copper=79498,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19557]={copper=36427,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19558]={copper=220059,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19559]={copper=120587,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19560]={copper=59624,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19561]={copper=25663,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19562]={copper=205958,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19563]={copper=120587,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19564]={copper=59624,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19565]={copper=25663,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19566]={copper=350857,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19567]={copper=200979,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19568]={copper=99373,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19569]={copper=42771,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19570]={copper=356148,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19571]={copper=209282,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19572]={copper=103864,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19573]={copper=44870,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[19578]={copper=88497,ev="forever_itemsparse_buyprice",rep="Exalted",npc={14753,14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19580]={copper=48175,ev="forever_itemsparse_buyprice",rep="Exalted",npc={14753,14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19581]={copper=24727,ev="forever_itemsparse_buyprice",rep="Exalted",npc={14753,14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19582]={copper=121103,ev="forever_itemsparse_buyprice",rep="Exalted",npc={14753,14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19583]={copper=72262,ev="forever_itemsparse_buyprice",rep="Exalted",npc={14753,14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19584]={copper=37090,ev="forever_itemsparse_buyprice",rep="Exalted",npc={14753,14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19587]={copper=100919,ev="forever_itemsparse_buyprice",rep="Exalted",npc={14753,14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19589]={copper=60218,ev="forever_itemsparse_buyprice",rep="Exalted",npc={14753,14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19590]={copper=30909,ev="forever_itemsparse_buyprice",rep="Exalted",npc={14753,14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19595]={copper=87549,ev="forever_itemsparse_buyprice",rep="Exalted",npc={14753,14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19596]={copper=52427,ev="forever_itemsparse_buyprice",rep="Exalted",npc={14753,14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19597]={copper=27006,ev="forever_itemsparse_buyprice",rep="Exalted",npc={14753,14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[19974]={copper=10000,ev="forever_itemsparse_buyprice",npc={12919},src="itemsparse+att_vendor"}
P[20041]={copper=56764,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20042]={copper=56972,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20043]={copper=88066,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20045]={copper=73921,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20046]={copper=74180,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20047]={copper=59557,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20048]={copper=89656,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20049]={copper=89975,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20050]={copper=136031,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20052]={copper=102849,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20053]={copper=103238,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20054]={copper=82910,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20055]={copper=184337,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20057]={copper=123274,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20058]={copper=123744,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20059]={copper=159473,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20060]={copper=160061,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20061]={copper=128505,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20069]={copper=550995,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20070]={copper=442362,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20071]={copper=41230,ev="forever_itemsparse_buyprice",rep="Friendly",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20073]={copper=121395,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20088]={copper=52478,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20089]={copper=26040,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20090]={copper=9373,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20091]={copper=74297,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20092]={copper=36875,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20093]={copper=13217,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20094]={copper=49873,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20095]={copper=24749,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20096]={copper=10692,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20097]={copper=33619,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20098]={copper=16684,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20099]={copper=7207,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20100]={copper=63732,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20101]={copper=31628,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20102]={copper=13661,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20103]={copper=42952,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20104]={copper=21314,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20105]={copper=9207,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20106]={copper=34732,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20107]={copper=16008,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20108]={copper=10375,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20109]={copper=48938,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20110]={copper=24287,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20111]={copper=15810,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20112]={copper=61868,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20113]={copper=30705,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20114]={copper=13264,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20115]={copper=41708,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20116]={copper=20699,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20117]={copper=8941,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20124]={copper=35376,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20125]={copper=15883,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20126]={copper=10294,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20127]={copper=48558,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20128]={copper=24102,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20129]={copper=15688,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[20131]={copper=50000,ev="forever_itemsparse_buyprice",rep="Exalted",side="H",src="itemsparse+spyglass_ab"}
P[20132]={copper=50000,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",src="itemsparse+spyglass_ab"}
P[20225]={copper=2000,ev="forever_itemsparse_buyprice",stack=5,rep="Friendly",side="A",src="itemsparse+spyglass_ab"}
P[20226]={copper=1000,ev="forever_itemsparse_buyprice",stack=5,rep="Friendly",side="A",src="itemsparse+spyglass_ab"}
P[20227]={copper=1500,ev="forever_itemsparse_buyprice",stack=5,rep="Friendly",side="A",src="itemsparse+spyglass_ab"}
P[20237]={copper=1500,ev="forever_itemsparse_buyprice",stack=5,rep="Friendly",side="A",src="itemsparse+spyglass_ab"}
P[20243]={copper=2000,ev="forever_itemsparse_buyprice",stack=5,rep="Friendly",side="A",src="itemsparse+spyglass_ab"}
P[20244]={copper=1000,ev="forever_itemsparse_buyprice",stack=5,rep="Friendly",side="A",src="itemsparse+spyglass_ab"}
P[20425]={copper=15211,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[20426]={copper=20000,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[20427]={copper=3650,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[20428]={copper=3650,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[20429]={copper=20000,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[20430]={copper=12169,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[20431]={copper=20000,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[20434]={copper=15211,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[20437]={copper=9126,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[20438]={copper=9126,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[20439]={copper=20000,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[20440]={copper=12910,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[20441]={copper=12169,ev="forever_itemsparse_buyprice",rep="Revered",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[20442]={copper=20000,ev="forever_itemsparse_buyprice",rep="Honored",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[20443]={copper=13050,ev="forever_itemsparse_buyprice",rep="Revered",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[20444]={copper=20000,ev="forever_itemsparse_buyprice",rep="Honored",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[21117]={copper=28230,ev="forever_itemsparse_buyprice",rep="Friendly",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[21118]={copper=15230,ev="forever_itemsparse_buyprice",rep="Friendly",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[21119]={copper=7230,ev="forever_itemsparse_buyprice",rep="Friendly",side="A",npc={15127},src="itemsparse+att_vendor+spyglass_ab"}
P[21563]={copper=755555,ev="forever_itemsparse_buyprice",rep="Exalted",npc={13216,13218},src="itemsparse+att_vendor+spyglass_av"}
P[21565]={copper=40000,ev="forever_itemsparse_buyprice",rep="Friendly",npc={14753,14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[21566]={copper=20000,ev="forever_itemsparse_buyprice",rep="Friendly",npc={14753,14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[21567]={copper=40000,ev="forever_itemsparse_buyprice",rep="Friendly",npc={14753,14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[21568]={copper=20000,ev="forever_itemsparse_buyprice",rep="Friendly",npc={14753,14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[22392]={copper=25000,ev="forever_itemsparse_buyprice",rep="Friendly",npc={11557},src="itemsparse+att_vendor"}
P[22651]={copper=165737,ev="forever_itemsparse_buyprice",rep="Exalted",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[22672]={copper=166347,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[22673]={copper=250460,ev="forever_itemsparse_buyprice",rep="Exalted",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[22676]={copper=253253,ev="forever_itemsparse_buyprice",rep="Exalted",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[22740]={copper=219678,ev="forever_itemsparse_buyprice",rep="Exalted",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[22741]={copper=220461,ev="forever_itemsparse_buyprice",rep="Exalted",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[22747]={copper=167633,ev="forever_itemsparse_buyprice",rep="Exalted",side="H",npc={14754},src="itemsparse+att_vendor+spyglass_wsg"}
P[22748]={copper=242207,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[22749]={copper=211086,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[22750]={copper=211869,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[22752]={copper=170748,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
P[22753]={copper=171358,ev="forever_itemsparse_buyprice",rep="Exalted",side="A",npc={14753},src="itemsparse+att_vendor+spyglass_wsg"}
CI[3466]={n="Strong Flux",ic=133587}
CI[3486]={n="Heavy Grinding Stone",ic=135245}
CI[3859]={n="Steel Bar",ic=133234}
CI[4625]={n="Firebloom",ic=134200}
CI[4791]={n="Enchanted Water",ic=134797}
CI[7068]={n="Elemental Fire",ic=135805}
CI[7069]={n="Elemental Air",ic=136107}
CI[7714]={ic=135643}
CI[7740]={n="Gni'kiv Medallion",ic=133276}
CI[7741]={n="The Shaft of Tsol",ic=135225}
CI[7970]={n="E.C.A.C.",ic=134059}
CI[8170]={n="Rugged Leather",ic=134251}
CI[9241]={n="Sacred Mallet",ic=133056}
CI[9379]={ic=135355}
CI[9719]={n="Broken Blade of Heroes",ic=135280}
CI[11086]={ic=135353}
CI[11144]={n="Truesilver Rod",ic=135148}
CI[12365]={n="Dense Stone",ic=134461}
CI[12709]={ic=135343}
CI[13370]={n="Vitreous Focuser",ic=135143}
CI[13752]={n="Soulbound Keepsake",ic=133736}
CI[17693]={n="Coated Cerulean Vial",ic=134865}
CI[19227]={n="Ace of Beasts",ic=134482}
CI[19230]={n="Two of Beasts",ic=134482}
CI[19231]={n="Three of Beasts",ic=134482}
CI[19232]={n="Four of Beasts",ic=134482}
CI[19233]={n="Five of Beasts",ic=134482}
CI[19234]={n="Six of Beasts",ic=134482}
CI[19235]={n="Seven of Beasts",ic=134482}
CI[19236]={n="Eight of Beasts",ic=134482}
CI[19258]={n="Ace of Warlords",ic=134497}
CI[19259]={n="Two of Warlords",ic=134497}
CI[19260]={n="Three of Warlords",ic=134497}
CI[19261]={n="Four of Warlords",ic=134497}
CI[19262]={n="Five of Warlords",ic=134497}
CI[19263]={n="Six of Warlords",ic=134497}
CI[19264]={n="Seven of Warlords",ic=134497}
CI[19265]={n="Eight of Warlords",ic=134497}
CI[19268]={n="Ace of Elementals",ic=134486}
CI[19269]={n="Two of Elementals",ic=134486}
CI[19270]={n="Three of Elementals",ic=134486}
CI[19271]={n="Four of Elementals",ic=134486}
CI[19272]={n="Five of Elementals",ic=134486}
CI[19273]={n="Six of Elementals",ic=134486}
CI[19274]={n="Seven of Elementals",ic=134486}
CI[19275]={n="Eight of Elementals",ic=134486}
CI[19276]={n="Ace of Portals",ic=134492}
CI[19278]={n="Two of Portals",ic=134492}
CI[19279]={n="Three of Portals",ic=134492}
CI[19280]={n="Four of Portals",ic=134492}
CI[19281]={n="Five of Portals",ic=134492}
CI[19282]={n="Six of Portals",ic=134492}
CI[19283]={n="Seven of Portals",ic=134492}
CI[19284]={n="Eight of Portals",ic=134492}
CI[19807]={n="Speckled Tastyfish",ic=133907}
CI[19901]={ic=135345}
CI[20404]={n="Encrypted Twilight Text",ic=134332}
CI[20518]={n="Scroll: Create Crest of Beckoning",ic=134938}
CI[20520]={n="Dark Rune",ic=136192}
CI[20526]={n="Scroll: Create Crest of Beckoning",ic=134938}
CI[20527]={n="Scroll: Create Crest of Beckoning",ic=134938}
CI[20528]={n="Scroll: Create Crest of Beckoning",ic=134938}
CI[20531]={n="Scroll: Create Signet of Beckoning",ic=134937}
CI[20532]={n="Scroll: Create Signet of Beckoning",ic=134937}
CI[20533]={n="Scroll: Create Signet of Beckoning",ic=134937}
CI[20535]={n="Scroll: Create Signet of Beckoning",ic=134937}
CI[20540]={n="Scroll: Create Scepter of Beckoning",ic=134943}
CI[20542]={n="Scroll: Create Scepter of Beckoning",ic=134943}
CI[20543]={n="Scroll: Create Scepter of Beckoning",ic=134943}
CI[20544]={n="Scroll: Create Scepter of Beckoning",ic=134943}
CI[20558]={n="Warsong Gulch Mark of Honor",ic=134420,token=true,short="WSG"}
CI[20559]={n="Arathi Basin Mark of Honor",ic=133282,token=true,short="AB"}
CI[20560]={n="Alterac Valley Mark of Honor",ic=133308,token=true,short="AV"}
CI[21960]={n="Handmade Woodcraft",ic=134227}
CI[22117]={n="Pledge of Loyalty: Stormwind",ic=134330}
CI[22119]={n="Pledge of Loyalty: Ironforge",ic=134329}
CI[22120]={n="Pledge of Loyalty: Darnassus",ic=134332}
CI[22121]={n="Pledge of Loyalty: Undercity",ic=134331}
CI[22122]={n="Pledge of Loyalty: Thunder Bluff",ic=134327}
CI[22123]={n="Pledge of Loyalty: Orgrimmar",ic=134331}
CI[22131]={n="Stormwind Gift Collection",ic=134142}
CI[22132]={n="Ironforge Gift Collection",ic=134140}
CI[22133]={n="Darnassus Gift Collection",ic=134141}
CI[22134]={n="Undercity Gift Collection",ic=134143}
CI[22135]={n="Thunder Bluff Gift Collection",ic=134144}
CI[22136]={n="Orgrimmar Gift Collection",ic=134140}
CI[22140]={n="Sentinel's Card",ic=135454}
CI[22141]={n="Ironforge Guard's Card",ic=135454}
CI[22142]={n="Grunt's Card",ic=135454}
CI[22143]={n="Stormwind Guard's Card",ic=135454}
CI[22144]={n="Bluffwatcher's Card",ic=135454}
CI[22145]={n="Guardian's Moldy Card",ic=135454}
CI[22173]={n="Dwarven Homebrew",ic=132797}
CI[22174]={n="Romantic Poem",ic=134939}
CI[22175]={n="Freshly Baked Pie",ic=133952}
CI[22176]={n="Homemade Bread",ic=133989}
CI[22177]={n="Freshly Picked Flowers",ic=133940}
CI[22283]={n="Sack of Homemade Bread",ic=133641}
CI[22284]={n="Bundle of Cards",ic=133459}
CI[22285]={n="Stormwind Pledge Collection",ic=133457}
CI[22286]={n="Ironforge Pledge Collection",ic=133458}
CI[22287]={n="Parcel of Cards",ic=133462}
CI[22288]={n="Case of Homebrew",ic=132764}
CI[22289]={n="Stack of Cards",ic=133465}
CI[22290]={n="Darnassus Pledge Collection",ic=133460}
CI[22291]={n="Box of Woodcrafts",ic=132761}
CI[22292]={n="Box of Fresh Pies",ic=132761}
CI[22293]={n="Package of Cards",ic=133467}
CI[22294]={n="Orgrimmar Pledge Collection",ic=133461}
CI[22295]={n="Satchel of Cards",ic=133652}
CI[22296]={n="Basket of Flowers",ic=133938}
CI[22297]={n="Thunder Bluff Pledge Collection",ic=133468}
CI[22298]={n="Book of Romantic Poems",ic=133741}
CI[22299]={n="Sheaf of Cards",ic=133472}
CI[22300]={n="Undercity Pledge Collection",ic=133473}
CI[216483]={ic=133057}
CI[226404]={n="Tarnished Undermine Real",ic=133799,token=true,short="Real"}
CI[254432]={n="Carved Centaur Totem",ic=442743}
CI[263439]={n="Deadwood Tribal Beads",ic=237185,token=true}
CI[272453]={n="Premier Magus Footwraps",ic=132539}
CI[272455]={n="Premier Magus Gloves",ic=132940}
CI[272457]={n="Premier Magus Hood",ic=133074}
CI[272458]={n="Premier Magus Pants",ic=134591}
CI[272459]={n="Premier Magus Robes",ic=132669}
CI[272462]={n="Premier Dragonhide Boots",ic=132542}
CI[272464]={n="Premier Kodohide Gauntlets",ic=132959}
CI[272467]={n="Premier Shadowhide Vices",ic=132949}
CI[272469]={n="Premier Dragonhide Spaulders",ic=135038}
CI[272470]={n="Premier Dragonhide Trousers",ic=134586}
CI[272471]={n="Premier Dragonhide Helm",ic=133077}
CI[272472]={n="Premier Dragonhide Breastplate",ic=132722}
CI[272473]={n="Premier Shadowhide Hauberk",ic=132720}
CI[272474]={n="Premier Shadowhide Headguard",ic=133077}
CI[272475]={n="Premier Shadowhide Mantle",ic=135045}
CI[272476]={n="Premier Shadowhide Leggings",ic=134588}
CI[272477]={n="Premier Mortarplate Boots",ic=132590}
CI[272478]={n="Premier Mortarplate Gloves",ic=132960}
CI[272479]={n="Premier Mortarplate Armor",ic=132751}
CI[272480]={n="Premier Mortarplate Headguard",ic=133077}
CI[272481]={n="Premier Mortarplate Legguards",ic=134586}
CI[272484]={n="Premier Mail Walkers",ic=132541}
CI[272485]={n="Premier Linked Grips",ic=132945}
CI[272486]={n="Premier Mail Helm",ic=133077}
CI[272487]={n="Premier Mail Chestpiece",ic=132638}
CI[272488]={n="Premier Linked Leggings",ic=134589}
CI[272489]={n="Premier Linked Shoulders",ic=135035}
CI[272490]={n="Premier Chain Breastplate",ic=132626}
CI[272491]={ic=133071}
CI[272492]={n="Premier Chain Leggings",ic=134583}
CI[272495]={n="Premier Chain Gauntlets",ic=132951}
CI[272496]={n="Premier Chain Boots",ic=132539}
CI[272548]={n="Premier Felweave Robe",ic=132716}
CI[272549]={n="Premier Felweave Shoulders",ic=135032}
CI[272552]={n="Premier Felweave Boots",ic=132539}
CI[272553]={n="Premier Felweave Gloves",ic=132953}
CI[272562]={n="Premier Satin Cowl",ic=133119}
CI[272563]={n="Premier Satin Trousers",ic=134591}
CI[272564]={n="Premier Satin Vestments",ic=132716}
CI[272565]={n="Premier Satin Shoulderpads",ic=135032}
CI[272568]={n="Premier Satin Boots",ic=132539}
CI[272569]={n="Premier Satin Gloves",ic=132951}
CI[272606]={n="Premier Kodohide Treads",ic=132542}
CI[272608]={n="Premier Shadowhide Walkers",ic=132539}
CI[272609]={n="Premier Linked Greaves",ic=132541}
CI[272611]={n="Premier Silken Walkers",ic=132539}
CI[272614]={n="Premier Dragonhide Grips",ic=132959}
CI[272617]={n="Premier Mail Vices",ic=132945}
CI[272619]={n="Premier Silken Handwraps",ic=132951}
CI[272625]={n="Premier Linked Hauberk",ic=132638}
CI[272626]={n="Premier Kodohide Chestpiece",ic=132722}
CI[272627]={n="Premier Kodohide Leggings",ic=134586}
CI[272630]={n="Premier Felweave Legguards",ic=134586}
CI[272634]={n="Premier Silken Tunic",ic=132716}
CI[272636]={n="Premier Mail Legguards",ic=134589}
CI[272637]={n="Premier Mortarplate Shoulders",ic=135042}
CI[272640]={n="Premier Chain Shoulders",ic=135032}
CI[272641]={n="Premier Kodohide Headguard",ic=133077}
CI[272642]={n="Premier Kodohide Shoulders",ic=135038}
CI[272643]={n="Premier Felweave Cowl",ic=133076}
CI[272647]={n="Premier Linked Headguard",ic=133077}
CI[272648]={n="Premier Mail Pauldrons",ic=135035}
CI[272649]={n="Premier Silken Hood",ic=133119}
CI[272650]={n="Premier Silken Mantle",ic=135032}
CI[272656]={n="Premier Lunarhide Leggings",ic=134586}
CI[272657]={n="Premier Dreadweave Legguards",ic=134586}
CI[272663]={n="Premier Silken Legguards",ic=134591}
CI[272669]={n="Premier Lunarhide Headguard",ic=133077}
CI[272670]={n="Premier Lunarhide Shoulders",ic=135038}
CI[272671]={n="Premier Dreadweave Cowl",ic=133076}
CI[272677]={n="Premier Mooncloth Hood",ic=133119}
CI[272678]={n="Premier Mooncloth Mantle",ic=135032}
CI[272680]={n="Premier Magus Mantle",ic=135033}
CI[272701]={n="Premier Silk Boots",ic=132539}
CI[272703]={n="Premier Silk Gloves",ic=132951}
CI[272704]={n="Premier Leather Boots",ic=132539}
CI[272705]={n="Premier Beasthide Footwraps",ic=132541}
CI[272708]={n="Premier Leather Gauntlets",ic=132949}
CI[272709]={n="Premier Beasthide Gloves",ic=132960}
CI[272713]={n="Premier Chainmail Boots",ic=132541}
CI[272715]={n="Premier Chainmail Gauntlets",ic=132944}
CI[272716]={n="Premier Plate Boots",ic=132590}
CI[272717]={n="Premier Plate Gauntlets",ic=132957}
CI[272718]={n="Premier Chevalier Sabatons",ic=132584}
CI[272719]={n="Premier Chevalier Gauntlets",ic=132963}
CI[272722]={n="Premier Silk Raiment",ic=132670}
CI[272723]={n="Premier Silk Leggings",ic=134588}
CI[272724]={n="Premier Silk Spaulders",ic=135033}
CI[272725]={n="Premier Silk Crown",ic=133126}
CI[272726]={n="Premier Leather Armor",ic=132722}
CI[272727]={n="Premier Leather Veil",ic=133144}
CI[272728]={n="Premier Leather Legguards",ic=134591}
CI[272729]={n="Premier Leather Spaulders",ic=135056}
CI[272730]={n="Premier Beasthide Tunic",ic=132725}
CI[272731]={n="Premier Beasthide Leggings",ic=134586}
CI[272732]={n="Premier Beasthide Epaulets",ic=135054}
CI[272733]={n="Premier Beasthide Shroud",ic=133143}
CI[272734]={n="Premier Chainmail Hauberk",ic=132628}
CI[272735]={n="Premier Chainmail Leggings",ic=134590}
CI[272736]={n="Premier Chainmail Pauldrons",ic=135049}
CI[272737]={n="Premier Chainmail Helmet",ic=133123}
CI[272738]={n="Premier Plate Helm",ic=133073}
CI[272739]={n="Premier Plate Chestguard",ic=132751}
CI[272740]={n="Premier Plate Leggings",ic=134584}
CI[272741]={n="Premier Plate Pauldrons",ic=135051}
CI[272742]={n="Premier Chevalier Breastplate",ic=132738}
CI[272743]={n="Premier Chevalier Headguard",ic=133073}
CI[272744]={n="Premier Chevalier Leggings",ic=134586}
CI[272745]={n="Premier Chevalier Shoulders",ic=135059}
CI[272794]={n="Premier Dreadweave Boots",ic=132536}
CI[272796]={n="Premier Dreadweave Gloves",ic=132953}
CI[272800]={n="Premier Dreadweave Robe",ic=132666}
CI[272801]={n="Premier Dreadweave Mantle",ic=135054}
CI[272810]={n="Premier Voidcloth Boots",ic=132541}
CI[272812]={n="Premier Voidcloth Gloves",ic=132964}
CI[272814]={n="Premier Voidcloth Diadem",ic=133126}
CI[272815]={n="Premier Voidcloth Leggings",ic=134586}
CI[272816]={n="Premier Voidcloth Robes",ic=132652}
CI[272817]={n="Premier Voidcloth Amice",ic=135033}
CI[272852]={n="Premier Luminous Breastplate",ic=132738}
CI[272853]={n="Premier Luminous Leggings",ic=134586}
CI[272854]={n="Premier Luminous Headguard",ic=133073}
CI[272855]={n="Premier Luminous Shoulders",ic=135059}
CI[273355]={n="Premier Ringmail Walkers",ic=132541}
CI[273356]={n="Premier Ringmail Helm",ic=133077}
CI[273357]={n="Premier Ringmail Chestpiece",ic=132638}
CI[273358]={n="Premier Ringmail Vices",ic=132945}
CI[273359]={n="Premier Ringmail Legguards",ic=134589}
CI[273360]={n="Premier Ringmail Pauldrons",ic=135035}
CI[273363]={n="Premier Luminous Gauntlets",ic=132963}
CI[273365]={n="Premier Luminous Sabatons",ic=132584}
CI[273368]={n="Premier Lunarhide Gloves",ic=132960}
CI[273370]={n="Premier Lunarhide Footwraps",ic=132541}
CI[273371]={n="Premier Lunarhide Tunic",ic=132725}
CI[273373]={n="Premier Dreamhide Leggings",ic=134586}
CI[273374]={n="Premier Dreamhide Headguard",ic=133077}
CI[273375]={n="Premier Dreamhide Shoulders",ic=135038}
CI[273377]={n="Premier Dreamhide Gloves",ic=132960}
CI[273379]={n="Premier Dreamhide Footwraps",ic=132541}
CI[273380]={n="Premier Dreamhide Tunic",ic=132725}
CI[273382]={n="Premier Wyrmhide Gauntlets",ic=132959}
CI[273383]={n="Premier Wyrmhide Treads",ic=132542}
CI[273384]={n="Premier Wyrmhide Chestpiece",ic=132722}
CI[273385]={n="Premier Wyrmhide Leggings",ic=134586}
CI[273386]={n="Premier Wyrmhide Headguard",ic=133077}
CI[273387]={n="Premier Wyrmhide Shoulders",ic=135038}
CI[273443]={n="Premier Mooncloth Boots",ic=132541}
CI[273445]={n="Premier Mooncloth Gloves",ic=132964}
CI[273447]={n="Premier Mooncloth Leggings",ic=134586}
CI[273448]={n="Premier Mooncloth Robes",ic=132652}
CI[274026]={n="Extravagant Extravaganza Coin",ic=133799}
CI[274030]={n="Malleable Essence of Nature",ic=132119}
CI[274176]={n="Premier Scalemail Walkers",ic=132541}
CI[274177]={n="Premier Flatmail Grips",ic=132945}
CI[274178]={n="Premier Scalemail Helm",ic=133077}
CI[274179]={n="Premier Scalemail Chestpiece",ic=132638}
CI[274180]={n="Premier Flatmail Leggings",ic=134589}
CI[274181]={n="Premier Flatmail Shoulders",ic=135035}
CI[274192]={n="Premier Flatmail Greaves",ic=132541}
CI[274193]={n="Premier Scalemail Vices",ic=132945}
CI[274194]={n="Premier Flatmail Hauberk",ic=132638}
CI[274195]={n="Premier Scalemail Legguards",ic=134589}
CI[274196]={n="Premier Flatmail Headguard",ic=133077}
CI[274197]={n="Premier Scalemail Pauldrons",ic=135035}
CI[274217]={n="Premier Linkmail Walkers",ic=132541}
CI[274218]={n="Premier Linkmail Helm",ic=133077}
CI[274219]={n="Premier Linkmail Chestpiece",ic=132638}
CI[274220]={n="Premier Linkmail Vices",ic=132945}
CI[274221]={n="Premier Linkmail Legguards",ic=134589}
CI[274222]={n="Premier Linkmail Pauldrons",ic=135035}
CI[274226]={n="Premier Scaled Sabatons",ic=132584}
CI[274227]={n="Premier Scaled Gauntlets",ic=132963}
CI[274230]={n="Premier Scaled Breastplate",ic=132738}
CI[274231]={n="Premier Scaled Headguard",ic=133073}
CI[274232]={n="Premier Scaled Leggings",ic=134586}
CI[274233]={n="Premier Scaled Shoulders",ic=135059}
CI[274244]={n="Premier Lamellar Breastplate",ic=132738}
CI[274245]={n="Premier Lamellar Leggings",ic=134586}
CI[274246]={n="Premier Lamellar Headguard",ic=133073}
CI[274247]={n="Premier Lamellar Shoulders",ic=135059}
CI[274256]={n="Premier Lamellar Gauntlets",ic=132963}
CI[274258]={n="Premier Lamellar Sabatons",ic=132584}
CI[274895]={n="Darkspear Islands Mark of Honor",ic=237427,token=true,short="DI"}
CI[275229]={n="Premier Emboldened Shoulder Seal",ic=135056}
CI[275238]={n="Premier Emboldened Chest Seal",ic=132691}
CI[275239]={n="Premier Emboldened Hands Seal",ic=133832}
CI[275241]={n="Premier Emboldened Head Seal",ic=133143}
CI[275242]={n="Premier Emboldened Legs Seal",ic=134692}
CI[275243]={n="Premier Emboldened Feet Seal",ic=359726}
CI[276561]={n="Black Tome",ic=133736}
CI[279276]={n="Mathystral Amulet Fragment",ic=441146}
CI[279450]={n="Fractured Insignia",ic=133599}
CI[279537]={ic=2459413}
R[25]=12226
R[40]=6325
R[100]=5640
R[140]=5483
R[150]=253665
R[200]=728
R[240]=2889
R[250]=6892
R[300]=6272
R[400]=2697
R[440]=5486
R[500]=5772
R[550]=5786
R[600]=5787
R[625]=249885
R[650]=5788
R[800]=2699
R[900]=6054
R[950]=276929
R[1000]=6377
R[1100]=6401
R[1125]=251365
R[1200]=6330
R[1250]=276928
R[1375]=264203
R[1500]=6055
R[1600]=2701
R[1625]=250381
R[1800]=3735
R[1875]=250376
R[2000]=5643
R[2125]=251355
R[2200]=6369
R[2375]=250367
R[2500]=11101
R[2750]=251370
R[2800]=7451
R[3000]=10311
R[3125]=249887
R[3250]=249476
R[3375]=250978
R[3500]=249479
R[3625]=264206
R[4000]=10314
R[4125]=250383
R[4375]=250377
R[4400]=6047
R[4500]=10321
R[4625]=252834
R[4750]=254036
R[4875]=250369
R[5000]=6039
R[5125]=254062
R[5250]=249493
R[5375]=254080
R[5500]=249506
R[5625]=251433
R[5800]=11223
R[5875]=252860
R[6000]=22307
R[6125]=250997
R[6200]=289560
R[6250]=249890
R[6625]=250995
R[6875]=249537
R[7000]=250373
R[7125]=250372
R[7250]=250987
R[7500]=249525
R[10000]=9301
R[12000]=13477
R[13000]=13478
R[16000]=13940
R[25124]=20751
R[100000]=276976
R[1213622]=233998
R[1213626]=233999
R[1248640]=249533

--[[ TOXIQLOOT – Fraktionszugang von Rezept-Händlern/-Lehrern (konservativ).
  A/H nur, wenn die uiMapID des NPC (NpcNames_RecipeSources.lua, Tradebook MIT) eine Hauptstadt
  oder Startzone ist: Allianz 1453/1455/1457/1429/1426/1438, Horde 1454/1456/1458/1411/1412/1420.
  B nur, wo Tradebook RankTrainers ausdrücklich "both factions" sagt.
  Nur NPC-IDs mit Händler-/Lehrerrolle (v/u/ts/t) aus RecipeSourceDetails_v1.lua; keine Mobs.
  Neutrale oder unbekannte Zonen: KEIN Eintrag (= unbekannt). Keine ForeverDB.
  tools/build_faction_tags_2026_11_22.py
]]
local _, ns = ...
ns.NpcFaction = ns.NpcFaction or {}
local N = {}
ns.NpcFaction.byNpc = N
ns.NpcFaction.attribution = { credit = "Tradebook (Decoupled Lane Studio)", licence = "MIT" }

N[66]="A" -- Tharynn Bouden; m=1429 Elwynn
N[223]="H" -- Dan Golthas; m=1458 Undercity
N[340]="A" -- Kendor Kabonka; m=1453 Stormwind
N[514]="A" -- Smith Argus; m=1429 Elwynn
N[957]="A" -- Dane Lindgren; m=1453 Stormwind
N[1103]="A" -- Eldrin; m=1429 Elwynn
N[1215]="A" -- Alchemist Mallory; m=1429 Elwynn
N[1241]="A" -- Tognus Flintfire; m=1426 Dun Morogh
N[1300]="A" -- Lawrence Schneider; m=1453 Stormwind
N[1304]="A" -- Darian Singh; m=1453 Stormwind
N[1313]="A" -- Maria Lumere; m=1453 Stormwind
N[1318]="A" -- Jessara Cordell; m=1453 Stormwind
N[1347]="A" -- Alexandra Bolero; m=1453 Stormwind
N[1383]="H" -- Snarl; m=1454 Orgrimmar
N[1430]="A" -- Tomas; m=1429 Elwynn
N[1466]="A" -- Gretta Finespindle; m=1455 Ironforge
N[1632]="A" -- Adele Fielder; m=1429 Elwynn
N[1699]="A" -- Gremlock Pilsnor; m=1426 Dun Morogh
N[1703]="A" -- Uthrar Threx; m=1455 Ironforge
N[2118]="H" -- Abigail Shiel; m=1420 Tirisfal
N[2132]="H" -- Carolai Anise; m=1420 Tirisfal
N[2326]="A" -- Thamner Pol; m=1426 Dun Morogh
N[2327]="A" -- Shaina Fuller; m=1453 Stormwind
N[2329]="A" -- Michelle Belle; m=1429 Elwynn
N[2798]="H" -- Pand Stonebinder; m=1456 Thunder Bluff
N[2836]="B" -- Brikk Keencraft; Tradebook RankTrainers: both factions
N[2855]="H" -- Snang; m=1454 Orgrimmar
N[2857]="H" -- Thund; m=1454 Orgrimmar
N[2998]="H" -- Karn Stonehoof; m=1456 Thunder Bluff
N[3004]="H" -- Tepa; m=1456 Thunder Bluff
N[3005]="H" -- Mahu; m=1456 Thunder Bluff
N[3007]="H" -- Una; m=1456 Thunder Bluff
N[3008]="H" -- Mak; m=1456 Thunder Bluff
N[3009]="H" -- Bena Winterhoof; m=1456 Thunder Bluff
N[3012]="H" -- Nata Dawnstrider; m=1456 Thunder Bluff
N[3026]="H" -- Aska Mistrunner; m=1456 Thunder Bluff
N[3027]="H" -- Naal Mistrunner; m=1456 Thunder Bluff
N[3029]="H" -- Sewa Mistrunner; m=1456 Thunder Bluff
N[3069]="H" -- Chaw Stronghide; m=1412 Mulgore
N[3081]="H" -- Wunna Darkmane; m=1412 Mulgore
N[3333]="H" -- Shankys; m=1454 Orgrimmar
N[3335]="H" -- Hagrus; m=1454 Orgrimmar
N[3345]="H" -- Godan; m=1454 Orgrimmar
N[3346]="H" -- Kithas; m=1454 Orgrimmar
N[3347]="H" -- Yelmak; m=1454 Orgrimmar
N[3348]="H" -- Kor'geld; m=1454 Orgrimmar
N[3355]="H" -- Saru Steelfury; m=1454 Orgrimmar
N[3356]="H" -- Sumi; m=1454 Orgrimmar
N[3357]="H" -- Makaru; m=1454 Orgrimmar
N[3363]="H" -- Magar; m=1454 Orgrimmar
N[3364]="H" -- Borya; m=1454 Orgrimmar
N[3365]="H" -- Karolek; m=1454 Orgrimmar
N[3366]="H" -- Tamar; m=1454 Orgrimmar
N[3373]="H" -- Arnok; m=1454 Orgrimmar
N[3412]="H" -- Nogg; m=1454 Orgrimmar
N[3413]="H" -- Sovik; m=1454 Orgrimmar
N[3522]="H" -- Constance Brisboise; m=1420 Tirisfal
N[3523]="H" -- Bowen Brisboise; m=1420 Tirisfal
N[3549]="H" -- Shelene Rhobart; m=1420 Tirisfal
N[3550]="H" -- Martine Tramblay; m=1420 Tirisfal
N[3603]="A" -- Cyndra Kindwhisper; m=1438 Teldrassil
N[3605]="A" -- Nadyia Maneweaver; m=1438 Teldrassil
N[3881]="H" -- Grimtak; m=1411 Durotar
N[4159]="A" -- Me'lynn; m=1457 Darnassus
N[4168]="A" -- Elynna; m=1457 Darnassus
N[4212]="A" -- Telonis; m=1457 Darnassus
N[4223]="A" -- Fyldan; m=1457 Darnassus
N[4225]="A" -- Saenorion; m=1457 Darnassus
N[4226]="A" -- Ulthir; m=1457 Darnassus
N[4228]="A" -- Vaean; m=1457 Darnassus
N[4229]="A" -- Mythrin'dir; m=1457 Darnassus
N[4254]="A" -- Geofram Bouldertoe; m=1455 Ironforge
N[4265]="A" -- Nyoma; m=1438 Teldrassil
N[4553]="H" -- Ronald Burch; m=1458 Undercity
N[4561]="H" -- Daniel Bartlett; m=1458 Undercity
N[4574]="H" -- Lizbeth Cromwell; m=1458 Undercity
N[4576]="H" -- Josef Gregorian; m=1458 Undercity
N[4577]="H" -- Millie Gregorian; m=1458 Undercity
N[4586]="H" -- Graham Van Talen; m=1458 Undercity
N[4588]="H" -- Arthur Moore; m=1458 Undercity
N[4589]="H" -- Joseph Moore; m=1458 Undercity
N[4591]="H" -- Mary Edras; m=1458 Undercity
N[4596]="H" -- James Van Brunt; m=1458 Undercity
N[4610]="H" -- Algernon; m=1458 Undercity
N[4617]="H" -- Thaddeus Webb; m=1458 Undercity
N[5128]="A" -- Bombus Finespindle; m=1455 Ironforge
N[5150]="A" -- Nissa Firestone; m=1455 Ironforge
N[5158]="A" -- Tilli Thistlefuzz; m=1455 Ironforge
N[5162]="A" -- Tansy Puddlefizz; m=1455 Ironforge
N[5175]="A" -- Gearcutter Cogspinner; m=1455 Ironforge
N[5178]="A" -- Soolie Berryfizz; m=1455 Ironforge
N[5494]="A" -- Catherine Leland; m=1453 Stormwind
N[5511]="A" -- Therum Deepforge; m=1453 Stormwind
N[5512]="A" -- Kaita Deepforge; m=1453 Stormwind
N[5564]="A" -- Simon Tanner; m=1453 Stormwind
N[5565]="A" -- Jillian Tanner; m=1453 Stormwind
N[5695]="H" -- Vance Undergloom; m=1420 Tirisfal
N[5940]="H" -- Harn Longcast; m=1412 Mulgore
N[8681]="A" -- Outfitter Eric; m=1455 Ironforge
N[10118]="A" -- Nessa Shadowsong; m=1438 Teldrassil
N[11017]="H" -- Roxxik; m=1454 Orgrimmar
N[11026]="A" -- Sprite Jumpsprocket; m=1453 Stormwind
N[11028]="A" -- Jemma Quikswitch; m=1455 Ironforge
N[11049]="H" -- Rhiannon Davis; m=1458 Undercity
N[11081]="A" -- Faldron; m=1457 Darnassus
N[11084]="H" -- Tarn; m=1456 Thunder Bluff
N[14828]="A" -- Gelvas Grimegate; m=1429 Elwynn
N[258306]="A" -- Granny Finespindle; m=1455 Ironforge
N[264078]="H" -- Sutara Plainstalker; m=1412 Mulgore
N[276067]="H" -- Angus Hammerhand; m=1420 Tirisfal
ns.NpcFaction.count = 110

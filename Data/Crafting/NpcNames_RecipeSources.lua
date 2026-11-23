--[[ TOXIQLOOT – NPC-Namen NUR für IDs aus RecipeSourceDetails_v1.lua.
  Namen (englisch, Tradebook MIT): CommunityVendors > CommunityTrainers > RankTrainers
  > RecipeVendorNames (RecipeVendors.lua) > SourceNames (SourceData.lua, LibProfessionDB MIT).
  Keine ForeverDB-Daten (GPL-3.0-Anteile, TOXIQLOOT ist GPL-2.0-only). Ohne Namen: NPC #ID.
  Quests ohne Namen (Anzeige #ID).
  m = uiMapID aus Tradebook (CommunityVendors/CommunityTrainers loc.m oder
  RecipeNpcZones areaID -> Zones.lua). Zonenname wird ingame über C_Map aufgelöst.
  f = 1 im Forever-Händlerfenster gescannt, 2 im Forever-Lehrerfenster gescannt (Tradebook-Community).
  tools/build_recipe_source_details_2026_11_22.py
]]
local _, ns = ...
ns.RecipeSourceNpcs = ns.RecipeSourceNpcs or {}
local N = {}
ns.RecipeSourceNpcs.byId = N
local Q = {}
ns.RecipeSourceNpcs.quests = Q

N[3]={n="Flesh Eater"}
N[30]={n="Forest Spider"}
N[36]={n="Harvest Golem"}
N[40]={n="Kobold Miner",m=1429}
N[43]={n="Mine Spider"}
N[46]={n="Murloc Forager"}
N[48]={n="Skeletal Warrior",m=1431}
N[60]={n="Ruklar the Trapper"}
N[61]={n="Thuros Lightfingers"}
N[66]={n="Tharynn Bouden",m=1429,f=1}
N[79]={n="Narg the Taskmaster"}
N[92]={n="Rock Elemental"}
N[95]={n="Defias Smuggler"}
N[98]={n="Riverpaw Taskmaster"}
N[100]={n="Gruff Swiftbite"}
N[114]={n="Harvest Watcher",m=1436}
N[115]={n="Harvest Reaper"}
N[121]={n="Defias Pathstalker",m=1436}
N[122]={n="Defias Highwayman",m=1436}
N[124]={n="Riverpaw Brute"}
N[125]={n="Riverpaw Overseer"}
N[193]={n="Blue Dragonspawn"}
N[202]={n="Skeletal Horror"}
N[203]={n="Skeletal Mage"}
N[205]={n="Nightbane Dark Runner"}
N[206]={n="Nightbane Vile Fang"}
N[210]={n="Bone Chewer"}
N[212]={n="Splinter Fist Warrior"}
N[223]={n="Dan Golthas",m=1458,f=2}
N[314]={n="Eliza"}
N[315]={n="Stalvan Mistmantle"}
N[334]={n="Gath'Ilzogg",m=1433}
N[335]={n="Singe"}
N[340]={n="Kendor Kabonka",m=1453,f=1}
N[345]={n="Bellygrub",m=1433}
N[397]={n="Morganth"}
N[412]={n="Stitches"}
N[422]={n="Murloc Flesheater",m=1433}
N[423]={n="Redridge Mongrel",m=1433}
N[424]={n="Redridge Poacher",m=1433}
N[426]={n="Redridge Brute"}
N[428]={n="Dire Condor",m=1433}
N[433]={n="Shadowhide Gnoll",m=1433}
N[441]={n="Black Dragon Whelp",m=1433}
N[445]={n="Redridge Alpha"}
N[449]={n="Defias Knuckleduster"}
N[450]={n="Defias Renegade Mage"}
N[452]={n="Riverpaw Bandit"}
N[453]={n="Riverpaw Mystic"}
N[454]={n="Young Goretusk"}
N[456]={n="Murloc Minor Oracle"}
N[458]={n="Murloc Hunter"}
N[480]={n="Rusty Harvest Golem"}
N[503]={n="Lord Malathrom"}
N[507]={n="Fenros"}
N[514]={n="Smith Argus",m=1429,f=2}
N[531]={n="Skeletal Fiend",m=1431}
N[534]={n="Nefaru"}
N[565]={n="Rabid Dire Wolf",m=1431}
N[579]={n="Shadowhide Assassin",m=1433}
N[589]={n="Defias Pillager",m=1436}
N[590]={n="Defias Looter"}
N[597]={n="Bloodscalp Berserker"}
N[598]={n="Defias Miner"}
N[603]={n="Grimtooth"}
N[622]={n="Goblin Engineer"}
N[634]={n="Defias Overseer"}
N[636]={n="Defias Blackguard"}
N[639]={n="Edwin VanCleef"}
N[641]={n="Goblin Woodcarver"}
N[642]={n="Sneed's Shredder"}
N[643]={n="Sneed"}
N[644]={n="Rhahk'Zor"}
N[645]={n="Cookie"}
N[646]={n="Mr. Smite"}
N[647]={n="Captain Greenskin"}
N[657]={n="Defias Pirate"}
N[660]={n="Bloodscalp Witch Doctor"}
N[667]={n="Skullsplitter Warrior"}
N[669]={n="Skullsplitter Hunter"}
N[670]={n="Skullsplitter Witch Doctor"}
N[671]={n="Bloodscalp Headhunter"}
N[672]={n="Skullsplitter Spiritchaser"}
N[674]={n="Venture Co. Strip Miner"}
N[675]={n="Venture Co. Foreman"}
N[676]={n="Venture Co. Surveyor"}
N[678]={n="Mosh'Ogg Mauler",m=1434}
N[696]={n="Skullsplitter Axe Thrower"}
N[701]={n="Bloodscalp Mystic",m=1434}
N[734]={n="Corporal Bluth",m=1434,f=1}
N[752]={n="Marsh Oracle",m=1435}
N[759]={n="Lost One Hunter",m=1435}
N[760]={n="Lost One Muckdweller",m=1435}
N[764]={n="Swampwalker"}
N[765]={n="Swampwalker Elder"}
N[766]={n="Tangled Horror"}
N[777]={n="Amy Davenport",m=1433,f=1}
N[843]={n="Gina MacGregor",m=1436,f=1}
N[863]={n="Stonard Hunter"}
N[864]={n="Stonard Orc"}
N[865]={n="Stonard Wayfinder"}
N[868]={n="Stonard Shaman"}
N[873]={n="Saltscale Oracle",m=1434}
N[910]={n="Defias Enchanter",m=1431}
N[937]={n="Kurzen Jungle Fighter",m=1434}
N[938]={n="Kurzen Commando"}
N[950]={n="Swamp Talker"}
N[957]={n="Dane Lindgren",m=1453,f=2}
N[989]={n="Banalash"}
N[1018]={n="Highland Razormaw",m=1437}
N[1020]={n="Mottled Raptor",m=1437}
N[1025]={n="Bluegill Puddlejumper",m=1437}
N[1032]={n="Black Ooze",m=1437}
N[1045]={n="Red Dragonspawn"}
N[1051]={n="Dark Iron Dwarf"}
N[1052]={n="Dark Iron Saboteur",m=1437}
N[1053]={n="Dark Iron Tunneler"}
N[1054]={n="Dark Iron Demolitionist",m=1437}
N[1060]={n="Mogh the Undying"}
N[1063]={n="Jade"}
N[1081]={n="Mire Lord"}
N[1094]={n="Venture Co. Miner",m=1434}
N[1103]={n="Eldrin",m=1429,f=2}
N[1106]={n="Lost One Cook",m=1435}
N[1146]={n="Vharr"}
N[1148]={n="Nerrist",m=1434,f=1}
N[1149]={n="Uthok"}
N[1152]={n="Snapjaw Crocolisk",m=1434}
N[1160]={n="Captain Halyndor"}
N[1186]={n="Elder Black Bear",m=1432}
N[1200]={n="Morbent Fel"}
N[1215]={n="Alchemist Mallory",m=1429,f=2}
N[1216]={n="Shore Crawler",m=1436}
N[1241]={n="Tognus Flintfire",m=1426,f=2}
N[1250]={n="Drake Lindgren"}
N[1300]={n="Lawrence Schneider",m=1453,f=2}
N[1304]={n="Darian Singh",m=1453,f=1}
N[1313]={n="Maria Lumere",m=1453,f=1}
N[1317]={n="Lucan Cordell"}
N[1318]={n="Jessara Cordell",m=1453,f=1}
N[1346]={n="Georgio Bolero"}
N[1347]={n="Alexandra Bolero",m=1453,f=1}
N[1355]={n="Cook Ghilm"}
N[1364]={n="Balgaras the Foul"}
N[1380]={n="Saean"}
N[1382]={n="Mudduk"}
N[1383]={n="Snarl",m=1454,f=2}
N[1385]={n="Brawn"}
N[1386]={n="Rogvar"}
N[1388]={n="Vagash",m=1426}
N[1397]={n="Frostmane Seer",m=1426}
N[1410]={n="Firewing Bloodwarder"}
N[1430]={n="Tomas",m=1429,f=2}
N[1454]={n="Jennabink Powerseam"}
N[1465]={n="Drac Roughcut"}
N[1466]={n="Gretta Finespindle",m=1455,f=2}
N[1470]={n="Ghak Healtouch"}
N[1471]={n="Jannos Ironwill"}
N[1474]={n="Rann Flamespinner"}
N[1492]={n="Gorlash"}
N[1494]={n="Negolash"}
N[1537]={n="Scarlet Zealot",m=1420}
N[1632]={n="Adele Fielder",m=1429,f=2}
N[1663]={n="Dextren Ward"}
N[1666]={n="Kam Deepfury"}
N[1669]={n="Defias Profiteer",m=1436,f=1}
N[1672]={n="Lohgan Eva",m=1431,f=1}
N[1676]={n="Finbus Geargrind"}
N[1681]={n="Brock Stoneseeker"}
N[1684]={n="Khara Deepwater"}
N[1685]={n="Xandar Goodbeard"}
N[1696]={n="Targorr the Dread"}
N[1699]={n="Gremlock Pilsnor",m=1426,f=2}
N[1701]={n="Dank Drizzlecut"}
N[1702]={n="Bronk Guzzlegear"}
N[1703]={n="Uthrar Threx",m=1455,f=2}
N[1706]={n="Defias Prisoner"}
N[1707]={n="Defias Captive"}
N[1708]={n="Defias Inmate"}
N[1711]={n="Defias Convict"}
N[1715]={n="Defias Insurgent"}
N[1716]={n="Bazil Thredd"}
N[1717]={n="Hamhock"}
N[1720]={n="Bruegal Ironknuckle"}
N[1732]={n="Defias Squallshaper"}
N[1763]={n="Gilnid"}
N[1768]={n="Vile Fin Tidehunter",m=1421}
N[1783]={n="Skeletal Flayer"}
N[1784]={n="Skeletal Sorcerer",m=1422}
N[1785]={n="Skeletal Terror",m=1422}
N[1788]={n="Skeletal Warlord"}
N[1789]={n="Skeletal Acolyte"}
N[1791]={n="Slavering Ghoul"}
N[1793]={n="Rotting Ghoul"}
N[1795]={n="Searing Ghoul",m=1422}
N[1796]={n="Freezing Ghoul"}
N[1800]={n="Cold Wraith"}
N[1801]={n="Blood Wraith"}
N[1802]={n="Hungering Wraith"}
N[1804]={n="Wailing Death"}
N[1805]={n="Flesh Golem"}
N[1808]={n="Devouring Ooze"}
N[1812]={n="Rotting Behemoth"}
N[1813]={n="Decaying Horror"}
N[1836]={n="Scarlet Cavalier"}
N[1844]={n="Foreman Marcrid"}
N[1853]={n="Darkmaster Gandling"}
N[1885]={n="Scarlet Smith"}
N[1907]={n="Naga Explorer",m=1434}
N[2009]={n="Gnarlpine Shaman",m=1438}
N[2070]={n="Moonstalker Runt",m=1439}
N[2089]={n="Giant Wetlands Crocolisk",m=1437}
N[2118]={n="Abigail Shiel",m=1420,f=1}
N[2132]={n="Carolai Anise",m=1420,f=2}
N[2174]={n="Coastal Frenzy",m=1439}
N[2190]={n="Wild Grell",m=1439}
N[2242]={n="Syndicate Spy"}
N[2243]={n="Syndicate Sentry",m=1416}
N[2246]={n="Syndicate Assassin"}
N[2252]={n="Crushridge Ogre",m=1416}
N[2261]={n="Syndicate Watchman",m=1424}
N[2264]={n="Hillsbrad Tailor"}
N[2283]={n="Ravenclaw Regent"}
N[2284]={n="Captured Farmer"}
N[2287]={n="Crushridge Warmonger",m=1416}
N[2326]={n="Thamner Pol",m=1426,f=2}
N[2327]={n="Shaina Fuller",m=1453,f=2}
N[2329]={n="Michelle Belle",m=1429,f=2}
N[2337]={n="Dark Strand Voidcaller"}
N[2360]={n="Hillsbrad Farmhand",m=1424}
N[2374]={n="Torn Fin Muckdweller",m=1424}
N[2375]={n="Torn Fin Coastrunner"}
N[2376]={n="Torn Fin Oracle",m=1424}
N[2377]={n="Torn Fin Tidehunter"}
N[2380]={n="Nandar Branson"}
N[2381]={n="Micha Yance"}
N[2383]={n="Lindea Rabonne"}
N[2391]={n="Serge Hinott"}
N[2393]={n="Christoph Jeffcoat",m=1424,f=1}
N[2394]={n="Mallen Swain",m=1424,f=1}
N[2397]={n="Derak Nightfall",m=1424,f=1}
N[2399]={n="Daryl Stack"}
N[2408]={n="Snapjaw",m=1416}
N[2434]={n="Shadowy Assassin"}
N[2480]={n="Bro'kin"}
N[2481]={n="Bliztik"}
N[2482]={n="Zarena Cromwind"}
N[2483]={n="Jaquilina Dramet",m=1434,f=1}
N[2552]={n="Witherbark Troll",m=1417}
N[2556]={n="Witherbark Headhunter"}
N[2557]={n="Witherbark Shadow Hunter"}
N[2558]={n="Witherbark Berserker"}
N[2567]={n="Boulderfist Magus",m=1417}
N[2570]={n="Boulderfist Shaman",m=1417}
N[2586]={n="Syndicate Highwayman",m=1417}
N[2589]={n="Syndicate Mercenary",m=1417}
N[2596]={n="Daggerspine Sorceress",m=1417}
N[2606]={n="Nimar the Slayer"}
N[2627]={n="Grarnik Goodstitch",m=1434,f=2}
N[2636]={n="Blackwater Deckhand"}
N[2642]={n="Vilebranch Shadowcaster"}
N[2644]={n="Vilebranch Hideskinner",m=1425}
N[2653]={n="Witherbark Sadist",m=1425}
N[2656]={n="Jade Ooze",m=1425}
N[2663]={n="Narkk"}
N[2664]={n="Kelsey Yance",m=1434,f=1}
N[2668]={n="Danielle Zipstitch"}
N[2669]={n="Sheri Zipstitch"}
N[2670]={n="Xizk Goodstitch",m=1434,f=1}
N[2672]={n="Cowardly Crosby"}
N[2679]={n="Wenna Silkbeard"}
N[2682]={n="Fradd Swiftgear"}
N[2684]={n="Rizz Loosebolt"}
N[2685]={n="Mazk Snipeshot",m=1434,f=1}
N[2687]={n="Gnaz Blunderflame"}
N[2688]={n="Ruppo Zipcoil"}
N[2697]={n="Clyde Ranthal"}
N[2698]={n="George Candarte",m=1424,f=1}
N[2699]={n="Rikqiz"}
N[2720]={n="Dustbelcher Ogre Mage",m=1418}
N[2726]={n="Scorched Guardian"}
N[2739]={n="Shadowforge Tunneler",m=1418}
N[2748]={n="Archaedas"}
N[2798]={n="Pand Stonebinder",m=1456,f=2}
N[2803]={n="Malygen"}
N[2805]={n="Deneb Walker"}
N[2806]={n="Bale"}
N[2810]={n="Hammon Karwn",m=1417,f=1}
N[2812]={n="Drovnar Strongbrew"}
N[2814]={n="Narj Deepslice"}
N[2816]={n="Androd Fadran"}
N[2818]={n="Slagg"}
N[2819]={n="Tunkk",m=1417,f=1}
N[2821]={n="Keena",m=1417,f=1}
N[2836]={n="Brikk Keencraft"}
N[2837]={n="Jaxin Chong"}
N[2838]={n="Crazk Sparks"}
N[2843]={n="Jutak"}
N[2846]={n="Blixrez Goodstitch"}
N[2848]={n="Glyx Brewright"}
N[2855]={n="Snang",m=1454,f=2}
N[2857]={n="Thund",m=1454,f=2}
N[2893]={n="Stonevault Bonesnapper",m=1418}
N[2894]={n="Stonevault Shaman",m=1418}
N[2906]={n="Dustbelcher Warrior",m=1418}
N[2907]={n="Dustbelcher Mystic",m=1418}
N[2998]={n="Karn Stonehoof",m=1456,f=2}
N[3001]={n="Brek Stonehoof"}
N[3004]={n="Tepa",m=1456,f=2}
N[3005]={n="Mahu",m=1456,f=1}
N[3007]={n="Una",m=1456,f=2}
N[3008]={n="Mak",m=1456,f=2}
N[3009]={n="Bena Winterhoof",m=1456,f=2}
N[3011]={n="Teg Dawnstrider"}
N[3012]={n="Nata Dawnstrider",m=1456,f=1}
N[3026]={n="Aska Mistrunner",m=1456,f=2}
N[3027]={n="Naal Mistrunner",m=1456,f=1}
N[3029]={n="Sewa Mistrunner",m=1456,f=1}
N[3067]={n="Pyall Silentstride"}
N[3069]={n="Chaw Stronghide",m=1412,f=2}
N[3081]={n="Wunna Darkmane",m=1412,f=1}
N[3085]={n="Gloria Femmel"}
N[3087]={n="Crystal Boughman"}
N[3134]={n="Kzixx",m=1431,f=1}
N[3136]={n="Clarise Gnarltree"}
N[3137]={n="Matt Johnson"}
N[3174]={n="Dwukk"}
N[3175]={n="Krunn"}
N[3178]={n="Stuart Fleming"}
N[3181]={n="Fremal Doohickey",m=1437,f=2}
N[3234]={n="Lost Barrens Kodo"}
N[3235]={n="Greater Barrens Kodo"}
N[3236]={n="Barrens Kodo"}
N[3237]={n="Wooly Kodo"}
N[3238]={n="Stormhide"}
N[3239]={n="Thunderhead"}
N[3240]={n="Stormsnout"}
N[3241]={n="Savannah Patriarch"}
N[3255]={n="Sunscale Screecher",m=1413}
N[3290]={n="Deek Fizzlebizz"}
N[3333]={n="Shankys",m=1454,f=1}
N[3335]={n="Hagrus",m=1454,f=1}
N[3345]={n="Godan",m=1454,f=2}
N[3346]={n="Kithas",m=1454,f=1}
N[3347]={n="Yelmak",m=1454,f=2}
N[3348]={n="Kor'geld",m=1454,f=1}
N[3355]={n="Saru Steelfury",m=1454,f=2}
N[3356]={n="Sumi",m=1454,f=1}
N[3357]={n="Makaru",m=1454,f=2}
N[3363]={n="Magar",m=1454,f=2}
N[3364]={n="Borya",m=1454,f=1}
N[3365]={n="Karolek",m=1454,f=2}
N[3366]={n="Tamar",m=1454,f=1}
N[3373]={n="Arnok",m=1454,f=2}
N[3385]={n="Theramore Marine",m=1413}
N[3386]={n="Theramore Preserver"}
N[3399]={n="Zamja"}
N[3400]={n="Xen'to"}
N[3412]={n="Nogg",m=1454,f=2}
N[3413]={n="Sovik",m=1454,f=1}
N[3463]={n="Wandering Barrens Giraffe",m=1413}
N[3478]={n="Traugh"}
N[3482]={n="Tari'qa",m=1413,f=1}
N[3484]={n="Kil'hala",m=1413,f=2}
N[3485]={n="Wrahk",m=1413,f=1}
N[3489]={n="Zargh",m=1413,f=1}
N[3490]={n="Hula'mahi",m=1413,f=1}
N[3494]={n="Tinkerwiz",m=1413,f=2}
N[3495]={n="Gagsprocket",m=1413,f=1}
N[3497]={n="Kilxx",m=1413,f=1}
N[3499]={n="Ranik",m=1413,f=1}
N[3522]={n="Constance Brisboise",m=1420,f=1}
N[3523]={n="Bowen Brisboise",m=1420,f=2}
N[3530]={n="Pyrewood Tailor"}
N[3531]={n="Moonrage Tailor"}
N[3537]={n="Zixil",m=1424,f=1}
N[3549]={n="Shelene Rhobart",m=1420,f=2}
N[3550]={n="Martine Tramblay",m=1420,f=1}
N[3555]={n="Johan Focht",m=1421,f=2}
N[3556]={n="Andrew Hilbert",m=1421,f=1}
N[3557]={n="Guillaume Sorouy",m=1421,f=2}
N[3603]={n="Cyndra Kindwhisper",m=1438,f=2}
N[3605]={n="Nadyia Maneweaver",m=1438,f=1}
N[3606]={n="Alanna Raveneye"}
N[3654]={n="Mutanus the Devourer"}
N[3669]={n="Lord Cobrahn"}
N[3670]={n="Lord Pythas"}
N[3673]={n="Lord Serpentis"}
N[3674]={n="Skum"}
N[3683]={n="Kiknikle"}
N[3703]={n="Krulmoo Fullmoon"}
N[3704]={n="Mahani"}
N[3711]={n="Wrathtail Myrmidon",m=1440}
N[3725]={n="Dark Strand Cultist",m=1440}
N[3727]={n="Dark Strand Enforcer",m=1440}
N[3732]={n="Forsaken Seeker",m=1440}
N[3771]={n="Bleakheart Hellcaller",m=1440}
N[3809]={n="Ashenvale Bear",m=1440}
N[3817]={n="Shadowhorn Stag",m=1440}
N[3834]={n="Crazed Ancient",m=1440}
N[3840]={n="Druid of the Fang"}
N[3864]={n="Fel Steed"}
N[3865]={n="Shadow Charger"}
N[3872]={n="Deathsworn Captain"}
N[3881]={n="Grimtak",m=1411,f=1}
N[3887]={n="Baron Silverlaine"}
N[3919]={n="Withered Ancient"}
N[3954]={n="Dalria"}
N[3956]={n="Harklan Moongrove"}
N[3958]={n="Lardan"}
N[3960]={n="Ulthaan"}
N[3974]={n="Houndmaster Loksey"}
N[3975]={n="Herod"}
N[3976]={n="Scarlet Commander Mograine"}
N[3977]={n="High Inquisitor Whitemane"}
N[3983]={n="Interrogator Vishas"}
N[4003]={n="Windshear Geomancer",m=1442}
N[4028]={n="Charred Ancient"}
N[4029]={n="Blackened Ancient"}
N[4030]={n="Vengeful Ancient"}
N[4083]={n="Jeeda",m=1442,f=1}
N[4086]={n="Veenix"}
N[4101]={n="Screeching Roguefeather",m=1441}
N[4116]={n="Gravelsnout Surveyor",m=1441}
N[4128]={n="Hecklefang Stalker",m=1413}
N[4151]={n="Saltstone Crystalhide",m=1441}
N[4159]={n="Me'lynn",m=1457,f=2}
N[4168]={n="Elynna",m=1457,f=1}
N[4186]={n="Mavralyn",m=1439,f=1}
N[4189]={n="Valdaron",m=1439,f=1}
N[4200]={n="Laird",m=1439,f=1}
N[4211]={n="Dannelor"}
N[4212]={n="Telonis",m=1457,f=2}
N[4213]={n="Taladan"}
N[4223]={n="Fyldan",m=1457,f=1}
N[4225]={n="Saenorion",m=1457,f=1}
N[4226]={n="Ulthir",m=1457,f=1}
N[4228]={n="Vaean",m=1457,f=1}
N[4229]={n="Mythrin'dir",m=1457,f=1}
N[4254]={n="Geofram Bouldertoe",m=1455,f=2}
N[4258]={n="Bengus Deepforge"}
N[4265]={n="Nyoma",m=1438,f=1}
N[4275]={n="Archmage Arugal"}
N[4278]={n="Commander Springvale"}
N[4281]={n="Scarlet Scout",m=1420}
N[4286]={n="Scarlet Soldier"}
N[4290]={n="Scarlet Guardsman"}
N[4292]={n="Scarlet Protector"}
N[4295]={n="Scarlet Myrmidon"}
N[4305]={n="Kriggon Talsone"}
N[4307]={n="Heldan Galesong"}
N[4329]={n="Firemane Scout",m=1445}
N[4334]={n="Firemane Flamecaller",m=1445}
N[4357]={n="Bloodfen Lashtail",m=1445}
N[4359]={n="Mirefin Murloc",m=1445}
N[4362]={n="Mirefin Coastrunner",m=1445}
N[4364]={n="Strashaz Warrior"}
N[4366]={n="Strashaz Serpent Guard"}
N[4368]={n="Strashaz Myrmidon"}
N[4420]={n="Overlord Ramtusk"}
N[4421]={n="Charlga Razorflank"}
N[4422]={n="Agathelos the Raging"}
N[4424]={n="Aggem Thorncurse"}
N[4425]={n="Blind Hunter"}
N[4428]={n="Death Speaker Jargba"}
N[4467]={n="Vilebranch Soothsayer",m=1425}
N[4494]={n="Scarlet Spellbinder"}
N[4511]={n="Agam'ar"}
N[4542]={n="High Inquisitor Fairbanks"}
N[4543]={n="Bloodmage Thalnos"}
N[4553]={n="Ronald Burch",m=1458,f=1}
N[4561]={n="Daniel Bartlett",m=1458,f=1}
N[4574]={n="Lizbeth Cromwell",m=1458,f=1}
N[4576]={n="Josef Gregorian",m=1458,f=2}
N[4577]={n="Millie Gregorian",m=1458,f=1}
N[4586]={n="Graham Van Talen",m=1458,f=2}
N[4588]={n="Arthur Moore",m=1458,f=2}
N[4589]={n="Joseph Moore",m=1458,f=1}
N[4591]={n="Mary Edras",m=1458,f=2}
N[4596]={n="James Van Brunt",m=1458,f=2}
N[4610]={n="Algernon",m=1458,f=1}
N[4616]={n="Lavinia Crowe"}
N[4617]={n="Thaddeus Webb",m=1458,f=1}
N[4623]={n="Quilguard Champion"}
N[4681]={n="Mage Hunter",m=1443}
N[4711]={n="Slitherblade Naga",m=1443}
N[4719]={n="Slitherblade Sea Witch",m=1443}
N[4782]={n="Truk Wildbeard"}
N[4799]={n="Fallenroot Hellcaller"}
N[4810]={n="Twilight Reaver"}
N[4829]={n="Aku'mai"}
N[4831]={n="Lady Sarevess"}
N[4832]={n="Twilight Lord Kelris"}
N[4834]={n="Theramore Infiltrator"}
N[4850]={n="Stonevault Cave Lurker"}
N[4853]={n="Stonevault Geomancer"}
N[4854]={n="Grimlok"}
N[4860]={n="Stone Steward"}
N[4877]={n="Jandia",m=1441,f=1}
N[4878]={n="Montarr",m=1441,f=1}
N[4879]={n="Ogg'marr",m=1445,f=1}
N[4887]={n="Ghamoo-ra"}
N[4941]={n="Caz Twosprocket"}
N[5128]={n="Bombus Finespindle",m=1455,f=1}
N[5150]={n="Nissa Firestone",m=1455,f=2}
N[5157]={n="Gimble Thistlefuzz"}
N[5158]={n="Tilli Thistlefuzz",m=1455,f=1}
N[5162]={n="Tansy Puddlefizz",m=1455,f=1}
N[5164]={n="Grumnus Steelshaper"}
N[5174]={n="Springspindle Fizzlegear"}
N[5175]={n="Gearcutter Cogspinner",m=1455,f=1}
N[5178]={n="Soolie Berryfizz",m=1455,f=1}
N[5226]={n="Murk Worm"}
N[5232]={n="Gordunni Brute",m=1444}
N[5236]={n="Gordunni Shaman",m=1444}
N[5249]={n="Woodpaw Mongrel",m=1444}
N[5254]={n="Woodpaw Mystic",m=1444}
N[5262]={n="Groddoc Thunderer",m=1444}
N[5278]={n="Sprite Darter"}
N[5296]={n="Rage Scar Yeti",m=1444}
N[5297]={n="Elder Rage Scar",m=1444}
N[5333]={n="Hatecrest Serpent Guard",m=1444}
N[5336]={n="Hatecrest Sorceress",m=1444}
N[5364]={n="Northspring Slayer",m=1444}
N[5411]={n="Krinkle Goodsteel",m=1446,f=1}
N[5471]={n="Dunemaul Ogre",m=1446}
N[5474]={n="Dunemaul Brute",m=1446}
N[5494]={n="Catherine Leland",m=1453,f=1}
N[5511]={n="Therum Deepforge",m=1453,f=2}
N[5512]={n="Kaita Deepforge",m=1453,f=1}
N[5518]={n="Lilliam Sparkspindle"}
N[5564]={n="Simon Tanner",m=1453,f=2}
N[5565]={n="Jillian Tanner",m=1453,f=1}
N[5594]={n="Alchemist Pestlezugg"}
N[5615]={n="Wastewander Rogue",m=1446}
N[5616]={n="Wastewander Thief",m=1446}
N[5617]={n="Wastewander Shadow Mage",m=1446}
N[5618]={n="Wastewander Bandit"}
N[5623]={n="Wastewander Assassin"}
N[5648]={n="Sandfury Shadowcaster"}
N[5695]={n="Vance Undergloom",m=1420,f=1}
N[5709]={n="Shade of Eranikus"}
N[5710]={n="Jammal'an the Prophet"}
N[5715]={n="Hukku"}
N[5748]={n="Killian Sanatha",m=1421,f=1}
N[5757]={n="Lilly"}
N[5758]={n="Leo Sarn"}
N[5761]={n="Deviate Shambler"}
N[5775]={n="Verdan the Everliving"}
N[5783]={n="Kalldan Felmoon",m=1414,f=1}
N[5839]={n="Dark Iron Geologist",m=1427}
N[5844]={n="Dark Iron Slaver"}
N[5846]={n="Dark Iron Taskmaster",m=1427}
N[5852]={n="Inferno Elemental",m=1427}
N[5856]={n="Glassweb Spider",m=1427}
N[5861]={n="Twilight Fire Guard"}
N[5912]={n="Deviate Faerie Dragon"}
N[5940]={n="Harn Longcast",m=1412,f=1}
N[5942]={n="Zansoa"}
N[5944]={n="Yonada",m=1413,f=1}
N[6004]={n="Shadowsworn Cultist",m=1419}
N[6005]={n="Shadowsworn Thug"}
N[6006]={n="Shadowsworn Adept",m=1419}
N[6116]={n="Highborne Apparition",m=1447}
N[6117]={n="Highborne Lichling",m=1447}
N[6126]={n="Haldarr Trickster",m=1447}
N[6138]={n="Arkkoran Oracle"}
N[6144]={n="Son of Arkkoroc"}
N[6146]={n="Cliff Breaker"}
N[6168]={n="Roogug"}
N[6195]={n="Spitelash Siren",m=1447}
N[6196]={n="Spitelash Myrmidon",m=1447}
N[6198]={n="Blood Elf Surveyor",m=1447}
N[6199]={n="Blood Elf Reclaimer",m=1447}
N[6201]={n="Legashi Rogue"}
N[6206]={n="Caverndeep Burrower"}
N[6227]={n="Mechano-Frostwalker"}
N[6228]={n="Dark Iron Ambassador"}
N[6229]={n="Crowd Pummeler 9-60"}
N[6230]={n="Peacekeeper Security Suit"}
N[6232]={n="Arcane Nullifier X-21"}
N[6243]={n="Gelihast"}
N[6487]={n="Arcanist Doan"}
N[6505]={n="Ravasaur",m=1449}
N[6508]={n="Venomhide Ravasaur",m=1449}
N[6520]={n="Scorching Elemental",m=1449}
N[6527]={n="Tar Creeper",m=1449}
N[6556]={n="Muculent Ooze"}
N[6557]={n="Primal Ooze",m=1449}
N[6559]={n="Glutinous Ooze"}
N[6567]={n="Ghok'kah",m=1445,f=1}
N[6568]={n="Vizzklick"}
N[6574]={n="Jun'ha",m=1417,f=1}
N[6575]={n="Scarlet Trainee"}
N[6576]={n="Brienna Starglow"}
N[6730]={n="Jinky Twizzlefixxit"}
N[6731]={n="Harlown Darkweave"}
N[6777]={n="Zan Shivsproket"}
N[6779]={n="Smudge Thunderwood"}
N[6866]={n="Defias Bodyguard"}
N[6906]={n="Baelog"}
N[6907]={n="Eric \"The Swift\""}
N[6910]={n="Revelosh"}
N[7025]={n="Blackrock Soldier",m=1428}
N[7027]={n="Blackrock Slayer"}
N[7029]={n="Blackrock Battlemaster"}
N[7030]={n="Shadowforge Geologist"}
N[7033]={n="Firegut Ogre",m=1428}
N[7035]={n="Firegut Brute"}
N[7037]={n="Thaurissan Firewalker"}
N[7079]={n="Viscous Fallout"}
N[7106]={n="Jadefire Rogue"}
N[7107]={n="Jadefire Trickster"}
N[7108]={n="Jadefire Betrayer",m=1448}
N[7112]={n="Jaedenar Cultist"}
N[7115]={n="Jaedenar Adept",m=1448}
N[7139]={n="Irontree Stomper",m=1448}
N[7153]={n="Deadwood Warrior",m=1448}
N[7154]={n="Deadwood Gardener",m=1448}
N[7155]={n="Deadwood Pathfinder",m=1448}
N[7156]={n="Deadwood Den Watcher"}
N[7158]={n="Deadwood Shaman",m=1448}
N[7206]={n="Ancient Stone Keeper"}
N[7228]={n="Ironaya"}
N[7230]={n="Shayis Steelfury"}
N[7231]={n="Kelgruk Bloodaxe"}
N[7232]={n="Borgus Steelhand"}
N[7267]={n="Chief Ukorz Sandscalp"}
N[7271]={n="Witch Doctor Zum'rah"}
N[7272]={n="Theka the Martyr"}
N[7273]={n="Gahz'rilla"}
N[7275]={n="Shadowpriest Sezz'ziz"}
N[7291]={n="Galgann Firehammer"}
N[7358]={n="Amnennar the Coldbringer"}
N[7372]={n="Deadwind Warlock"}
N[7376]={n="Sky Shadow",m=1430}
N[7379]={n="Deadwind Ogre Mage",m=1430}
N[7406]={n="Oglethorpe Obnoticus"}
N[7428]={n="Frostmaul Giant"}
N[7437]={n="Cobalt Mageweaver"}
N[7438]={n="Winterfall Ursa"}
N[7440]={n="Winterfall Den Watcher",m=1452}
N[7441]={n="Winterfall Totemic"}
N[7446]={n="Rabid Shardtooth",m=1452}
N[7451]={n="Raging Owlbeast",m=1452}
N[7524]={n="Anguished Highborne"}
N[7733]={n="Innkeeper Fizzgrimble",m=1446,f=1}
N[7796]={n="Nekrum Gutchewer"}
N[7797]={n="Ruuzlu"}
N[7800]={n="Mekgineer Thermaplugg"}
N[7805]={n="Wastewander Scofflaw"}
N[7852]={n="Pratt McGrubben"}
N[7854]={n="Jangdor Swiftstrider"}
N[7855]={n="Southsea Pirate",m=1446}
N[7856]={n="Southsea Freebooter"}
N[7864]={n="Lingering Highborne"}
N[7866]={n="Peter Galen"}
N[7867]={n="Thorkaf Dragoneye"}
N[7868]={n="Sarah Tanner"}
N[7869]={n="Brumn Winterhoof"}
N[7870]={n="Caryssia Moonhunter"}
N[7883]={n="Andre Firebeard"}
N[7885]={n="Spitelash Battlemaster",m=1447}
N[7886]={n="Spitelash Enchantress",m=1447}
N[7940]={n="Darnall"}
N[7944]={n="Tinkmaster Overspark"}
N[7947]={n="Vivianna"}
N[8125]={n="Dirge Quikcleave"}
N[8126]={n="Nixx Sprocketspring"}
N[8127]={n="Antu'sul"}
N[8131]={n="Blizrik Buckshot"}
N[8137]={n="Gikkix"}
N[8139]={n="Jabbey"}
N[8145]={n="Sheendra Tallgrass"}
N[8150]={n="Janet Hommers"}
N[8157]={n="Logannas"}
N[8158]={n="Bronk"}
N[8160]={n="Nioma"}
N[8161]={n="Harggan"}
N[8176]={n="Gharash"}
N[8177]={n="Rartar"}
N[8178]={n="Nina Lightbrew"}
N[8307]={n="Tarban Hearthgrain"}
N[8440]={n="Shade of Hakkar"}
N[8526]={n="Dark Caster"}
N[8534]={n="Putrid Gargoyle",m=1423}
N[8538]={n="Unseen Servant"}
N[8546]={n="Dark Adept"}
N[8550]={n="Shadowmage"}
N[8551]={n="Dark Summoner"}
N[8561]={n="Mossflayer Shadowhunter"}
N[8566]={n="Dark Iron Lookout",m=1427}
N[8567]={n="Glutton"}
N[8580]={n="Atal'alarion"}
N[8598]={n="Frenzied Plaguehound"}
N[8600]={n="Plaguebat",m=1423}
N[8602]={n="Monstrous Plaguebat",m=1423}
N[8637]={n="Dark Iron Watchman"}
N[8678]={n="Jubie Gadgetspring"}
N[8679]={n="Knaz Blunderflame"}
N[8681]={n="Outfitter Eric",m=1455,f=1}
N[8736]={n="Buzzek Bracketswing"}
N[8878]={n="Muuran"}
N[8893]={n="Anvilrage Soldier"}
N[8897]={n="Doomforge Craftsman"}
N[8898]={n="Anvilrage Marshal"}
N[8900]={n="Doomforge Arcanasmith"}
N[8903]={n="Anvilrage Captain"}
N[8920]={n="Weapon Technician"}
N[8983]={n="Golem Lord Argelmach"}
N[9024]={n="Pyromancer Loregrain"}
N[9025]={n="Lord Roccor"}
N[9026]={n="Overmaster Pyron"}
N[9028]={n="Grizzle"}
N[9056]={n="Fineous Darkvire"}
N[9179]={n="Jazzrik"}
N[9198]={n="Spirestone Mystic"}
N[9216]={n="Spirestone Warlord"}
N[9259]={n="Firebrand Grunt"}
N[9260]={n="Firebrand Legionnaire"}
N[9262]={n="Firebrand Invoker"}
N[9264]={n="Firebrand Pyromancer"}
N[9318]={n="Incendosaur",m=1427}
N[9447]={n="Scarlet Warder"}
N[9449]={n="Scarlet Cleric"}
N[9450]={n="Scarlet Curate"}
N[9451]={n="Scarlet Archmage"}
N[9452]={n="Scarlet Enchanter"}
N[9477]={n="Cloned Ooze"}
N[9499]={n="Plugger Spazzring"}
N[9543]={n="Ribbly Screwspigot"}
N[9544]={n="Yuka Screwspigot"}
N[9554]={n="Hammered Patron"}
N[9583]={n="Bloodaxe Veteran"}
N[9596]={n="Bannok Grimaxe"}
N[9636]={n="Kireena"}
N[9736]={n="Quartermaster Zigris"}
N[9816]={n="Pyroguard Emberseer"}
N[9862]={n="Jaedenar Legionnaire",m=1448}
N[9878]={n="Entropic Beast",m=1448}
N[10081]={n="Dustwraith"}
N[10118]={n="Nessa Shadowsong",m=1438,f=1}
N[10119]={n="Volchan"}
N[10264]={n="Solakar Flamewreath"}
N[10317]={n="Blackhand Elite"}
N[10318]={n="Blackhand Assassin"}
N[10339]={n="Gyth"}
N[10363]={n="General Drakkisath"}
N[10384]={n="Spectral Citizen"}
N[10398]={n="Thuzadin Shadowcaster"}
N[10406]={n="Ghoul Ravener"}
N[10422]={n="Crimson Sorcerer"}
N[10425]={n="Crimson Battle Mage"}
N[10426]={n="Crimson Inquisitor"}
N[10438]={n="Maleki the Pallid"}
N[10469]={n="Scholomance Adept"}
N[10499]={n="Spectral Researcher"}
N[10508]={n="Ras Frostwhisper"}
N[10758]={n="Grimtotem Bandit",m=1441}
N[10813]={n="Balnazzar"}
N[10856]={n="Argent Quartermaster Hasana"}
N[10857]={n="Argent Quartermaster Lightspark"}
N[10899]={n="Goraluk Anvilcrack"}
N[10993]={n="Twizwick Sprocketgrind"}
N[10997]={n="Cannon Master Willey"}
N[11017]={n="Roxxik",m=1454,f=2}
N[11026]={n="Sprite Jumpsprocket",m=1453,f=2}
N[11028]={n="Jemma Quikswitch",m=1455,f=2}
N[11037]={n="Jenna Lemkenilli",m=1439,f=2}
N[11049]={n="Rhiannon Davis",m=1458,f=2}
N[11081]={n="Faldron",m=1457,f=2}
N[11084]={n="Tarn",m=1456,f=2}
N[11146]={n="Ironus Coldsteel"}
N[11177]={n="Okothos Ironrager"}
N[11178]={n="Borgosh Corebender"}
N[11185]={n="Xizzer Fizzbolt"}
N[11187]={n="Himmik"}
N[11189]={n="Qia"}
N[11278]={n="Magnus Frostwake"}
N[11291]={n="Unliving Mossflayer",m=1423}
N[11322]={n="Searing Blade Cultist"}
N[11441]={n="Gordok Brute"}
N[11448]={n="Gordok Warlock"}
N[11450]={n="Gordok Reaver"}
N[11487]={n="Magister Kalendris"}
N[11518]={n="Jergosh the Invoker"}
N[11519]={n="Bazzalan"}
N[11536]={n="Quartermaster Miranda Breechlock"}
N[11557]={n="Meilosh"}
N[11559]={n="Outcast Necromancer",m=1443}
N[11582]={n="Scholomance Dark Summoner"}
N[11663]={n="Flamewaker Healer"}
N[11874]={n="Masat T'andr"}
N[11881]={n="Twilight Geolord"}
N[11915]={n="Gogger Rock Keeper",m=1442}
N[11982]={n="Magmadar"}
N[11988]={n="Golemagg the Incinerator"}
N[12022]={n="Lorelae Wintersong"}
N[12033]={n="Wulan",m=1443,f=1}
N[12043]={n="Kulwia",m=1442,f=1}
N[12056]={n="Baron Geddon"}
N[12057]={n="Garr"}
N[12118]={n="Lucifron"}
N[12201]={n="Princess Theradras"}
N[12203]={n="Landslide"}
N[12225]={n="Celebras the Cursed"}
N[12236]={n="Lord Vyletongue"}
N[12245]={n="Vendor-Tron 1000"}
N[12246]={n="Super-Seller 680"}
N[12258]={n="Razorlash"}
N[12259]={n="Gehennas"}
N[12264]={n="Shazzrah"}
N[12397]={n="Lord Kazzak"}
N[12876]={n="Baron Aquanis"}
N[12902]={n="Lorgus Jett"}
N[12941]={n="Jase Farlane"}
N[12942]={n="Leonard Porter"}
N[12943]={n="Werg Thickblade"}
N[12944]={n="Lokhtos Darkbargainer"}
N[12956]={n="Zannok Hidepiercer"}
N[12957]={n="Blimo Gadgetspring"}
N[12958]={n="Gigget Zipcoil"}
N[12959]={n="Nergal"}
N[13021]={n="Warpwood Crusher"}
N[13282]={n="Noxxion"}
N[13420]={n="Penney Copperpinch"}
N[13429]={n="Nardstrum Copperpinch"}
N[13432]={n="Seersa Copperpinch"}
N[13433]={n="Wulmort Jinglepocket"}
N[13435]={n="Khole Jinglepocket"}
N[13476]={n="Balai Lok'Wein",m=1445,f=1}
N[14276]={n="Scargil"}
N[14351]={n="Gordok Bushwacker"}
N[14354]={n="Pusillin"}
N[14371]={n="Shen'dralar Provisioner"}
N[14401]={n="Master Elemental Shaper Krixix"}
N[14448]={n="Molt Thorn"}
N[14454]={n="The Windreaver"}
N[14457]={n="Princess Tempestria"}
N[14637]={n="Zorbin Fandazzle"}
N[14738]={n="Otho Moji'ko"}
N[14828]={n="Gelvas Grimegate",m=1429,f=1}
N[14921]={n="Rin'wosho the Trader"}
N[15162]={n="Scarlet Inquisitor"}
N[15176]={n="Vargus"}
N[15179]={n="Mishta"}
N[15263]={n="The Prophet Skeram"}
N[15275]={n="Emperor Vek'nilash"}
N[15276]={n="Emperor Vek'lor"}
N[15299]={n="Viscidus"}
N[15339]={n="Ossirian the Unscarred"}
N[15340]={n="Moam"}
N[15341]={n="General Rajaxx"}
N[15348]={n="Kurinnaxx"}
N[15419]={n="Kania"}
N[15420]={n="Prospector Anvilward"}
N[16072]={n="Tidelord Rrurgaz"}
N[16591]={n="Thrallmar Peon"}
N[16810]={n="Bonechewer Backbreaker"}
N[16855]={n="Tregla"}
N[17102]={n="Angry Murloc"}
N[20124]={n="Kradu Grimblade"}
N[20125]={n="Zula Slagfury"}
N[29505]={n="Imindril Spearsong"}
N[29506]={n="Orland Schaeffer"}
N[29507]={n="Manfred Staller"}
N[29508]={n="Andellion"}
N[29509]={n="Namha Moonwater"}
N[32287]={n="Archmage Alvareaux"}
N[242498]={n="Reagent Bot"}
N[246602]={n="Mana Fiend"}
N[246683]={n="Mana Phantom"}
N[246888]={n="Arcane Elemental"}
N[246890]={n="Arcane Manaling"}
N[247001]={n="Saturated Remnant",m=1416}
N[247016]={n="Suffused Treant"}
N[247248]={n="Legashi Summoner"}
N[248196]={n="Apothecary Durelle"}
N[248197]={n="Gor'mak"}
N[248198]={n="Aza'bek"}
N[248199]={n="Beneris",m=1413,f=1}
N[248200]={n="Fizzlefuse"}
N[248201]={n="Pawani"}
N[248202]={n="Jim'bek",m=1413,f=1}
N[249220]={n="Wormwing Harpy",m=2482}
N[249221]={n="Wormwing Windwitch",m=2482}
N[249222]={n="Wormwing Ambusher",m=2482}
N[250622]={n="Ragged Ghoul"}
N[251284]={n="Hippogryph Protector",m=2521}
N[251918]={n="Highlands Bandit",m=2521}
N[251991]={n="Taleen Shimmerthread",m=2521,f=1}
N[251997]={n="Norvin Alderman"}
N[252083]={n="Derek Odds"}
N[252376]={n="Emerii Tallgust",m=2521,f=1}
N[252380]={n="Othesia Evengale",m=2521,f=1}
N[252479]={n="Daeann Steelwind",m=2521,f=1}
N[252820]={n="Bandit Highwayman",m=2521}
N[253139]={n="Gorhak"}
N[253140]={n="Molkar"}
N[253272]={n="Magram Necromancer",m=2652}
N[254151]={n="Vayn Moongaze",m=2521,f=1}
N[254695]={n="Repair Bot"}
N[255066]={n="Fallen Mage"}
N[255894]={n="Innkeeper Zizplink"}
N[255895]={n="Grizzek"}
N[256092]={n="Shadowgale Shriekling",m=2521}
N[256729]={n="Nina Surefire",m=1433,f=1}
N[256730]={n="Stondry Darkhammer",m=1433,f=1}
N[256731]={n="Kalsey Sanden"}
N[256732]={n="Alynsia",m=1433,f=1}
N[256733]={n="Fritz Fizzle"}
N[256734]={n="Daniel Stitchsong"}
N[256735]={n="Mivin Shadowweave"}
N[258306]={n="Granny Finespindle",m=1455,f=1}
N[258516]={n="Blackmaw Druid"}
N[258687]={n="Krol'dok Brute"}
N[259860]={n="Martha Wellsworth",m=2548,f=1}
N[259962]={n="Fimbo Greasemitz"}
N[259979]={n="Saltseer Murderer"}
N[260487]={n="Gritta Chumwater"}
N[260565]={n="Kor'gar"}
N[260566]={n="Fizzix Boomshot",m=2548,f=1}
N[260570]={n="Stitch Pinwizzle"}
N[260826]={n="Zarrat Wormwing",m=2482}
N[261313]={n="Naluk"}
N[261497]={n="Twilight Firecaller",m=2548}
N[263196]={n="Profane Necromancer"}
N[263397]={n="Dark Iron Engineer"}
N[264078]={n="Sutara Plainstalker",m=1412,f=1}
N[264797]={n="Aisarra Nightmeadow"}
N[266901]={n="Pexmit"}
N[267000]={n="Paige"}
N[269134]={n="Kirin Tor Necromancer"}
N[270780]={n="Qujo"}
N[275045]={n="Dragonmaw Saboteur"}
N[276067]={n="Angus Hammerhand",m=1420,f=1}
N[277945]={n="Happy Camper"}



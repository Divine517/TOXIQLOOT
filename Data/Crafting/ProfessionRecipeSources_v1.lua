--[[ Profession recipe sources (offline).
  Adapted from LibProfessionDB via Tradebook SourceData (MIT, Pimptasty).
  Forever vendor checks from Tradebook RecipeVendors.lua (MIT).
  IsBorrowed = Vanilla-derived, not independently Forever-confirmed.
  tools/import_profession_sources_tradebook_2026_11_22.py
]]
local _, ns = ...
ns.ProfessionRecipeSources = ns.ProfessionRecipeSources or {}
local S = {}
ns.ProfessionRecipeSources.bySpell = S
ns.ProfessionRecipeSources.attribution = {
  credit = "LibProfessionDB (Pimptasty) via Tradebook; Forever vendors via Tradebook",
  licence = "MIT",
  note = "Borrowed Vanilla sources marked isBorrowed=true",
}

S[2149]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[2152]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[2153]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[2158]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={30,36,40,43,46,60,61,79,94,95,97,98}, provenance="classic_reference" }
S[2159]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[2160]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[2161]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[2162]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[2163]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={30,36,40,43,46,60,61,79,94,95,97,98}, provenance="classic_reference" }
S[2164]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={30,36,40,43,46,60,61,79,94,95,97,98}, provenance="classic_reference" }
S[2165]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[2166]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[2167]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[2168]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[2169]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,36,48,95,98,100,114,115,117,121,122,123}, provenance="classic_reference" }
S[2331]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[2332]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[2333]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[2334]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[2335]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={30,36,40,43,46,60,61,79,94,95,97,98}, provenance="classic_reference" }
S[2385]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[2386]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[2387]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[2389]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={30,36,40,43,46,60,61,79,94,95,97,98}, provenance="classic_reference" }
S[2392]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[2393]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[2394]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[2395]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[2396]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[2397]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[2399]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[2401]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[2402]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[2403]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,98,115,121,122,124,125,127,154,171,202}, provenance="classic_reference" }
S[2406]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[2538]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[2539]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1355,1382,1430,1699,2818,3026,3067,3087,3399,4210,4552,4894}, provenance="classic_reference" }
S[2540]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[2541]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1355,1382,1430,1699,2818,3026,3067,3087,3399,4210,4552,4894}, provenance="classic_reference" }
S[2542]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={340}, provenance="forever_vendor_checked" }
S[2543]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={340}, provenance="forever_vendor_checked" }
S[2544]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1355,1382,1430,1699,2818,3026,3067,3087,3399,4210,4552,4894}, provenance="classic_reference" }
S[2545]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={340}, provenance="forever_vendor_checked" }
S[2546]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1355,1382,1430,1699,2818,3026,3067,3087,3399,4210,4552,4894}, provenance="classic_reference" }
S[2547]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={340}, provenance="forever_vendor_checked" }
S[2548]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={340}, provenance="forever_vendor_checked" }
S[2549]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={340}, provenance="forever_vendor_checked" }
S[2657]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[2658]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1681,1701,3001,3137,3175,3357,3555,4254,4598,5392,5513,6297}, provenance="classic_reference" }
S[2659]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1681,1701,3001,3137,3175,3357,3555,4254,4598,5392,5513,6297}, provenance="classic_reference" }
S[2660]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[2661]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[2662]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[2663]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[2664]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[2665]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[2666]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[2667]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,36,48,95,98,100,114,115,117,121,122,123}, provenance="classic_reference" }
S[2668]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[2670]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[2672]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[2673]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[2674]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[2675]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[2737]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[2738]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[2739]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[2740]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[2741]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[2742]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[2795]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={340}, provenance="forever_vendor_checked" }
S[2881]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[2963]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[2964]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3115]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[3116]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3117]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3170]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[3171]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[3172]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={335,486,531,598,622,634,636,641,657,1210,1706,1707}, provenance="classic_reference" }
S[3173]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[3174]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={486,531,598,622,634,636,641,657,1210,1706,1707,1708}, provenance="classic_reference" }
S[3175]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,193,667,669,670,672,674,675,676,677,678,679}, provenance="classic_reference" }
S[3176]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[3177]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[3188]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={531,1706,1707,1708,1711,1715,1716,1717,2280,2281,2282,2283}, provenance="classic_reference" }
S[3230]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={30,36,40,43,46,60,61,79,94,95,97,98}, provenance="classic_reference" }
S[3275]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[3276]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={2326,2327,2329,2798,3181,3373,4211,4591,5150,5759,5939,5943}, provenance="classic_reference" }
S[3277]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={2326,2327,2329,2798,3181,3373,4211,4591,5150,5759,5939,5943}, provenance="classic_reference" }
S[3278]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={2326,2327,2329,2798,3181,3373,4211,4591,5150,5759,5939,5943}, provenance="classic_reference" }
S[3292]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3293]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3294]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3295]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,98,115,121,122,124,125,127,154,171,202}, provenance="classic_reference" }
S[3296]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3297]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[3304]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1681,1701,3001,3137,3175,3357,3555,4254,4598,5392,5513,6297}, provenance="classic_reference" }
S[3307]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1681,1701,3001,3137,3175,3357,3555,4254,4598,5392,5513,6297}, provenance="classic_reference" }
S[3308]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1681,1701,3001,3137,3175,3357,3555,4254,4598,5392,5513,6297}, provenance="classic_reference" }
S[3319]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3320]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3321]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={30,36,40,43,46,60,61,79,94,95,97,98}, provenance="classic_reference" }
S[3323]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3324]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3325]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={30,36,40,43,46,60,61,79,94,95,97,98}, provenance="classic_reference" }
S[3326]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3328]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3330]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,98,115,121,122,124,125,127,154,171,202}, provenance="classic_reference" }
S[3331]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3333]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3334]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[3336]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[3337]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3370]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={340}, provenance="forever_vendor_checked" }
S[3371]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={340}, provenance="forever_vendor_checked" }
S[3372]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={340}, provenance="forever_vendor_checked" }
S[3373]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={340}, provenance="forever_vendor_checked" }
S[3376]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={340,1148,2821}, provenance="forever_vendor_checked" }
S[3377]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={340}, provenance="forever_vendor_checked" }
S[3397]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={3960,12246}, provenance="forever_vendor_checked" }
S[3398]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={3489,12245}, provenance="forever_vendor_checked" }
S[3399]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1355,1382,1430,1699,2818,3067,3087,3399,4210,4552,4894,5159}, provenance="classic_reference" }
S[3400]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1355,1382,1430,1699,2818,3067,3087,3399,4210,4552,4894,5159}, provenance="classic_reference" }
S[3413]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={3955,12033}, provenance="forever_vendor_checked" }
S[3448]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[3449]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={2481,4878,12245}, provenance="forever_vendor_checked" }
S[3450]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[3451]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,314,315,503,507,534,587,588,595}, provenance="classic_reference" }
S[3452]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[3453]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[3454]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2480}, provenance="forever_vendor_checked" }
S[3491]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3492]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={2843,3356,5512}, provenance="forever_vendor_checked" }
S[3493]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,315,397,412,429,431,462}, provenance="classic_reference" }
S[3494]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={1471,8878,9179}, provenance="forever_vendor_checked" }
S[3495]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,314,315,397,412,429,431}, provenance="classic_reference" }
S[3496]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2482}, provenance="forever_vendor_checked" }
S[3497]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[3498]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={1146,2483}, provenance="forever_vendor_checked" }
S[3500]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,412,503,507,534,587,588,595}, provenance="classic_reference" }
S[3501]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3502]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3503]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={5411}, provenance="forever_vendor_checked" }
S[3504]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,314,315,397,429,431,462}, provenance="classic_reference" }
S[3505]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,315,334,397,429,431,462}, provenance="classic_reference" }
S[3506]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3507]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,315,397,429,431,462,503}, provenance="classic_reference" }
S[3508]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[3511]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[3513]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,412,503,507,534,587,588,595}, provenance="classic_reference" }
S[3515]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[3569]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1681,1701,3001,3137,3175,3357,3555,4254,4598,5392,5513,6297}, provenance="classic_reference" }
S[3753]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[3755]={ kind="trainer_default", text="Mit Beruf erlernt (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3756]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[3757]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3758]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,36,48,95,98,100,114,115,117,121,122,123}, provenance="classic_reference" }
S[3759]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[3760]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[3761]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[3762]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,36,48,95,98,100,114,115,117,121,122,123}, provenance="classic_reference" }
S[3763]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[3764]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[3765]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,98,115,121,122,124,125,127,154,171,202}, provenance="classic_reference" }
S[3766]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[3767]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,98,115,121,122,124,125,127,154,171,202}, provenance="classic_reference" }
S[3768]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[3769]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[3770]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[3771]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[3772]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2679,2698}, provenance="forever_vendor_checked" }
S[3773]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,314,315,397,429,431,462}, provenance="classic_reference" }
S[3774]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[3775]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,315,397,429,431,462,503}, provenance="classic_reference" }
S[3776]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[3777]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[3778]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2699}, provenance="forever_vendor_checked" }
S[3779]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[3780]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[3813]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3816]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[3817]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[3818]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[3839]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3840]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3841]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3842]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3843]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3844]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,36,48,95,98,100,114,115,117,121,122,123}, provenance="classic_reference" }
S[3845]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3847]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,36,48,95,98,100,114,115,117,121,122,123}, provenance="classic_reference" }
S[3848]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3849]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,98,115,121,122,124,125,127,154,171,202}, provenance="classic_reference" }
S[3850]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3851]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,98,115,121,122,124,125,127,154,171,202}, provenance="classic_reference" }
S[3852]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3854]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2679,9636}, provenance="forever_vendor_checked" }
S[3855]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3856]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[3857]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2670,12246}, provenance="forever_vendor_checked" }
S[3858]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,315,397,429,431,462,503}, provenance="classic_reference" }
S[3859]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3860]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,314,315,397,429,431,462}, provenance="classic_reference" }
S[3861]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3862]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2381,6567}, provenance="forever_vendor_checked" }
S[3863]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,412,503,507,534,587,588,595}, provenance="classic_reference" }
S[3864]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[3865]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3866]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3868]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,98,115,121,122,124,125,127,154,171,202}, provenance="classic_reference" }
S[3869]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2668}, provenance="forever_vendor_checked" }
S[3870]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={2394,2669,12246}, provenance="forever_vendor_checked" }
S[3871]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3872]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1060,1200,1492,1493,1494,2726,4286,4292,4295,4298,4299,4301}, provenance="classic_reference" }
S[3873]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2663}, provenance="forever_vendor_checked" }
S[3914]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3915]={ kind="trainer_default", text="Mit Beruf erlernt (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[3918]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[3919]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[3920]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[3922]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3923]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3924]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,5174,5518,8736,10993,11017,11025,11031,11037}, provenance="classic_reference" }
S[3925]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3926]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,5174,5518,8736,10993,11017,11025,11031,11037}, provenance="classic_reference" }
S[3928]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={30,36,40,43,46,60,61,79,94,95,97,98}, provenance="classic_reference" }
S[3929]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3930]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,5174,5518,8736,10993,11017,11025,11031,11037}, provenance="classic_reference" }
S[3931]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3932]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3933]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,36,48,95,98,100,114,115,117,121,122,123}, provenance="classic_reference" }
S[3934]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3936]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3937]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3938]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3939]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2682,6730}, provenance="forever_vendor_checked" }
S[3940]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,98,115,121,122,124,125,127,154,171,202}, provenance="classic_reference" }
S[3941]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3942]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3944]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1200,1210,7800}, provenance="classic_reference" }
S[3945]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3946]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3947]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,5174,5518,8736,10993,11017,11025,11031,11037}, provenance="classic_reference" }
S[3949]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3950]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3952]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2682}, provenance="forever_vendor_checked" }
S[3953]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3954]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[3955]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3956]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3957]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2684,12246}, provenance="forever_vendor_checked" }
S[3958]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3959]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1200,1494,7800}, provenance="classic_reference" }
S[3960]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,315,397,412,429,431,462}, provenance="classic_reference" }
S[3961]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3962]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3963]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3965]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3966]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[3967]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3968]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[3969]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2687}, provenance="forever_vendor_checked" }
S[3971]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={6777}, provenance="forever_vendor_checked" }
S[3972]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[3973]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3977]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3978]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[3979]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2685,12246}, provenance="forever_vendor_checked" }
S[4094]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2814,12246}, provenance="forever_vendor_checked" }
S[4096]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2819}, provenance="forever_vendor_checked" }
S[4097]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2816}, provenance="forever_vendor_checked" }
S[4508]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[4942]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[5244]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[6412]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1355,1382,1430,1699,2818,3067,3087,3399,4210,4552,4894,5159}, provenance="classic_reference" }
S[6413]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={3881}, provenance="forever_vendor_checked" }
S[6414]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={3081}, provenance="forever_vendor_checked" }
S[6415]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={4200}, provenance="forever_vendor_checked" }
S[6416]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={3482}, provenance="forever_vendor_checked" }
S[6417]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={3392,3443}, provenance="classic_reference" }
S[6418]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={3482}, provenance="forever_vendor_checked" }
S[6419]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={3960,12245}, provenance="forever_vendor_checked" }
S[6458]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[6499]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1355,1382,1430,1699,2818,3026,3067,3087,3399,4210,4552,4894}, provenance="classic_reference" }
S[6500]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1355,1382,1430,1699,2818,3026,3067,3087,3399,4210,4552,4894}, provenance="classic_reference" }
S[6501]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={4305,4307}, provenance="forever_vendor_checked" }
S[6517]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[6518]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[6521]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[6617]={ kind="vendor_forever", text="Händler (4 Forever-geprüft)", isBorrowed=true, vendors={1669,1685,3335,3499}, provenance="forever_vendor_checked" }
S[6618]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={3335,4226,12245}, provenance="forever_vendor_checked" }
S[6624]={ kind="vendor_forever", text="Händler (4 Forever-geprüft)", isBorrowed=true, vendors={3348,4226,5178,12245}, provenance="forever_vendor_checked" }
S[6661]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[6686]={ kind="vendor_forever", text="Händler (4 Forever-geprüft)", isBorrowed=true, vendors={843,3005,3556,4189}, provenance="forever_vendor_checked" }
S[6688]={ kind="vendor_forever", text="Händler (11 Forever-geprüft)", isBorrowed=true, vendors={777,1454,1474,3005,3364,3485,3537,3683,4189,4577,5944}, provenance="forever_vendor_checked" }
S[6690]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[6692]={ kind="drop", text="Drop (4 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={910,1200,1494,2337}, provenance="classic_reference" }
S[6693]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,314,315,397,412,429,431}, provenance="classic_reference" }
S[6695]={ kind="drop", text="Drop (8 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1060,1200,1492,1493,1494,2242,2434,4834}, provenance="classic_reference" }
S[6702]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={843,3556,4186}, provenance="forever_vendor_checked" }
S[6703]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={843,3556,4186}, provenance="forever_vendor_checked" }
S[6704]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={2381,2393,2846}, provenance="forever_vendor_checked" }
S[6705]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2846,4897}, provenance="forever_vendor_checked" }
S[7126]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[7133]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,98,115,121,122,124,125,127,154,171,202}, provenance="classic_reference" }
S[7135]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[7147]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[7149]={ kind="vendor_forever", text="Händler (4 Forever-geprüft)", isBorrowed=true, vendors={2810,2821,3958,4877}, provenance="forever_vendor_checked" }
S[7151]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[7153]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[7156]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[7179]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[7183]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[7213]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2664}, provenance="forever_vendor_checked" }
S[7221]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[7222]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,314,315,397,429,431,462}, provenance="classic_reference" }
S[7223]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[7224]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[7255]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={1685,3134,3490}, provenance="forever_vendor_checked" }
S[7256]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2393,3956}, provenance="forever_vendor_checked" }
S[7257]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2380,4083}, provenance="forever_vendor_checked" }
S[7258]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2812,2848}, provenance="forever_vendor_checked" }
S[7259]={ kind="vendor_forever", text="Händler (4 Forever-geprüft)", isBorrowed=true, vendors={2848,5594,8157,8158}, provenance="forever_vendor_checked" }
S[7408]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[7418]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[7420]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[7421]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[7426]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[7428]={ kind="trainer_default", text="Mit Beruf erlernt (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[7430]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[7443]={ kind="vendor_forever", text="Händler (12 Forever-geprüft)", isBorrowed=true, vendors={1318,3012,3346,4228,4617,5158,5695,5757,5758,15419,257004,257020}, provenance="forever_vendor_checked" }
S[7454]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[7457]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[7623]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[7624]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[7629]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={30,36,40,43,46,60,61,79,94,95,97,98}, provenance="classic_reference" }
S[7630]={ kind="vendor_forever", text="Händler (5 Forever-geprüft)", isBorrowed=true, vendors={66,3364,3485,3522,4189}, provenance="forever_vendor_checked" }
S[7633]={ kind="vendor_forever", text="Händler (5 Forever-geprüft)", isBorrowed=true, vendors={1250,3485,3499,3556,4168}, provenance="forever_vendor_checked" }
S[7639]={ kind="vendor_forever", text="Händler (5 Forever-geprüft)", isBorrowed=true, vendors={843,1347,2394,3364,5944}, provenance="forever_vendor_checked" }
S[7643]={ kind="vendor_forever", text="Händler (6 Forever-geprüft)", isBorrowed=true, vendors={1454,1474,2669,3499,4168,4577}, provenance="forever_vendor_checked" }
S[7732]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2626}, provenance="forever_vendor_checked" }
S[7745]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[7748]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[7751]={ kind="vendor_forever", text="Händler (9 Forever-geprüft)", isBorrowed=true, vendors={66,1684,3029,3550,4265,4574,5494,5940,8508}, provenance="forever_vendor_checked" }
S[7752]={ kind="vendor_forever", text="Händler (5 Forever-geprüft)", isBorrowed=true, vendors={3550,4305,5162,5942,10118}, provenance="forever_vendor_checked" }
S[7753]={ kind="vendor_forever", text="Händler (8 Forever-geprüft)", isBorrowed=true, vendors={66,1684,3027,4265,4574,5162,5748,5940}, provenance="forever_vendor_checked" }
S[7754]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={1684}, provenance="forever_vendor_checked" }
S[7755]={ kind="vendor_forever", text="Händler (8 Forever-geprüft)", isBorrowed=true, vendors={2383,2397,3027,3029,3497,4553,5494,260487}, provenance="forever_vendor_checked" }
S[7766]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,36,48,95,98,100,114,115,117,121,122,123}, provenance="classic_reference" }
S[7771]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[7776]={ kind="vendor_classic", text="Händler (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={3346,5757}, provenance="classic_reference" }
S[7779]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[7782]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,36,48,95,98,100,114,115,117,121,122,123}, provenance="classic_reference" }
S[7786]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,36,48,95,98,100,114,115,117,121,122,123}, provenance="classic_reference" }
S[7788]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[7793]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={3012,3346,5158}, provenance="forever_vendor_checked" }
S[7795]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[7817]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[7818]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[7827]={ kind="vendor_forever", text="Händler (11 Forever-geprüft)", isBorrowed=true, vendors={3178,3333,3497,4305,4307,4553,5494,5748,5942,10118,260487}, provenance="forever_vendor_checked" }
S[7828]={ kind="vendor_forever", text="Händler (9 Forever-geprüft)", isBorrowed=true, vendors={2383,2664,3178,3333,4307,4574,5162,12033,12962}, provenance="forever_vendor_checked" }
S[7836]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[7837]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[7841]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[7845]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[7857]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[7859]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,98,115,121,122,124,125,127,154,171,202}, provenance="classic_reference" }
S[7861]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[7863]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[7867]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={3012,3537}, provenance="forever_vendor_checked" }
S[7892]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,98,115,121,122,124,125,127,154,171,202}, provenance="classic_reference" }
S[7893]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,98,115,121,122,124,125,127,154,171,202}, provenance="classic_reference" }
S[7924]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2805,13476}, provenance="forever_vendor_checked" }
S[7928]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={2326,2327,2329,2798,3181,3373,4211,4591,5150,5759,5939,5943}, provenance="classic_reference" }
S[7929]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2805,13476}, provenance="forever_vendor_checked" }
S[7934]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={2326,2327,2329,2798,3181,3373,4211,4591,5150,5759,5939,5943}, provenance="classic_reference" }
S[7935]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[7953]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={5783}, provenance="forever_vendor_checked" }
S[7954]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={5783}, provenance="forever_vendor_checked" }
S[7955]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[8238]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3234,3235,3236,3237,3238,3239,3240,3241,3242,3243,3244,3245}, provenance="classic_reference" }
S[8240]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,36,48,95,98,100,114,115,117,121,122,123}, provenance="classic_reference" }
S[8243]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[8322]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[8334]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[8339]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,36,48,95,98,100,114,115,117,121,122,123}, provenance="classic_reference" }
S[8367]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[8465]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[8467]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[8483]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[8489]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[8604]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[8607]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={1465,3556}, provenance="forever_vendor_checked" }
S[8758]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[8760]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[8762]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[8764]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[8766]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[8768]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[8770]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[8772]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[8774]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[8776]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[8780]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[8782]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[8784]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,314,315,397,412,429,431}, provenance="classic_reference" }
S[8786]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={6574,6576}, provenance="forever_vendor_checked" }
S[8789]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2670,12246}, provenance="forever_vendor_checked" }
S[8791]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[8793]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,314,315,503,507,534,587,588,595}, provenance="classic_reference" }
S[8795]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[8797]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,412,503,507,534,587,588,595}, provenance="classic_reference" }
S[8799]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[8802]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={6568,260570}, provenance="forever_vendor_checked" }
S[8804]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[8880]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[8895]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,8126,8736,8738,11017,11025,11031}, provenance="classic_reference" }
S[9058]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[9059]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[9060]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[9062]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[9064]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={30,36,40,43,46,60,61,79,94,95,97,98}, provenance="classic_reference" }
S[9065]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[9068]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[9070]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2697}, provenance="forever_vendor_checked" }
S[9072]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2679}, provenance="forever_vendor_checked" }
S[9074]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[9145]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[9146]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={6731}, provenance="forever_vendor_checked" }
S[9147]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={3537}, provenance="forever_vendor_checked" }
S[9148]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[9149]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[9193]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[9194]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[9195]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,315,334,397,412,429,431}, provenance="classic_reference" }
S[9196]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[9197]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,314,315,397,412,429,431}, provenance="classic_reference" }
S[9198]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[9201]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[9202]={ kind="vendor_forever", text="Händler (4 Forever-geprüft)", isBorrowed=true, vendors={4225,4589,7852,7854}, provenance="forever_vendor_checked" }
S[9206]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[9207]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[9208]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[9269]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={5175,6730}, provenance="forever_vendor_checked" }
S[9271]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[9273]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={4086,12246}, provenance="forever_vendor_checked" }
S[9513]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={6779}, provenance="forever_vendor_checked" }
S[9811]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[9813]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[9814]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[9818]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[9820]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[9916]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[9918]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[9920]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[9921]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[9926]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[9928]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[9931]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[9933]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,597,660,667,669,670,671,672,674,675,676,677}, provenance="classic_reference" }
S[9935]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[9937]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={8161,8176}, provenance="forever_vendor_checked" }
S[9939]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,597,660,667,669,670,671,672,674,675,676,677}, provenance="classic_reference" }
S[9945]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[9950]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[9952]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[9954]={ kind="trainer", text="Lehrer (5 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={5164,7230,11177,20125,29506}, provenance="classic_reference" }
S[9959]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[9961]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[9964]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,667,669,670,672,674,675,676,677,678,679,680}, provenance="classic_reference" }
S[9966]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1060,1492,1493,4853,5259,5267,5278,5648,5649,6109,7011,7108}, provenance="classic_reference" }
S[9968]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[9970]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,667,669,670,672,674,675,676,677,678,679,680}, provenance="classic_reference" }
S[9974]={ kind="trainer", text="Lehrer (5 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={5164,7230,11177,20125,29506}, provenance="classic_reference" }
S[9983]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[9985]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[9986]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[9987]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[9993]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[9995]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,597,660,667,669,670,671,672,674,675,676,677}, provenance="classic_reference" }
S[9997]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,597,660,667,669,670,671,672,674,675,676,677}, provenance="classic_reference" }
S[10001]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[10003]={ kind="trainer", text="Lehrer (6 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={7231,7232,11146,11178,20124,29505}, provenance="classic_reference" }
S[10005]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,667,669,670,672,674,675,676,677,678,679,680}, provenance="classic_reference" }
S[10007]={ kind="trainer", text="Lehrer (6 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={7231,7232,11146,11178,20124,29505}, provenance="classic_reference" }
S[10009]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={863,864,865,868,950,1060,1063,1492,1493,1783,1784,1785}, provenance="classic_reference" }
S[10011]={ kind="trainer", text="Lehrer (6 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={7231,7232,11146,11178,20124,29505}, provenance="classic_reference" }
S[10013]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11278}, provenance="forever_vendor_checked" }
S[10015]={ kind="trainer", text="Lehrer (6 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={7231,7232,11146,11178,20124,29505}, provenance="classic_reference" }
S[10097]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1681,1701,3001,3137,3175,3357,3555,4254,4598,5392,5513,6297}, provenance="classic_reference" }
S[10098]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1681,1701,3001,3137,3175,3357,3555,4254,4598,5392,5513,6297}, provenance="classic_reference" }
S[10482]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[10487]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[10490]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[10499]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[10507]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[10509]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={7852,7854}, provenance="forever_vendor_checked" }
S[10511]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[10516]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={7854,8160}, provenance="forever_vendor_checked" }
S[10518]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[10520]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,597,660,667,669,670,671,672,674,675,676,677}, provenance="classic_reference" }
S[10525]={ kind="drop", text="Drop (5 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1060,1492,1493,1494,5618}, provenance="classic_reference" }
S[10529]={ kind="quest", text="Quest (2) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[10531]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,597,660,667,669,670,671,672,674,675,676,677}, provenance="classic_reference" }
S[10533]={ kind="drop", text="Drop (5 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1060,1492,1493,1494,5617}, provenance="classic_reference" }
S[10542]={ kind="drop", text="Drop (4 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1060,1492,1493,5616}, provenance="classic_reference" }
S[10544]={ kind="quest", text="Quest (2) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[10546]={ kind="quest", text="Quest (2) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[10548]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[10552]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[10554]={ kind="drop", text="Drop (4 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1060,1492,1493,5615}, provenance="classic_reference" }
S[10556]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[10558]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[10560]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,667,669,670,672,674,675,676,677,678,679,680}, provenance="classic_reference" }
S[10562]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,667,669,670,672,674,675,676,677,678,679,680}, provenance="classic_reference" }
S[10564]={ kind="drop", text="Drop (6 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1060,1492,1493,5623,7805,7883}, provenance="classic_reference" }
S[10566]={ kind="quest", text="Quest (2) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[10568]={ kind="drop", text="Drop (4 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1060,1492,1493,5615}, provenance="classic_reference" }
S[10570]={ kind="drop", text="Drop (5 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,1045,5623,7805,7883}, provenance="classic_reference" }
S[10572]={ kind="quest", text="Quest (2) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[10574]={ kind="quest", text="Quest (2) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[10619]={ kind="trainer", text="Lehrer (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={7866,7867,29508}, provenance="classic_reference" }
S[10621]={ kind="trainer", text="Lehrer (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={7870,7871,29509}, provenance="classic_reference" }
S[10630]={ kind="trainer", text="Lehrer (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={7868,7869,29507}, provenance="classic_reference" }
S[10632]={ kind="trainer", text="Lehrer (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={7868,7869,29507}, provenance="classic_reference" }
S[10647]={ kind="trainer", text="Lehrer (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={7870,7871,29509}, provenance="classic_reference" }
S[10650]={ kind="trainer", text="Lehrer (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={7866,7867,29508}, provenance="classic_reference" }
S[10840]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2805,13476}, provenance="forever_vendor_checked" }
S[10841]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={2326,2327,2329,2798,3181,3373,4211,4591,5150,5759,5939,5943}, provenance="classic_reference" }
S[11448]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[11449]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[11450]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[11451]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[11453]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,597,660,667,669,670,671,672,674,675,676,677}, provenance="classic_reference" }
S[11458]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={597,660,667,669,670,671,672,696,780,781,782,783}, provenance="classic_reference" }
S[11459]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={5594}, provenance="forever_vendor_checked" }
S[11460]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[11461]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[11464]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,667,669,670,672,674,675,676,677,678,679,680}, provenance="classic_reference" }
S[11465]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[11466]={ kind="drop", text="Drop (5 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1060,1492,1493,1783,1791}, provenance="classic_reference" }
S[11467]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[11468]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,667,669,670,672,674,675,676,677,678,679,680}, provenance="classic_reference" }
S[11472]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,667,669,670,672,674,675,676,677,678,679,680}, provenance="classic_reference" }
S[11473]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={8157,8158}, provenance="forever_vendor_checked" }
S[11476]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={1313,4610}, provenance="forever_vendor_checked" }
S[11477]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={8177,8178}, provenance="forever_vendor_checked" }
S[11478]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[11479]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={5594}, provenance="forever_vendor_checked" }
S[11480]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={5594}, provenance="forever_vendor_checked" }
S[11643]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[12044]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[12045]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12046]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12047]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,98,115,121,122,124,125,127,154,171,202}, provenance="classic_reference" }
S[12048]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12049]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12050]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12052]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3363,3484,3523,3704,4159,4576,4578,9584}, provenance="classic_reference" }
S[12053]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12055]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3363,3484,3523,3704,4159,4576,4578,9584}, provenance="classic_reference" }
S[12056]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,597,660,667,669,670,671,672,674,675,676,677}, provenance="classic_reference" }
S[12059]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,597,660,667,669,670,671,672,674,675,676,677}, provenance="classic_reference" }
S[12060]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,597,660,667,669,670,671,672,674,675,676,677}, provenance="classic_reference" }
S[12061]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12064]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={3005,4168}, provenance="forever_vendor_checked" }
S[12065]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12066]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,597,660,667,669,670,671,672,674,675,676,677}, provenance="classic_reference" }
S[12067]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12069]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12070]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12071]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3363,3484,3523,3704,4159,4576,4578,9584}, provenance="classic_reference" }
S[12072]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12073]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12074]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12075]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={3364,8681}, provenance="forever_vendor_checked" }
S[12076]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3363,3484,3523,3704,4159,4576,4578,9584}, provenance="classic_reference" }
S[12077]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12078]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,667,669,670,672,674,675,676,677,678,679,680}, provenance="classic_reference" }
S[12079]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12080]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={3364,8681}, provenance="forever_vendor_checked" }
S[12081]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2672}, provenance="forever_vendor_checked" }
S[12082]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3363,3484,3523,3704,4159,4576,4578,9584}, provenance="classic_reference" }
S[12084]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,667,669,670,672,674,675,676,677,678,679,680}, provenance="classic_reference" }
S[12085]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={4577,8681}, provenance="forever_vendor_checked" }
S[12086]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[12088]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12089]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={4577,8681}, provenance="forever_vendor_checked" }
S[12091]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={1347,3005}, provenance="forever_vendor_checked" }
S[12092]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[12093]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={4577,8681}, provenance="forever_vendor_checked" }
S[12259]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[12260]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[12584]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[12585]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[12586]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[12587]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,315,397,429,431,462,503}, provenance="classic_reference" }
S[12589]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[12590]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[12591]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[12594]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[12595]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[12596]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,5174,5518,8736,10993,11017,11025,11031,11037}, provenance="classic_reference" }
S[12597]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={8679,9544}, provenance="forever_vendor_checked" }
S[12599]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[12603]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[12607]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,597,660,667,669,670,671,672,674,675,676,677}, provenance="classic_reference" }
S[12609]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[12614]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,597,660,667,669,670,671,672,674,675,676,677}, provenance="classic_reference" }
S[12615]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[12616]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,597,660,667,669,670,671,672,674,675,676,677}, provenance="classic_reference" }
S[12617]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={8678}, provenance="forever_vendor_checked" }
S[12618]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[12619]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[12620]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,667,669,670,672,674,675,676,677,678,679,680}, provenance="classic_reference" }
S[12621]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,5174,5518,8736,10993,11017,11025,11031,11037}, provenance="classic_reference" }
S[12622]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[12624]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2688}, provenance="forever_vendor_checked" }
S[12715]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,8126,8736,8738,11017,11025,11031}, provenance="classic_reference" }
S[12716]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,8736,11017,11025,11031,11037,16667}, provenance="classic_reference" }
S[12717]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,8126,8736,8738,11017,11025,11031}, provenance="classic_reference" }
S[12718]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,8126,8736,8738,11017,11025,11031}, provenance="classic_reference" }
S[12754]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,8126,8736,8738,11017,11025,11031}, provenance="classic_reference" }
S[12755]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,8126,8736,8738,11017,11025,11031}, provenance="classic_reference" }
S[12758]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,8126,8736,8738,11017,11025,11031}, provenance="classic_reference" }
S[12759]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,7406,7944,8736,11017,11025,11031}, provenance="classic_reference" }
S[12760]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,8126,8736,8738,11017,11025,11031}, provenance="classic_reference" }
S[12895]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,7406,7944,8736,11017,11025,11031}, provenance="classic_reference" }
S[12897]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,7406,7944,8736,11017,11025,11031}, provenance="classic_reference" }
S[12899]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,7406,7944,8736,11017,11025,11031}, provenance="classic_reference" }
S[12902]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,7406,7944,8736,11017,11025,11031}, provenance="classic_reference" }
S[12903]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,7406,7944,8736,11017,11025,11031}, provenance="classic_reference" }
S[12905]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,7406,7944,8736,11017,11025,11031}, provenance="classic_reference" }
S[12906]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,7406,7944,8736,11017,11025,11031}, provenance="classic_reference" }
S[12907]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,7406,7944,8736,11017,11025,11031}, provenance="classic_reference" }
S[12908]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,4941,5174,5518,8126,8736,8738,11017,11025,11031}, provenance="classic_reference" }
S[13378]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13380]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,98,115,121,122,124,125,127,154,171,202}, provenance="classic_reference" }
S[13419]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={3954,12043}, provenance="forever_vendor_checked" }
S[13421]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13464]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,98,115,121,122,124,125,127,154,171,202}, provenance="classic_reference" }
S[13485]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13501]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13503]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13522]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={3,48,125,202,203,205,206,210,212,213,215,217}, provenance="classic_reference" }
S[13529]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13536]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={3954,12043}, provenance="forever_vendor_checked" }
S[13538]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13607]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13612]={ kind="drop", text="Drop (5 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1051,1052,1053,1054,1364}, provenance="classic_reference" }
S[13617]={ kind="drop", text="Drop (7 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1200,1210,3834,3919,4028,4029,4030}, provenance="classic_reference" }
S[13620]={ kind="drop", text="Drop (7 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1200,1210,2374,2375,2376,2377,14276}, provenance="classic_reference" }
S[13622]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13626]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13628]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13631]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13635]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13637]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13640]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13642]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13644]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13646]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2381,2821}, provenance="forever_vendor_checked" }
S[13648]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13653]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,314,315,397,412,429,431}, provenance="classic_reference" }
S[13655]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,205,206,210,212,300,314,315,334,397,412,429}, provenance="classic_reference" }
S[13657]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13659]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13661]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13663]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13687]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,522,534,587,588,595}, provenance="classic_reference" }
S[13689]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[13693]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13695]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13698]={ kind="drop", text="Drop (8 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1060,1492,1493,1494,2556,2557,2558,2606}, provenance="classic_reference" }
S[13700]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13702]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13746]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13794]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13815]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13817]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,597,660,667,669,670,671,672,674,675,676,677}, provenance="classic_reference" }
S[13822]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13836]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13841]={ kind="drop", text="Drop (5 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={674,1060,1492,1493,1494}, provenance="classic_reference" }
S[13846]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,597,660,667,669,670,671,672,674,675,676,677}, provenance="classic_reference" }
S[13858]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13868]={ kind="drop", text="Drop (5 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={764,765,766,1081,14448}, provenance="classic_reference" }
S[13882]={ kind="drop", text="Drop (6 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1060,1492,1493,2246,5623,7805}, provenance="classic_reference" }
S[13887]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13890]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13898]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,1045,9024}, provenance="classic_reference" }
S[13905]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13915]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,667,669,670,672,674,675,676,677,678,679,680}, provenance="classic_reference" }
S[13917]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13931]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={989,4229}, provenance="forever_vendor_checked" }
S[13933]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,667,669,670,672,674,675,676,677,678,679,680}, provenance="classic_reference" }
S[13935]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13937]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13939]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13941]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13943]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[13945]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,667,669,670,672,674,675,676,677,678,679,680}, provenance="classic_reference" }
S[13947]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,193,667,669,670,672,674,675,676,677,678,679}, provenance="classic_reference" }
S[13948]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[14293]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[14379]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[14380]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[14807]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[14809]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[14810]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[14930]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[14932]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[15255]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[15292]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,1045,9028}, provenance="classic_reference" }
S[15293]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,1045,11524}, provenance="classic_reference" }
S[15294]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,9554,10043}, provenance="classic_reference" }
S[15295]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,11525}, provenance="classic_reference" }
S[15296]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,9543}, provenance="classic_reference" }
S[15596]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,1045,9025}, provenance="classic_reference" }
S[15628]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={7800}, provenance="classic_reference" }
S[15633]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={6229,6230,6232}, provenance="classic_reference" }
S[15833]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[15853]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={12246}, provenance="forever_vendor_checked" }
S[15855]={ kind="vendor_forever", text="Händler (7 Forever-geprüft)", isBorrowed=true, vendors={734,1148,2810,2821,4879,4897,12245}, provenance="forever_vendor_checked" }
S[15856]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={7947,8145,12246}, provenance="forever_vendor_checked" }
S[15861]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={734,1148,12245}, provenance="forever_vendor_checked" }
S[15863]={ kind="vendor_forever", text="Händler (4 Forever-geprüft)", isBorrowed=true, vendors={989,4879,9636,12245}, provenance="forever_vendor_checked" }
S[15865]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={4897,8150,12246}, provenance="forever_vendor_checked" }
S[15906]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={4879,4897}, provenance="forever_vendor_checked" }
S[15910]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={8150,9636,12245}, provenance="forever_vendor_checked" }
S[15915]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={989,1149,4305}, provenance="forever_vendor_checked" }
S[15933]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={2803,2806,11187}, provenance="forever_vendor_checked" }
S[15935]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2118}, provenance="forever_vendor_checked" }
S[15972]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[15973]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={92,206,212,300,315,503,507,534,587,588,595,597}, provenance="classic_reference" }
S[16153]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1681,1701,3001,3137,3175,3357,3555,4254,4598,5392,5513,6297}, provenance="classic_reference" }
S[16639]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[16640]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[16641]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[16642]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[16643]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[16644]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[16645]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,863,864,865,868,950,1045,1063,1783,1784,1785,1787}, provenance="classic_reference" }
S[16646]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,3136,3355,3478,3557,4258,4596,4888,5164,5511}, provenance="classic_reference" }
S[16647]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,3136,3355,3478,3557,4258,4596,4888,5164,5511}, provenance="classic_reference" }
S[16648]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,863,864,865,868,950,1045,1063,1783,1784,1785,1787}, provenance="classic_reference" }
S[16649]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,3136,3355,3478,3557,4258,4596,4888,5164,5511}, provenance="classic_reference" }
S[16650]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,863,864,865,868,950,1045,1063,1783,1784,1785,1787}, provenance="classic_reference" }
S[16651]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={863,864,865,868,950,1045,1783,1784,1785,1787,1788,1789}, provenance="classic_reference" }
S[16652]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[16653]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[16654]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={863,864,865,868,950,1045,1783,1784,1785,1787,1788,1789}, provenance="classic_reference" }
S[16655]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[16656]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={863,864,865,868,950,1045,1783,1784,1785,1787,1788,1789}, provenance="classic_reference" }
S[16657]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,3136,3355,3478,3557,4258,4596,4888,5164,5511}, provenance="classic_reference" }
S[16658]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,3136,3355,3478,3557,4258,4596,4888,5164,5511}, provenance="classic_reference" }
S[16659]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={863,864,865,868,950,1045,1783,1784,1785,1787,1788,1789}, provenance="classic_reference" }
S[16660]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826}, provenance="classic_reference" }
S[16661]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11278}, provenance="forever_vendor_checked" }
S[16662]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[16663]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,3136,3355,3478,3557,4258,4596,4888,5164,5511}, provenance="classic_reference" }
S[16664]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={38561}, provenance="classic_reference" }
S[16665]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={38561}, provenance="classic_reference" }
S[16667]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[16724]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826,1827}, provenance="classic_reference" }
S[16725]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1801,1802,1804,1805,1808,1812,1813,1816}, provenance="classic_reference" }
S[16726]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={38561}, provenance="classic_reference" }
S[16728]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826,1827}, provenance="classic_reference" }
S[16729]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826,1827}, provenance="classic_reference" }
S[16730]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,3136,3355,3478,3557,4258,4596,4888,5164,5511}, provenance="classic_reference" }
S[16731]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={4368,16072}, provenance="classic_reference" }
S[16732]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={38561}, provenance="classic_reference" }
S[16741]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826,1827}, provenance="classic_reference" }
S[16742]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[16744]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[16745]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[16746]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826,1827}, provenance="classic_reference" }
S[16969]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11278}, provenance="forever_vendor_checked" }
S[16970]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[16971]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11278}, provenance="forever_vendor_checked" }
S[16973]={ kind="quest", text="Quest (2) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[16978]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[16983]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,13721}, provenance="classic_reference" }
S[16984]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,10119}, provenance="classic_reference" }
S[16985]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={13722}, provenance="classic_reference" }
S[16988]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={10438}, provenance="classic_reference" }
S[16990]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={10899}, provenance="classic_reference" }
S[16991]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={9736}, provenance="classic_reference" }
S[16992]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={50129}, provenance="classic_reference" }
S[16993]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={10899}, provenance="classic_reference" }
S[16994]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={9596}, provenance="classic_reference" }
S[16995]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={10997}, provenance="classic_reference" }
S[17180]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[17181]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[17187]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={5594}, provenance="forever_vendor_checked" }
S[17551]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[17552]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[17553]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={4226,4610}, provenance="forever_vendor_checked" }
S[17554]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={3348,5178}, provenance="forever_vendor_checked" }
S[17555]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[17557]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[17559]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={10856,10857,11536}, provenance="forever_vendor_checked" }
S[17560]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={9499}, provenance="forever_vendor_checked" }
S[17561]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11557}, provenance="forever_vendor_checked" }
S[17562]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11278}, provenance="forever_vendor_checked" }
S[17563]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={863,864,865,868,950,1045,1783,1784,1785,1787,1788,1789}, provenance="classic_reference" }
S[17564]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={863,864,865,868,950,1045,1783,1784,1785,1787,1788,1789}, provenance="classic_reference" }
S[17565]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={863,864,865,868,950,1045,1783,1784,1785,1787,1788,1789}, provenance="classic_reference" }
S[17566]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={863,864,865,868,950,1045,1783,1784,1785,1787,1788,1789}, provenance="classic_reference" }
S[17570]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={863,864,865,868,950,1045,1783,1784,1785,1787,1788,1789}, provenance="classic_reference" }
S[17571]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,6201,7106}, provenance="classic_reference" }
S[17572]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[17573]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[17574]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,9262,9264}, provenance="classic_reference" }
S[17575]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,7428}, provenance="classic_reference" }
S[17576]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={15174}, provenance="classic_reference" }
S[17577]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,7437}, provenance="classic_reference" }
S[17578]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,8546,8550}, provenance="classic_reference" }
S[17580]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11278}, provenance="forever_vendor_checked" }
S[17632]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={21432}, provenance="classic_reference" }
S[17634]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826,1827}, provenance="classic_reference" }
S[17635]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={21432}, provenance="classic_reference" }
S[17636]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={17904}, provenance="classic_reference" }
S[17637]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={21643}, provenance="classic_reference" }
S[17638]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={21655}, provenance="classic_reference" }
S[18238]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={8137}, provenance="forever_vendor_checked" }
S[18239]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2664}, provenance="forever_vendor_checked" }
S[18240]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={8137}, provenance="forever_vendor_checked" }
S[18241]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2664}, provenance="forever_vendor_checked" }
S[18242]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2664}, provenance="forever_vendor_checked" }
S[18243]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={8137}, provenance="forever_vendor_checked" }
S[18244]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={8137}, provenance="forever_vendor_checked" }
S[18245]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={7947,8145}, provenance="forever_vendor_checked" }
S[18246]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={7947,8145}, provenance="forever_vendor_checked" }
S[18247]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={7947,8145}, provenance="forever_vendor_checked" }
S[18401]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18402]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18403]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18404]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,863,864,865,868,950,1045,1063,1783,1784,1785,1787}, provenance="classic_reference" }
S[18405]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11189}, provenance="forever_vendor_checked" }
S[18406]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={7940}, provenance="forever_vendor_checked" }
S[18407]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18408]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,1045,5861}, provenance="classic_reference" }
S[18409]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={7940}, provenance="forever_vendor_checked" }
S[18410]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18411]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18412]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,1045,5861}, provenance="classic_reference" }
S[18413]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18414]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18415]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18416]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18417]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11189}, provenance="forever_vendor_checked" }
S[18418]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,7037}, provenance="classic_reference" }
S[18419]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={12022}, provenance="forever_vendor_checked" }
S[18420]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18421]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18422]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,9026}, provenance="classic_reference" }
S[18423]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={7940}, provenance="forever_vendor_checked" }
S[18424]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18434]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,7037}, provenance="classic_reference" }
S[18436]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,7437}, provenance="classic_reference" }
S[18437]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18438]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18439]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={603,863,864,865,868,950,1045,1783,1784,1785,1787,1788}, provenance="classic_reference" }
S[18440]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826}, provenance="classic_reference" }
S[18441]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18442]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18444]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18445]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1800,1802,1804,1805,1808,1812,1813,1816}, provenance="classic_reference" }
S[18446]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18447]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826,1827}, provenance="classic_reference" }
S[18448]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826,1827}, provenance="classic_reference" }
S[18449]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18450]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18451]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18452]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826,1827}, provenance="classic_reference" }
S[18453]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1103,1346,2399,2627,3004,3363,3484,3523,3704,4159,4193,4576}, provenance="classic_reference" }
S[18454]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826,1827}, provenance="classic_reference" }
S[18455]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826,1827}, provenance="classic_reference" }
S[18456]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={10813}, provenance="classic_reference" }
S[18457]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={9264}, provenance="classic_reference" }
S[18458]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1853}, provenance="classic_reference" }
S[18560]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11189}, provenance="forever_vendor_checked" }
S[18629]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={2326,2327,2329,2798,3181,3373,4211,4591,5150,5759,5939,5943}, provenance="classic_reference" }
S[18630]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={2326,2327,2329,2798,3181,3373,4211,4591,5150,5759,5939,5943}, provenance="classic_reference" }
S[19047]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[19048]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={12956}, provenance="forever_vendor_checked" }
S[19049]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={12942,12943}, provenance="forever_vendor_checked" }
S[19050]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11874}, provenance="forever_vendor_checked" }
S[19051]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,1045,6005}, provenance="classic_reference" }
S[19052]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[19053]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={12957}, provenance="forever_vendor_checked" }
S[19054]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={10363}, provenance="classic_reference" }
S[19055]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[19058]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[19059]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,1045,7035}, provenance="classic_reference" }
S[19060]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,1045,5226}, provenance="classic_reference" }
S[19061]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={7852}, provenance="forever_vendor_checked" }
S[19062]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={12958}, provenance="forever_vendor_checked" }
S[19063]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={863,864,865,868,950,1045,1063,1783,1784,1785,1787,1788}, provenance="classic_reference" }
S[19064]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,7025}, provenance="classic_reference" }
S[19065]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[19066]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11189}, provenance="forever_vendor_checked" }
S[19067]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={12942}, provenance="forever_vendor_checked" }
S[19068]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11557}, provenance="forever_vendor_checked" }
S[19070]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={863,864,865,868,950,1045,1783,1784,1785,1787,1788,1789}, provenance="classic_reference" }
S[19071]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[19072]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[19073]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={863,864,865,868,950,1045,1783,1784,1785,1787,1788,1789}, provenance="classic_reference" }
S[19074]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,7440}, provenance="classic_reference" }
S[19075]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,7027}, provenance="classic_reference" }
S[19076]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,9259}, provenance="classic_reference" }
S[19077]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={12957}, provenance="forever_vendor_checked" }
S[19078]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,7158}, provenance="classic_reference" }
S[19079]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,6138}, provenance="classic_reference" }
S[19080]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11557}, provenance="forever_vendor_checked" }
S[19081]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={863,864,865,868,950,1045,1783,1784,1785,1787,1788,1789}, provenance="classic_reference" }
S[19082]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={12941}, provenance="forever_vendor_checked" }
S[19083]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[19084]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12959}, provenance="classic_reference" }
S[19085]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={9499}, provenance="classic_reference" }
S[19086]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,2644}, provenance="classic_reference" }
S[19087]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,7441}, provenance="classic_reference" }
S[19088]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={12956}, provenance="forever_vendor_checked" }
S[19089]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,6146}, provenance="classic_reference" }
S[19090]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,6144}, provenance="classic_reference" }
S[19091]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[19092]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[19094]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={8898}, provenance="classic_reference" }
S[19095]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1813}, provenance="classic_reference" }
S[19097]={ kind="drop", text="Drop (4 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12959}, provenance="classic_reference" }
S[19098]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[19100]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={7029}, provenance="classic_reference" }
S[19101]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={9260}, provenance="classic_reference" }
S[19102]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[19103]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[19104]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={7438}, provenance="classic_reference" }
S[19107]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={8903}, provenance="classic_reference" }
S[19567]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[19666]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[19667]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[19668]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[19669]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[19788]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[19790]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={5175}, provenance="forever_vendor_checked" }
S[19791]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={5175}, provenance="forever_vendor_checked" }
S[19792]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[19793]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,863,864,865,868,950,1045,1063,1783,1784,1785,1787}, provenance="classic_reference" }
S[19794]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[19795]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={11185,260565}, provenance="forever_vendor_checked" }
S[19796]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,8897}, provenance="classic_reference" }
S[19799]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,8920}, provenance="classic_reference" }
S[19800]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,5174,5518,8736,10993,11017,11025,11031,11037}, provenance="classic_reference" }
S[19814]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={11185,260565}, provenance="forever_vendor_checked" }
S[19815]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11185}, provenance="forever_vendor_checked" }
S[19819]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,10426}, provenance="classic_reference" }
S[19825]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[19830]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={35826}, provenance="classic_reference" }
S[19831]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826,1827}, provenance="classic_reference" }
S[19833]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={8561}, provenance="classic_reference" }
S[20008]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[20009]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,863,864,865,868,950,1045,1063,1783,1784,1785,1787}, provenance="classic_reference" }
S[20010]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,7372}, provenance="classic_reference" }
S[20011]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1802,1804,1805,1808,1812,1813,1816,1826}, provenance="classic_reference" }
S[20012]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[20013]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[20014]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[20015]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={12022}, provenance="forever_vendor_checked" }
S[20016]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[20017]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={4229,4561}, provenance="forever_vendor_checked" }
S[20020]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,863,864,865,868,950,1045,1063,1783,1784,1785,1787}, provenance="classic_reference" }
S[20023]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[20024]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={863,864,865,868,950,1045,1063,1783,1784,1785,1787,1788}, provenance="classic_reference" }
S[20025]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1410,1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826}, provenance="classic_reference" }
S[20026]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={11189}, provenance="classic_reference" }
S[20028]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1317,3011,3345,3606,4213,4616,5157,5695,7949,11072,11073,11074}, provenance="classic_reference" }
S[20029]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,7524}, provenance="classic_reference" }
S[20030]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,10317}, provenance="classic_reference" }
S[20031]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={9216}, provenance="classic_reference" }
S[20032]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={10499}, provenance="classic_reference" }
S[20033]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,10398,16810}, provenance="classic_reference" }
S[20034]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={4494,9451}, provenance="classic_reference" }
S[20035]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={10469}, provenance="classic_reference" }
S[20036]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={10422}, provenance="classic_reference" }
S[20051]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={12022}, provenance="forever_vendor_checked" }
S[20201]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={514,1241,2836,2998,3136,3174,3355,3478,3557,4258,4596,4888}, provenance="classic_reference" }
S[20626]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={8139}, provenance="forever_vendor_checked" }
S[20648]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[20649]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[20650]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[20848]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={12944}, provenance="forever_vendor_checked" }
S[20849]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={12944}, provenance="forever_vendor_checked" }
S[20853]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[20854]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[20855]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[20872]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[20873]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[20874]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[20876]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[20890]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[20897]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[20916]={ kind="vendor_forever", text="Händler (9 Forever-geprüft)", isBorrowed=true, vendors={2383,2664,3178,3333,4307,4574,5162,12033,12962}, provenance="forever_vendor_checked" }
S[21143]={ kind="vendor_forever", text="Händler (5 Forever-geprüft)", isBorrowed=true, vendors={13420,13429,13432,13433,13435}, provenance="forever_vendor_checked" }
S[21144]={ kind="vendor_forever", text="Händler (5 Forever-geprüft)", isBorrowed=true, vendors={13420,13429,13432,13433,13435}, provenance="forever_vendor_checked" }
S[21161]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[21175]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1355,1382,1430,1699,2818,3026,3067,3087,3399,4210,4552,4894}, provenance="classic_reference" }
S[21913]={ kind="drop", text="Drop (6 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={445,1060,1200,1492,1493,1494}, provenance="classic_reference" }
S[21923]={ kind="drop", text="Drop (6 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1060,1200,1492,1493,1494,8598}, provenance="classic_reference" }
S[21931]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[21940]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[21943]={ kind="drop", text="Drop (6 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1060,1200,1492,1493,1494,7856}, provenance="classic_reference" }
S[21945]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[22331]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1385,1632,3007,3069,3365,3549,3605,3703,3967,4212,4588,5127}, provenance="classic_reference" }
S[22480]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={4782,7733,8125}, provenance="forever_vendor_checked" }
S[22711]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2699}, provenance="forever_vendor_checked" }
S[22727]={ kind="drop", text="Drop (7 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={11982,11988,12056,12057,12118,12259,12264}, provenance="classic_reference" }
S[22732]={ kind="drop", text="Drop (7 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={11982,11988,12056,12057,12118,12259,12264}, provenance="classic_reference" }
S[22749]={ kind="drop", text="Drop (7 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={11982,11988,12056,12057,12118,12259,12264}, provenance="classic_reference" }
S[22750]={ kind="drop", text="Drop (7 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={11982,11988,12056,12057,12118,12259,12264}, provenance="classic_reference" }
S[22757]={ kind="drop", text="Drop (7 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={11982,11988,12056,12057,12118,12259,12264}, provenance="classic_reference" }
S[22759]={ kind="drop", text="Drop (7 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={11982,11988,12056,12057,12118,12259,12264}, provenance="classic_reference" }
S[22761]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,14354}, provenance="classic_reference" }
S[22793]={ kind="drop", text="Drop (7 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={11982,11988,12056,12057,12118,12259,12264}, provenance="classic_reference" }
S[22795]={ kind="drop", text="Drop (7 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={11982,11988,12056,12057,12118,12259,12264}, provenance="classic_reference" }
S[22797]={ kind="drop", text="Drop (7 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={11982,11988,12056,12057,12118,12259,12264}, provenance="classic_reference" }
S[22808]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1215,1386,1470,2132,2391,2837,3009,3184,3347,3603,3964,4160}, provenance="classic_reference" }
S[22866]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={16591}, provenance="classic_reference" }
S[22867]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={16591}, provenance="classic_reference" }
S[22868]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={16591}, provenance="classic_reference" }
S[22869]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={16591}, provenance="classic_reference" }
S[22870]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={16591}, provenance="classic_reference" }
S[22902]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14371}, provenance="forever_vendor_checked" }
S[22921]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={16591}, provenance="classic_reference" }
S[22922]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={16591}, provenance="classic_reference" }
S[22923]={ kind="drop", text="Drop (4 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={11448,11450,14351,16591}, provenance="classic_reference" }
S[22926]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={16591}, provenance="classic_reference" }
S[22927]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={16591}, provenance="classic_reference" }
S[22928]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={16591}, provenance="classic_reference" }
S[22967]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={14401}, provenance="classic_reference" }
S[23066]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={3413}, provenance="forever_vendor_checked" }
S[23067]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={1304,5175}, provenance="forever_vendor_checked" }
S[23068]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={2838,3495}, provenance="forever_vendor_checked" }
S[23069]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={8131,260566}, provenance="forever_vendor_checked" }
S[23070]={ kind="trainer", text="Lehrer (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={1676,1702,3290,3494,4941,5174,5518,8736,10993,11017,11025,11031}, provenance="classic_reference" }
S[23071]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={2685}, provenance="forever_vendor_checked" }
S[23077]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={11185}, provenance="classic_reference" }
S[23078]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,1045,9499}, provenance="classic_reference" }
S[23079]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={16577}, provenance="classic_reference" }
S[23080]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={11185}, provenance="classic_reference" }
S[23081]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1045,10264}, provenance="classic_reference" }
S[23082]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={10426}, provenance="classic_reference" }
S[23096]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,1045,8920}, provenance="classic_reference" }
S[23129]={ kind="drop", text="Drop (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,1045,8920}, provenance="classic_reference" }
S[23190]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={3366,5128}, provenance="forever_vendor_checked" }
S[23399]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={4225}, provenance="forever_vendor_checked" }
S[23507]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14637}, provenance="forever_vendor_checked" }
S[23628]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11557}, provenance="forever_vendor_checked" }
S[23629]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11557}, provenance="forever_vendor_checked" }
S[23632]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={10856,10857,11536}, provenance="forever_vendor_checked" }
S[23633]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={10856,10857,11536}, provenance="forever_vendor_checked" }
S[23636]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[23637]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[23638]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[23639]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[23650]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[23652]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[23653]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[23662]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11557}, provenance="forever_vendor_checked" }
S[23663]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11557}, provenance="forever_vendor_checked" }
S[23664]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={10856,10857,11536}, provenance="forever_vendor_checked" }
S[23665]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={10856,10857,11536}, provenance="forever_vendor_checked" }
S[23666]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={12944}, provenance="forever_vendor_checked" }
S[23667]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={12944}, provenance="forever_vendor_checked" }
S[23703]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11557}, provenance="forever_vendor_checked" }
S[23704]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11557}, provenance="forever_vendor_checked" }
S[23705]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={10856,10857,11536}, provenance="forever_vendor_checked" }
S[23706]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={10856,10857,11536}, provenance="forever_vendor_checked" }
S[23707]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[23708]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[23709]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[23710]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[23787]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={10856,10857,11536}, provenance="forever_vendor_checked" }
S[23799]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[23800]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11557}, provenance="forever_vendor_checked" }
S[23801]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={10856,10857,11536}, provenance="forever_vendor_checked" }
S[23802]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=true, vendors={10856,10857,11536}, provenance="forever_vendor_checked" }
S[23803]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[23804]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[24091]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24092]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24093]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24121]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24122]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24123]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24124]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24125]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24136]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24137]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24138]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24139]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24140]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24141]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24356]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24357]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24365]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24366]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24367]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24368]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[24399]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={12944}, provenance="classic_reference" }
S[24418]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={4879}, provenance="forever_vendor_checked" }
S[24654]={ kind="trainer", text="Lehrer (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={7866,7867,29508}, provenance="classic_reference" }
S[24655]={ kind="trainer", text="Lehrer (3 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, trainers={7866,7867,29508}, provenance="classic_reference" }
S[24703]={ kind="unavailable", text="Nicht in Forever", isBorrowed=true, vendors={15293}, provenance="classic_reference" }
S[24846]={ kind="unavailable", text="Nicht in Forever", isBorrowed=true, vendors={15293}, provenance="classic_reference" }
S[24847]={ kind="unavailable", text="Nicht in Forever", isBorrowed=true, vendors={15293}, provenance="classic_reference" }
S[24848]={ kind="unavailable", text="Nicht in Forever", isBorrowed=true, vendors={15293}, provenance="classic_reference" }
S[24849]={ kind="unavailable", text="Nicht in Forever", isBorrowed=true, vendors={15293}, provenance="classic_reference" }
S[24850]={ kind="unavailable", text="Nicht in Forever", isBorrowed=true, vendors={15293}, provenance="classic_reference" }
S[24851]={ kind="unavailable", text="Nicht in Forever", isBorrowed=true, vendors={15293}, provenance="classic_reference" }
S[24901]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={11881}, provenance="classic_reference" }
S[24902]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[24903]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[24912]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[24913]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[24914]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[24940]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={777}, provenance="forever_vendor_checked" }
S[25072]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={21432}, provenance="classic_reference" }
S[25073]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={15263,15275,15276,15299,15339,15340,15341,15348,15369,15370,15509,15510}, provenance="classic_reference" }
S[25074]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={15263,15275,15276,15299,15339,15340,15341,15348,15369,15370,15509,15510}, provenance="classic_reference" }
S[25078]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={15263,15275,15276,15299,15339,15340,15341,15348,15369,15370,15509,15510}, provenance="classic_reference" }
S[25079]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={15263,15275,15276,15299,15339,15340,15341,15348,15369,15370,15509,15510}, provenance="classic_reference" }
S[25080]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={21643}, provenance="classic_reference" }
S[25081]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={15419}, provenance="forever_vendor_checked" }
S[25082]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={15419}, provenance="forever_vendor_checked" }
S[25083]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={17904}, provenance="classic_reference" }
S[25084]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={17585,17657}, provenance="classic_reference" }
S[25086]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={21655}, provenance="classic_reference" }
S[25124]={ kind="vendor_forever", text="Händler (10 Forever-geprüft)", isBorrowed=true, vendors={1318,3012,3346,4228,4617,5158,5757,5758,15419,257020}, provenance="forever_vendor_checked" }
S[25125]={ kind="vendor_forever", text="Händler (10 Forever-geprüft)", isBorrowed=true, vendors={1318,3012,3346,4228,4617,5158,5757,5758,15419,257020}, provenance="forever_vendor_checked" }
S[25126]={ kind="vendor_forever", text="Händler (10 Forever-geprüft)", isBorrowed=true, vendors={1318,3012,3346,4228,4617,5158,5757,5758,15419,257020}, provenance="forever_vendor_checked" }
S[25127]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={15419}, provenance="forever_vendor_checked" }
S[25128]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={15419}, provenance="forever_vendor_checked" }
S[25129]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[25130]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14921}, provenance="forever_vendor_checked" }
S[25146]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={12944}, provenance="forever_vendor_checked" }
S[25659]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[25704]={ kind="vendor_forever", text="Händler (16 Forever-geprüft)", isBorrowed=true, vendors={2381,2397,2664,3027,3085,3400,4223,4265,4553,5160,5483,12033}, provenance="forever_vendor_checked" }
S[25954]={ kind="vendor_forever", text="Händler (16 Forever-geprüft)", isBorrowed=true, vendors={2381,2397,2664,3027,3085,3400,4223,4265,4553,5160,5483,12033}, provenance="forever_vendor_checked" }
S[26085]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=true, vendors={6568,260570}, provenance="forever_vendor_checked" }
S[26087]={ kind="drop", text="Drop (8 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={11982,11988,12056,12057,12118,12259,12264,12397}, provenance="classic_reference" }
S[26277]={ kind="drop", text="Drop (5 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={193,1045,5844,5846,8637}, provenance="classic_reference" }
S[26279]={ kind="drop", text="Drop (2 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={14454,14457}, provenance="classic_reference" }
S[26403]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={15909}, provenance="classic_reference" }
S[26407]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={15909}, provenance="classic_reference" }
S[26416]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[26417]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[26418]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[26420]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[26421]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[26422]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[26423]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[26424]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[26425]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[26426]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[26427]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[26428]={ kind="container", text="Behälter (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, provenance="classic_reference" }
S[26442]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={15909}, provenance="classic_reference" }
S[26443]={ kind="quest", text="Quest (1) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={15909}, provenance="classic_reference" }
S[27585]={ kind="unavailable", text="Nicht in Forever", isBorrowed=true, vendors={15176}, provenance="classic_reference" }
S[27586]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={15471}, provenance="classic_reference" }
S[27587]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={15263}, provenance="classic_reference" }
S[27588]={ kind="unavailable", text="Nicht in Forever", isBorrowed=true, vendors={15176}, provenance="classic_reference" }
S[27589]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={15340}, provenance="classic_reference" }
S[27590]={ kind="vendor_classic", text="Händler (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, vendors={15471}, provenance="classic_reference" }
S[27658]={ kind="vendor_forever", text="Händler (10 Forever-geprüft)", isBorrowed=true, vendors={1318,3012,3346,4228,4617,5158,5757,5758,15419,257020}, provenance="forever_vendor_checked" }
S[27659]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={15419}, provenance="forever_vendor_checked" }
S[27660]={ kind="drop", text="Drop (1 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={11487}, provenance="classic_reference" }
S[27724]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={15179}, provenance="forever_vendor_checked" }
S[27725]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={15179}, provenance="forever_vendor_checked" }
S[27829]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826,1827}, provenance="classic_reference" }
S[27830]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826,1827}, provenance="classic_reference" }
S[27832]={ kind="drop", text="Drop (12 NPCs) (Vanilla-Quelle, unbestätigt)", isBorrowed=true, drops={1788,1789,1795,1796,1802,1804,1808,1812,1813,1816,1826,1827}, provenance="classic_reference" }
S[27837]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={11557}, provenance="forever_vendor_checked" }
S[28210]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={15179}, provenance="forever_vendor_checked" }
S[28327]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={14828}, provenance="forever_vendor_checked" }
S[28461]={ kind="unavailable", text="Nicht in Forever", isBorrowed=true, vendors={15176}, provenance="classic_reference" }
S[28462]={ kind="unavailable", text="Nicht in Forever", isBorrowed=true, vendors={15176}, provenance="classic_reference" }
S[28463]={ kind="unavailable", text="Nicht in Forever", isBorrowed=true, vendors={15176}, provenance="classic_reference" }
S[28472]={ kind="unavailable", text="Nicht in Forever", isBorrowed=true, vendors={15293}, provenance="classic_reference" }
S[28473]={ kind="unavailable", text="Nicht in Forever", isBorrowed=true, vendors={15293}, provenance="classic_reference" }
S[28474]={ kind="unavailable", text="Nicht in Forever", isBorrowed=true, vendors={15293}, provenance="classic_reference" }
S[28480]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={15179}, provenance="forever_vendor_checked" }
S[28481]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={15179}, provenance="forever_vendor_checked" }
S[28482]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=true, vendors={15179}, provenance="forever_vendor_checked" }
S[1229737]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[1245246]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[1245250]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[1245287]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[1245320]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[1245321]={ kind="trainer_default", text="Mit Beruf erlernt", isBorrowed=false, provenance="classic_reference" }
S[2671]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[8366]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[8368]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[9942]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[9957]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[9972]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[9979]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[9980]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[10550]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[12063]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={253139}, provenance="forever_vendor_checked" }
S[13262]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[16960]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[16965]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[16967]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[16980]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[16986]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[16987]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[19093]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[19106]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[19435]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[28219]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[28220]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[28221]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[28222]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[28223]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[28224]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[427061]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[428424]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[429348]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[430397]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[431362]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[435841]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[435848]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[435906]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[435910]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[435956]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[435958]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[435960]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[435964]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[435966]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[439120]={ kind="quest", text="Quest (1)", isBorrowed=false, provenance="classic_reference" }
S[439122]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[439124]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[439126]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[439128]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[439130]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[439132]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[446179]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[446188]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[446191]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[460460]={ kind="quest", text="Quest (1)", isBorrowed=false, provenance="classic_reference" }
S[461647]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[461651]={ kind="quest", text="Quest (1)", isBorrowed=false, provenance="classic_reference" }
S[461653]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[461667]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[461669]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[461671]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[461675]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[461690]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[461710]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[461712]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[461714]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[461716]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[461718]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[461730]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[461733]={ kind="quest", text="Quest (1)", isBorrowed=false, provenance="classic_reference" }
S[461735]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[461737]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[461739]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[461743]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[470349]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213481]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213484]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213490]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213492]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213498]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213500]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213502]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213504]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213506]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213573]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213576]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213578]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213586]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213588]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213622]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1213626]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1213643]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213646]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213709]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213711]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213715]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213746]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1213748]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1214137]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1214145]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1214257]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1214270]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1214274]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1214309]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1215507]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1217207]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1219579]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1219580]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1219587]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1220624]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1221012]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1223787]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1223789]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1223791]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1224631]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1224632]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1224633]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1224635]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1224636]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1224637]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1224638]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1224639]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1226206]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1226207]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1226208]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1226209]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1226210]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1226211]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1226212]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1226213]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1228088]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1230171]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1230656]={ kind="quest", text="Quest (2)", isBorrowed=false, provenance="classic_reference" }
S[1244431]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1244432]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1244433]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1244436]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={266901}, provenance="forever_vendor_checked" }
S[1248460]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={253139}, provenance="forever_vendor_checked" }
S[1248498]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={253139,253140}, provenance="forever_vendor_checked" }
S[1248607]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248636]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248640]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248645]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248650]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248661]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248665]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248703]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248739]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248745]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248748]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248752]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248754]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248755]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248757]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248760]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248805]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1248974]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1249006]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1249015]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1249019]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1249057]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1249058]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1249059]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1249060]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1249061]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1249064]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1249069]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1249070]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1249071]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1249128]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1249152]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1249154]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }
S[1249634]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1249963]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248198,256731}, provenance="forever_vendor_checked" }
S[1249964]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248198,256731}, provenance="forever_vendor_checked" }
S[1249965]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248198,256731}, provenance="forever_vendor_checked" }
S[1249966]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248198,256731}, provenance="forever_vendor_checked" }
S[1249967]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248198,256731}, provenance="forever_vendor_checked" }
S[1249968]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248198,256731}, provenance="forever_vendor_checked" }
S[1250148]={ kind="quest", text="Quest (2)", isBorrowed=false, provenance="classic_reference" }
S[1250154]={ kind="quest", text="Quest (1)", isBorrowed=false, provenance="classic_reference" }
S[1250777]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250778]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250780]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250782]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250784]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250785]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250786]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250787]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250789]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250790]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250791]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250792]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250794]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250796]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250797]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250799]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250800]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1250801]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1251731]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1251732]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={253139}, provenance="forever_vendor_checked" }
S[1251734]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1251737]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1251738]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={253139}, provenance="forever_vendor_checked" }
S[1251740]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1251743]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1251747]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1251748]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1251749]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1251751]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1251752]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248196,256729}, provenance="forever_vendor_checked" }
S[1252229]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1252230]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1252231]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1252252]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252253]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252254]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252255]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252256]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252257]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252258]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252259]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252260]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252261]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252262]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252263]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252264]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252265]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252266]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252267]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252268]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252269]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252270]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252271]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252272]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252273]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252274]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252275]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252276]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252277]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252278]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252279]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252280]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252281]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252287]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={253139}, provenance="forever_vendor_checked" }
S[1252305]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1252306]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1252307]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1252308]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1252309]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1252310]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252311]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252312]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252313]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252314]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252315]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252316]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252317]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252318]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252319]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252320]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252321]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252322]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252323]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252324]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252325]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252326]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252327]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252328]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252329]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252330]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252331]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252332]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252333]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252334]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252344]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252345]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252346]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252355]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={253139}, provenance="forever_vendor_checked" }
S[1252357]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={259860}, provenance="forever_vendor_checked" }
S[1252362]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252363]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1252365]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={266901}, provenance="forever_vendor_checked" }
S[1252368]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1254965]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={7854}, provenance="forever_vendor_checked" }
S[1254966]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1254974]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={266901}, provenance="forever_vendor_checked" }
S[1254982]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1254983]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1254984]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1254985]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1254994]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1254995]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1254996]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1254997]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255000]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255001]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255002]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255003]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255004]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255005]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255006]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255007]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255024]={ kind="quest", text="Quest (1)", isBorrowed=false, provenance="classic_reference" }
S[1255030]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={266901}, provenance="forever_vendor_checked" }
S[1255031]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255032]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255033]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255034]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255035]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255043]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255044]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255045]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255046]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255047]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255050]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255051]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255052]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255053]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255054]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255055]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255056]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255057]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255058]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255059]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255065]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255066]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255067]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255068]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255069]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255070]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255071]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255073]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255074]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={253139}, provenance="forever_vendor_checked" }
S[1255075]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={258306}, provenance="forever_vendor_checked" }
S[1255076]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={258306}, provenance="forever_vendor_checked" }
S[1255077]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={258306}, provenance="forever_vendor_checked" }
S[1255078]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={258306}, provenance="forever_vendor_checked" }
S[1255079]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={258306}, provenance="forever_vendor_checked" }
S[1255080]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={258306}, provenance="forever_vendor_checked" }
S[1255081]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={258306}, provenance="forever_vendor_checked" }
S[1255082]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255083]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255084]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255085]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255086]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255087]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255095]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=false, vendors={3005,4225,7854}, provenance="forever_vendor_checked" }
S[1255096]={ kind="vendor_forever", text="Händler (3 Forever-geprüft)", isBorrowed=false, vendors={3005,4225,7854}, provenance="forever_vendor_checked" }
S[1255097]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255098]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255099]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255100]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255101]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255102]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255104]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255105]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255106]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255107]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255108]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255109]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255116]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255117]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255118]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255119]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255120]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255121]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255123]={ kind="vendor_forever", text="Händler (7 Forever-geprüft)", isBorrowed=false, vendors={3005,3366,4225,4589,5128,5565,7854}, provenance="forever_vendor_checked" }
S[1255124]={ kind="vendor_forever", text="Händler (7 Forever-geprüft)", isBorrowed=false, vendors={3005,3366,4225,4589,5128,5565,7854}, provenance="forever_vendor_checked" }
S[1255125]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255126]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255127]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255128]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255129]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255130]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255137]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255138]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255139]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255140]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255141]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255142]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248201,256734}, provenance="forever_vendor_checked" }
S[1255143]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={258306}, provenance="forever_vendor_checked" }
S[1255144]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={258306}, provenance="forever_vendor_checked" }
S[1255145]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={258306}, provenance="forever_vendor_checked" }
S[1255146]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={258306}, provenance="forever_vendor_checked" }
S[1257013]={ kind="vendor_forever", text="Händler (34 Forever-geprüft)", isBorrowed=false, vendors={1347,1454,1474,1672,2394,2668,2669,2670,3005,3091,3096,3364}, provenance="forever_vendor_checked" }
S[1257017]={ kind="vendor_forever", text="Händler (34 Forever-geprüft)", isBorrowed=false, vendors={1347,1454,1474,1672,2394,2668,2669,2670,3005,3091,3096,3364}, provenance="forever_vendor_checked" }
S[1257368]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257369]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257370]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257371]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257372]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257373]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257374]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257375]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257382]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257383]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257384]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257385]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257386]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257387]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257388]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257389]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257390]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257391]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257392]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257393]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257400]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257401]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257402]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257403]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257404]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257405]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257406]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257407]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257408]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257409]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257410]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257411]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257412]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={253139}, provenance="forever_vendor_checked" }
S[1257419]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257420]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257421]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257422]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257423]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257424]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257426]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257427]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257428]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257429]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257430]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257431]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257436]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257437]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257438]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257439]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257440]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257441]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257443]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257444]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257445]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257447]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257448]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257449]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257450]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257451]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257452]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257453]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257454]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257455]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257456]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257457]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257458]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257459]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257460]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257461]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257465]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257466]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257467]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257468]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257469]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257470]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257471]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257473]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257474]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257475]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257476]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257477]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257478]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1257479]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257480]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257481]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257482]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257483]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257484]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248202,256735}, provenance="forever_vendor_checked" }
S[1257487]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={266901}, provenance="forever_vendor_checked" }
S[1259342]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1259345]={ kind="quest", text="Quest (1)", isBorrowed=false, provenance="classic_reference" }
S[1259347]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1263034]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1263041]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1266893]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1266905]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1266906]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1266907]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1266908]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1266909]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1266912]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1266914]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1266919]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1266920]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1266923]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1266924]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1266925]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1266935]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1266936]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={266901}, provenance="forever_vendor_checked" }
S[1266937]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1266938]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1266940]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1270633]={ kind="quest", text="Quest (1)", isBorrowed=false, provenance="classic_reference" }
S[1270635]={ kind="quest", text="Quest (1)", isBorrowed=false, provenance="classic_reference" }
S[1286792]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={253139}, provenance="forever_vendor_checked" }
S[1286796]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={253139}, provenance="forever_vendor_checked" }
S[1292920]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292921]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292923]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292924]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292925]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292926]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292927]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292928]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292929]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292930]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292931]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292932]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292933]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292934]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292935]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292936]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292937]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292938]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292939]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292940]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292941]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292942]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292943]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292944]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292945]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292946]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292947]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292948]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292949]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292950]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292951]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292952]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292953]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292954]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292955]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292956]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292957]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292958]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292959]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292960]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292961]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292962]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292963]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292964]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292965]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292966]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292967]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292968]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292969]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292970]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292971]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292972]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292973]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292974]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292975]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292976]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292977]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292978]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292979]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292980]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292981]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292982]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292983]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292984]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292985]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292986]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292987]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1292988]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1295805]={ kind="quest", text="Quest (1)", isBorrowed=false, provenance="classic_reference" }
S[1295834]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={259860}, provenance="forever_vendor_checked" }
S[1297120]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={15179}, provenance="forever_vendor_checked" }
S[1297121]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={15179}, provenance="forever_vendor_checked" }
S[1297122]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={15179}, provenance="forever_vendor_checked" }
S[1297123]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={15179}, provenance="forever_vendor_checked" }
S[1297124]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={15179}, provenance="forever_vendor_checked" }
S[1297125]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={15179}, provenance="forever_vendor_checked" }
S[1297138]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={15176}, provenance="forever_vendor_checked" }
S[1297139]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={15176}, provenance="forever_vendor_checked" }
S[1297140]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={15176}, provenance="forever_vendor_checked" }
S[1297141]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={15176}, provenance="forever_vendor_checked" }
S[1297142]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={15176}, provenance="forever_vendor_checked" }
S[1297143]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={15176}, provenance="forever_vendor_checked" }
S[1299914]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1299915]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1299916]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1299917]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264797}, provenance="forever_vendor_checked" }
S[1301421]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301422]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301423]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301424]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301425]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301426]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301427]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301428]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301429]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301430]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301431]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301432]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301433]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301434]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301435]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301436]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301437]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301438]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301439]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301440]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301441]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301442]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301443]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301444]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301445]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301446]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301447]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301448]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301449]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301450]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301451]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301452]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301453]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301454]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301455]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301456]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301457]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301458]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301459]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301460]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301461]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301462]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301463]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301464]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301465]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301466]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301468]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301469]={ kind="unknown", text="Unbekannt", isBorrowed=false, provenance="classic_reference" }
S[1301526]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264078}, provenance="forever_vendor_checked" }
S[1301527]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264078}, provenance="forever_vendor_checked" }
S[1301528]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264078}, provenance="forever_vendor_checked" }
S[1301529]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264078}, provenance="forever_vendor_checked" }
S[1301530]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264078}, provenance="forever_vendor_checked" }
S[1301531]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264078}, provenance="forever_vendor_checked" }
S[1301532]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264078}, provenance="forever_vendor_checked" }
S[1301533]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={264078}, provenance="forever_vendor_checked" }
S[1301534]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={32287}, provenance="forever_vendor_checked" }
S[1301535]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={32287}, provenance="forever_vendor_checked" }
S[1301536]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={32287}, provenance="forever_vendor_checked" }
S[1301537]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={32287}, provenance="forever_vendor_checked" }
S[1301538]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={32287}, provenance="forever_vendor_checked" }
S[1301539]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={32287}, provenance="forever_vendor_checked" }
S[1301540]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={32287}, provenance="forever_vendor_checked" }
S[1301541]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={32287}, provenance="forever_vendor_checked" }
S[1302161]={ kind="quest", text="Quest (1)", isBorrowed=false, provenance="classic_reference" }
S[1302598]={ kind="quest", text="Quest (2)", isBorrowed=false, provenance="classic_reference" }
S[1302604]={ kind="vendor_forever", text="Händler (1 Forever-geprüft)", isBorrowed=false, vendors={4225}, provenance="forever_vendor_checked" }
S[1308178]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1308179]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1308180]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1308183]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1308184]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1308185]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1308186]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1317958]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1317959]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1317960]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1317961]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248200,256733}, provenance="forever_vendor_checked" }
S[1317962]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1317963]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1317964]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248197,256730}, provenance="forever_vendor_checked" }
S[1328948]={ kind="vendor_forever", text="Händler (2 Forever-geprüft)", isBorrowed=false, vendors={248199,256732}, provenance="forever_vendor_checked" }

ns.ProfessionRecipeSources.count = 1867

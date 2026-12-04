-- RollAway - Data/Delves.lua
-- Delve definitions, indexed by season number: RA.DELVES[seasonNumber].
-- Add a new season by appending RA.DELVES[n] = { ... } below.

_G["RollAway"] = _G["RollAway"] or {}
local RA = _G["RollAway"]

RA.DELVES = RA.DELVES or {}

-- Season 1 delves
RA.DELVES[1] = {
    { key = "academic_unrest",       mapID = 2933 },
    { key = "shadow_enclave",        mapID = 2952 },
    { key = "parhelion_plaza",       mapID = 2953 },
    { key = "grufts_twilight_blade", mapID = 2961 },
    { key = "atal_aman",             mapID = 2962 },
    { key = "the_grudge_pit",        mapID = 2963 },
    { key = "gulf_of_memory",        mapID = 2964 },
    { key = "sunkiller_sanctum",     mapID = 2965 },
    { key = "torments_rise",         mapID = 2966, nemesis = true, removedAfterS1 = true }, -- Nemesis Delve; removed from the game pool as of Season 2 (12.1)
    { key = "shadowguard_point",     mapID = 2979 },
    { key = "the_darkway",           mapID = 3003 },
}

-- Season 2 delves (12.1)
RA.DELVES[2] = {
    { key = "ring_of_glory",    mapID = 3077 },
    { key = "gnarldor_isle",    mapID = 3038 },
    -- Venomfall Deeps (Nemesis Delve); mapID 3079 per wago.tools, not yet confirmed in game
    { key = "venomfall_deeps", mapID = 3079, nemesis = true },
    -- Labyrinth of Kindo'jan (12.1.5) – mega-delve; confirmed on the 12.1.5 PTR:
    -- instanceType "scenario", instanceID 3043, difficultyID 208
    { key = "labyrinth_of_kindojan", mapID = 3043, patch = "12.1.5" },
}

-- Season 3 delves (12.2), from wago.tools build 71269 (Map: scenario maps new in 12.2 with
-- the delve flags). Coreway Descent also has a delve scenario (type 8, like Kindo'jan);
-- The Letting Chamber (Silvermoon City) has none yet: confirm in game.
RA.DELVES[3] = {
    { key = "coreway_descent", mapID = 3097 },
    -- The Letting Chamber: presumably the S3 Nemesis Delve (user); no entrance found on the PTR yet
    { key = "letting_chamber", mapID = 3153, nemesis = true },
}

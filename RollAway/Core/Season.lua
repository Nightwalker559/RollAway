-- RollAway - Core/Season.lua
-- Questions about the running season: the addon's own season data (RA.DUNGEONS, Data/) and
-- the game's current season, read from the Encounter Journal. Loads after Core/Helpers.lua.

local RA = _G["RollAway"]

-- The dungeons of RA.ACTIVE_SEASON (Data/Dungeons.lua); never nil.
function RA.GetActiveSeasonDungeons()
    return RA.DUNGEONS[RA.ACTIVE_SEASON] or {}
end

-- DB table (RollAwayDBChar) with the auto-pass checkboxes of each season's dungeons.
local DUNGEON_DB_FIELDS = { [1] = "dungeons", [2] = "dungeons_s2", [3] = "dungeons_s3" }

local activeDungeonKeys  -- [key] = true for the active season's dungeons, built on first use

local function ActiveDungeonKeys()
    if not activeDungeonKeys then
        activeDungeonKeys = {}
        for _, d in ipairs(RA.GetActiveSeasonDungeons()) do activeDungeonKeys[d.key] = true end
    end
    return activeDungeonKeys
end

-- Whether the auto-pass checkbox of dungeon `key` is on. A dungeon of the active season
-- counts only through that season's box: a revived dungeon keeps its key across seasons,
-- and the older season's tab is hidden, so its box could not be unchecked any more. Other
-- dungeons count through any season's box.
function RA.IsDungeonChecked(char, key)
    if ActiveDungeonKeys()[key] then
        local active = char[DUNGEON_DB_FIELDS[RA.ACTIVE_SEASON]]
        return active and active[key] or false
    end
    for _, field in pairs(DUNGEON_DB_FIELDS) do
        if char[field] and char[field][key] then return true end
    end
    return false
end

-- Whether any dungeon box counts as on (see IsDungeonChecked).
function RA.AnyDungeonChecked(char)
    for _, field in pairs(DUNGEON_DB_FIELDS) do
        for key, on in pairs(char[field] or {}) do
            if on and RA.IsDungeonChecked(char, key) then return true end
        end
    end
    return false
end

-- Whether `season`'s dungeon tab holds a box that still has an effect (see IsDungeonChecked).
function RA.SeasonHasDungeonChecks(char, season)
    for key, on in pairs(char[DUNGEON_DB_FIELDS[season]] or {}) do
        if on and (season == RA.ACTIVE_SEASON or not ActiveDungeonKeys()[key]) then return true end
    end
    return false
end

-- Whether any boss box of `season`'s raids is on.
function RA.SeasonHasRaidChecks(char, season)
    for _, boss in ipairs(RA.RAIDS[season] or {}) do
        if char.raids[boss.key] then return true end
    end
    return false
end

-- DB table (RollAwayDBChar) with the auto-pass checkboxes of each season's delves.
local DELVE_DB_FIELDS = { [1] = "delves", [2] = "delves_s2", [3] = "delves_s3" }

-- Whether delve `key` is checked in any season's table (a delve keeps its key across seasons).
function RA.IsDelveChecked(char, key)
    for _, field in pairs(DELVE_DB_FIELDS) do
        if char[field] and char[field][key] then return true end
    end
    return false
end

-- Whether any delve box is on.
function RA.AnyDelveChecked(char)
    for _, field in pairs(DELVE_DB_FIELDS) do
        for _, on in pairs(char[field] or {}) do
            if on then return true end
        end
    end
    return false
end

-- The active season's dungeon whose `field` (cmID, lfgID, mapID, portalSpellID) equals
-- `value`, or nil.
function RA.FindSeasonDungeon(field, value)
    for _, d in ipairs(RA.GetActiveSeasonDungeons()) do
        if d[field] == value then return d end
    end
end

-- Iterator over the raids (isRaid) or dungeons of the Encounter Journal's selected tier:
-- for journalID, name, mapID in RA.JournalInstances(isRaid) do ... end
function RA.JournalInstances(isRaid)
    local index = 0
    return function()
        index = index + 1
        local journalID, name, _, _, _, _, _, _, _, _, mapID = EJ_GetInstanceByIndex(index, isRaid)
        if journalID then return journalID, name, mapID end
    end
end

-- Current season from the game: the Encounter Journal's last tier ("Current Season")
-- lists the running season's raids and dungeons by map ID (= instanceID of
-- GetInstanceInfo). Nothing to maintain; the legacy list (Data/LegacyRaids.lua) is the
-- fallback.
local seasonInstances = {}  -- [isRaid] = { [mapID] = true }, filled once the journal answers

-- Map IDs of the current season's raids (isRaid) or dungeons; nil while the journal has no
-- data. The journal's selected tier is put back.
function RA.GetCurrentSeasonInstances(isRaid)
    isRaid = isRaid and true or false
    if seasonInstances[isRaid] then return seasonInstances[isRaid] end
    if not (EJ_GetNumTiers and EJ_SelectTier and EJ_GetInstanceByIndex) then return nil end

    local lastTier = EJ_GetNumTiers()
    if not lastTier or lastTier < 1 then return nil end
    local previous = EJ_GetCurrentTier()
    EJ_SelectTier(lastTier)

    local set = {}
    for _, _, mapID in RA.JournalInstances(isRaid) do
        if mapID then set[mapID] = true end
    end
    if previous then EJ_SelectTier(previous) end

    if next(set) then
        seasonInstances[isRaid] = set
        return set
    end
    return nil
end

-- Is this raid in the current season? Without journal data: not on the legacy list.
function RA.IsCurrentSeasonRaid(instanceID)
    local set = RA.GetCurrentSeasonInstances(true)
    if set then return set[instanceID] == true end
    return RA.LEGACY_RAID_INSTANCES[instanceID] == nil
end

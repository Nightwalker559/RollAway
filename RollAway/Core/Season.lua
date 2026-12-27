-- RollAway - Core/Season.lua
-- Questions about the running season: the addon's own season data (RA.DUNGEONS, Data/) and
-- the game's current season, read from the Encounter Journal. Loads after Core/Helpers.lua.

local RA = _G["RollAway"]

-- The dungeons of RA.ACTIVE_SEASON (Data/Dungeons.lua); never nil.
function RA.GetActiveSeasonDungeons()
    return RA.DUNGEONS[RA.ACTIVE_SEASON] or {}
end

-- Bonus rolls exist only in the running season's dungeons and raids: everything about
-- auto-passing them asks these.

-- DB table (RollAwayDBChar) with the auto-pass checkboxes of each season's dungeons.
local DUNGEON_DB_FIELDS = { [1] = "dungeons", [2] = "dungeons_s2", [3] = "dungeons_s3" }

local activeDungeonKeys  -- [key] = true for the active season's dungeons, built on first use

function RA.IsActiveDungeon(key)
    if not activeDungeonKeys then
        activeDungeonKeys = {}
        for _, d in ipairs(RA.GetActiveSeasonDungeons()) do activeDungeonKeys[d.key] = true end
    end
    return activeDungeonKeys[key] == true
end

-- Whether the active season's checkbox of dungeon `key` is on. A revived dungeon keeps its
-- key across seasons, so only the active season's table is read.
function RA.IsDungeonChecked(char, key)
    local boxes = char[DUNGEON_DB_FIELDS[RA.ACTIVE_SEASON]]
    return RA.IsActiveDungeon(key) and boxes ~= nil and boxes[key] == true
end

-- Whether any dungeon box of the active season is on.
function RA.AnyDungeonChecked(char)
    for key, on in pairs(char[DUNGEON_DB_FIELDS[RA.ACTIVE_SEASON]] or {}) do
        if on and RA.IsActiveDungeon(key) then return true end
    end
    return false
end

-- Is this instance one of the active season's raids or lairs (addon data)?
function RA.IsActiveRaidInstance(instanceID)
    local raid = RA.REMINDER_RAID_MAP_IDS[instanceID]
    if not raid then return false end
    for _, boss in ipairs(RA.RAIDS[RA.ACTIVE_SEASON] or {}) do
        if boss.raid == raid then return true end
    end
    return false
end

-- Unticks the dungeon and boss boxes of past seasons: their tabs are hidden and there is
-- nothing left to pass there.
function RA.ClearPastSeasonChecks(char)
    for season = 1, RA.ACTIVE_SEASON - 1 do
        local boxes = char[DUNGEON_DB_FIELDS[season]] or {}
        for key in pairs(boxes) do boxes[key] = false end
        for _, boss in ipairs(RA.RAIDS[season] or {}) do
            if char.raids[boss.key] then char.raids[boss.key] = false end
        end
    end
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

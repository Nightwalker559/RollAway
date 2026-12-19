-- RollAway - Modules/TeleportReminder.lua
-- Alternative join reminder (RollAwayDB.joinReminderKeyAddon == "teleport", see
-- JoinReminder.lua): the season's portal button for the dungeon you joined, or all of
-- them when it is unknown. Group Finder joins only. Stays open until a portal is
-- clicked or it is closed (no timer).

local RA   = _G["RollAway"]
local RA_L = RA.RA_L
local DBG  = RA.DBG

local BUTTON_SIZE = 32
local BUTTON_GAP  = 6

-- State

local reminderFrame
local portalButtons = {}  -- one per season dungeon
local buttonByKey    = {} -- dungeon.key -> button

-- Frame creation (once)

-- Dungeons without a known teleport spell (portalSpellID nil or the 0 placeholder) get no button.
local function CreatePortalButtons(parent, dungeons)
    local withTeleport = {}
    for _, dungeon in ipairs(dungeons) do
        if dungeon.portalSpellID and dungeon.portalSpellID ~= 0 then withTeleport[#withTeleport + 1] = dungeon end
    end
    for i, dungeon in ipairs(withTeleport) do
        local btn = RA.CreatePortalButton("RollAwayTeleportButton"..i, parent, BUTTON_SIZE)
        RA.SetPortalSpell(btn, dungeon.portalSpellID)
        btn.nameKey = "dungeon_"..dungeon.key
        btn.dungeonKey = dungeon.key

        btn:SetScript("OnEnter", function(self)
            local locked = not C_SpellBook.IsSpellInSpellBook(self.spellID)
            -- A single portal: its name is already in the window, the tooltip only
            -- carries the "not learned" hint (and would cover the name).
            if self.singlePortal and not locked then return end
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            if self.singlePortal then
                GameTooltip:SetText(RA_L["teleport_reminder_locked"], 1, 0, 0)
            else
                GameTooltip:SetText(RA_L[self.nameKey], 1, 0.82, 0)
                if locked then
                    GameTooltip:AddLine(RA_L["teleport_reminder_locked"], 1, 0, 0)
                end
            end
            GameTooltip:Show()
        end)

        -- Closes once a portal is used.
        btn:HookScript("OnClick", function() RA.SafeSetShown(reminderFrame, false) end)

        RA.SafeSetShown(btn, false)
        portalButtons[i]         = btn
        buttonByKey[dungeon.key] = btn
    end
end

local function CreateReminderFrame()
    if reminderFrame then return end

    reminderFrame = RA.CreatePanelWindow("RollAwayTeleportReminderFrame", UIParent, 340, 112, RA_L["popup_title_teleport"])
    reminderFrame:SetPoint("TOP", UIParent, "TOP", 0, -180)
    reminderFrame:SetFrameStrata("HIGH")
    reminderFrame:SetClampedToScreen(true)
    RA.MakeDraggable(reminderFrame)
    RA.SafeSetShown(reminderFrame, false)

    -- Not in UISpecialFrames: Esc closed it by accident. X button, portal click or /reload close it.

    -- Message text
    reminderFrame.msg = reminderFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    reminderFrame.msg:SetPoint("TOP", reminderFrame, "TOP", 0, -36)
    reminderFrame.msg:SetJustifyH("CENTER")

    CreatePortalButtons(reminderFrame, RA.GetActiveSeasonDungeons())

    -- Combat and GROUP_LEFT hide it. Not GROUP_JOINED: it fires when we join the very
    -- group the reminder is for.
    reminderFrame:RegisterEvent("PLAYER_REGEN_DISABLED")
    reminderFrame:RegisterEvent("GROUP_LEFT")
    reminderFrame:SetScript("OnEvent", function(self, event)
        -- (RA.SafeSetShown also uses PLAYER_REGEN_ENABLED here)
        if event == "PLAYER_REGEN_DISABLED" then
            RA.SafeSetShown(self, false)
        elseif event == "GROUP_LEFT" then
            -- Accepting an LFG invite from a party leaves the old party: GROUP_LEFT can
            -- come after the new group's reminder. Hide only if we ended up ungrouped.
            C_Timer.After(1, function()
                if not IsInGroup() then
                    DBG("Teleport reminder hidden - left group")
                    RA.SafeSetShown(self, false)
                end
            end)
        end
    end)
end

-- Layout: only the given buttons, centered in a row, with locked/cooldown state.

local function LayoutAndUpdate(visibleButtons)
    local count      = #visibleButtons
    local totalWidth = (count * BUTTON_SIZE) + ((count - 1) * BUTTON_GAP)
    local startX     = -(totalWidth / 2) + (BUTTON_SIZE / 2)

    for _, btn in ipairs(portalButtons) do
        RA.SafeSetShown(btn, false)
        btn:ClearAllPoints()
    end

    for i, btn in ipairs(visibleButtons) do
        btn:SetPoint("TOP", reminderFrame, "TOP", startX + ((i - 1) * (BUTTON_SIZE + BUTTON_GAP)), -62)
        -- Short name only when several portals show (a single one has its name in the title);
        -- set every time: the option may have changed.
        RA.SetPortalLabel(btn, count > 1 and btn.dungeonKey or nil)
        btn.singlePortal = count == 1
        RA.UpdatePortalButtonState(btn, C_SpellBook.IsSpellInSpellBook(btn.spellID), 0.5)
        RA.SafeSetShown(btn, true)
    end
end

-- Show reminder
-- instanceName: localized dungeon name (nil = generic message).
-- dungeon: season entry; only its portal is shown, nil shows all portals.
-- keyLevel: the level the group is listed with (read from its listing) or nil, shown as "+N".
-- Never guessed from keys in the bags: a key does not say which one the group plays.
function RA.ShowTeleportReminder(instanceName, dungeon, keyLevel)
    if not RollAwayDB or not RollAwayDB.instanceJoinReminder then return end
    if RollAwayDB.joinReminderKeyAddon ~= "teleport" then return end
    -- Secure buttons: no re-layout in combat.
    if InCombatLockdown() then
        DBG("Teleport reminder skipped - in combat")
        return
    end

    CreateReminderFrame()

    local dungeonButton = dungeon and buttonByKey[dungeon.key]

    -- Dungeon known and its portal on cooldown (already used): no reminder again.
    if dungeonButton and RA.IsPortalOnCooldown(dungeonButton.spellID) then
        DBG("Teleport reminder skipped - portal on cooldown:", dungeon.key)
        return
    end

    DBG("Showing teleport reminder | instance:", instanceName or "n/a",
        "| dungeon:", dungeon and dungeon.key or "all")

    reminderFrame.msg:SetText(instanceName
        and ("|cffFFFFFF"..RA.FormatInstanceWithKey(instanceName, keyLevel).."|r")
        or RA_L["teleport_reminder_generic"])

    LayoutAndUpdate(dungeonButton and { dungeonButton } or portalButtons)

    RA.SafeSetShown(reminderFrame, true)
end

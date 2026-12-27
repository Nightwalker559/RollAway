-- RollAway - Modules/WhatsNew.lua
-- "What's New" window, shown once per version on login (and via /rawwhats).

local RA   = _G.RollAway
local RA_L = RA.RA_L

-- Bump with the entries below.
local WHATS_NEW_VERSION = "3.2.0"

-- Entry: { title, description, location }, all from RA_L (enUS + deDE). Only the
-- CURRENT version's entries belong here; replace them when the version bumps.
local FEATURES = {
    {
        title       = RA_L["whatsnew_season3_title"],
        description = RA_L["whatsnew_season3_desc"],
        location    = RA_L["whatsnew_season3_location"],
    },
    {
        title       = RA_L["whatsnew_prey_title"],
        description = RA_L["whatsnew_prey_desc"],
        location    = RA_L["whatsnew_prey_location"],
    },
}

-- Frame

local frame

local function CreateWhatsNewFrame()
    local f = RA.CreatePanelWindow("RollAwayWhatsNewFrame", UIParent, 440, 340,
        RA_L["addon_title"] .. " - What's New  |cFFAA8830v" .. WHATS_NEW_VERSION .. "|r")
    f:SetPoint("CENTER")
    f:SetFrameStrata("HIGH")
    RA.MakeDraggable(f)

    -- Plain ScrollFrame: mouse wheel only
    local sf = CreateFrame("ScrollFrame", "RollAwayWhatsNewScroll", f)
    sf:SetPoint("TOPLEFT",     f, "TOPLEFT",      12, -32)
    sf:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT",  -12,  44)
    RA.EnableWheelScroll(sf)

    -- Content: fixed width (440 - insets - scrollbar - margins = 380), height grows with the cards
    local CARD_W = 380

    local content = CreateFrame("Frame", nil, sf)
    content:SetWidth(CARD_W + 8)
    content:SetHeight(1)
    sf:SetScrollChild(content)

    local yOffset = -8

    for _, feat in ipairs(FEATURES) do
        local card = CreateFrame("Frame", nil, content)
        card:SetWidth(CARD_W)
        card:SetPoint("TOPLEFT", content, "TOPLEFT", 4, yOffset)

        -- Title
        local titleText = card:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
        titleText:SetWidth(CARD_W - 26)
        titleText:SetPoint("TOPLEFT", card, "TOPLEFT", 22, -9)
        titleText:SetJustifyH("LEFT")
        titleText:SetTextColor(0.94, 0.75, 0.25)
        titleText:SetText(feat.title)

        -- Gold bullet — centered vertically with title
        local bullet = card:CreateTexture(nil, "ARTWORK")
        bullet:SetSize(6, 6)
        bullet:SetPoint("RIGHT", titleText, "LEFT", -4, 0)
        bullet:SetColorTexture(0.91, 0.72, 0.25, 1)

        -- Description
        local descText = card:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        descText:SetWidth(CARD_W - 20)
        descText:SetPoint("TOPLEFT", card, "TOPLEFT", 10, -30)
        descText:SetJustifyH("LEFT")
        descText:SetSpacing(2)
        descText:SetTextColor(0.78, 0.66, 0.40)
        descText:SetText(feat.description)

        -- Location line
        local locLabel = card:CreateFontString(nil, "OVERLAY", "GameFontDisable")
        locLabel:SetWidth(CARD_W - 20)
        locLabel:SetPoint("TOPLEFT", descText, "BOTTOMLEFT", 0, -6)
        locLabel:SetJustifyH("LEFT")
        locLabel:SetText("|cFF6A5020" .. RA_L["whatsnew_options_label"] .. "|r |cFFA08840" .. feat.location .. "|r")

        local cardH = 32 + descText:GetStringHeight() + locLabel:GetStringHeight() + 14
        card:SetHeight(cardH)
        yOffset = yOffset - cardH - 8
    end

    content:SetHeight(math.abs(yOffset) + 8)

    -- OK button
    local okBtn = CreateFrame("Button", "RollAwayWhatsNewOkay", f, "UIPanelButtonTemplate")
    okBtn:SetSize(90, 22)
    okBtn:SetPoint("BOTTOM", f, "BOTTOM", 0, 12)
    okBtn:SetText(RA_L["reminder_okay"])
    RA.Skin.Button(okBtn)
    okBtn:SetScript("OnClick", function() f:Hide() end)

    -- Seen once closed by any way. OnHide also fires when the whole UI is hidden
    -- (the window itself stays shown then).
    f:HookScript("OnHide", function(self)
        if not self:IsShown() then RollAwayDB.whatsNewSeen = WHATS_NEW_VERSION end
    end)

    return f
end

-- Public API

function RA.ShowWhatsNew()
    if not frame then
        frame = CreateWhatsNewFrame()
    end
    frame:Show()
end

-- Init

function RA.InitWhatsNew()
    local loginFrame = CreateFrame("Frame")
    loginFrame:RegisterEvent("PLAYER_LOGIN")
    loginFrame:SetScript("OnEvent", function(self)
        if RollAwayDB.whatsNewSeen ~= WHATS_NEW_VERSION then
            RA.ShowWhatsNew()
        end
        self:UnregisterEvent("PLAYER_LOGIN")
    end)
end

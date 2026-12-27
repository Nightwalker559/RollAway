-- RollAway - Options/OptionsHelpers.lua
-- Shared UI builders for Options, OptionsQoL, OptionsDev and OptionsProfile.

local RA   = _G["RollAway"]
local RA_L = RA.RA_L

-- Width of an options page's content: the scroll area (580) minus 4, so the scroll bar (which
-- starts 6px right of the area) keeps 10px of air. Two grid columns + gap fill it.
local PAGE_W = 576

-- Grid layout constants (all tabs)
local COL_GAP = 24
local ENTRY_W = (PAGE_W - COL_GAP) / 2
-- ENTRY_H = a checkbox row's height (MakeCB), so a grid row sits flush like a checkbox row.
local ENTRY_H = 24
local ROW_GAP = 6

-- Tab label colors (active / inactive), also used by ElvUI_Skin.lua.
local GOLD = { r = 0.85, g = 0.73, b = 0.25 }
local GRAY = { r = 0.5,  g = 0.5,  b = 0.5  }

-- UI helpers

-- Full single-line width of `text` in the font `fs` uses. A label's own GetStringWidth is
-- cut by the checkbox width and ElvUI's re-fonting (long labels would end in "...").
local widthProbe
local function MeasureLabelWidth(fs, text)
    widthProbe = widthProbe or UIParent:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    local font, size, flags = fs:GetFont()
    if font then widthProbe:SetFont(font, size, flags) end
    widthProbe:SetText(text)
    return widthProbe:GetStringWidth()
end

local CB_BOX_WIDTH  = 24  -- checkbox graphic left of the label
local CB_SLACK      = 16  -- breathing room after the label
local CB_LINE_H     = 14
local CB_BOX_SIZE   = 22
local CB_TEXT_GAP   = 10  -- box edge to the label's first letter (the label is left-aligned, so every row starts alike)

-- Sizes the checkbox to its label (up to widthOverride / maxWidth); a longer label wraps
-- onto more lines (frame and label grow, so what hangs below moves down).
local function SetCBLines(cb, lines)
    local text, box, frame = cb.text, cb.box, cb.frame
    text:SetWordWrap(true)
    text:ClearAllPoints()
    box:ClearAllPoints()
    if lines > 1 then
        -- Top-anchored: the first line stays beside the box.
        box:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, -1)
        text:SetPoint("TOPLEFT", box, "TOPRIGHT", CB_TEXT_GAP, -4)
        text:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, -4)
        text:SetJustifyV("TOP")
        text:SetHeight(lines * CB_LINE_H)
        frame:SetHeight(lines * CB_LINE_H + 8)
    else
        box:SetPoint("LEFT", frame, "LEFT", 0, 0)
        text:SetPoint("LEFT", box, "RIGHT", CB_TEXT_GAP, 0)
        text:SetPoint("RIGHT", frame, "RIGHT")
        text:SetJustifyV("MIDDLE")
        text:SetHeight(18)
        frame:SetHeight(24)
    end
    cb.raLines = lines
end

local function FitCB(cb, label, widthOverride, maxWidth)
    local textW   = MeasureLabelWidth(cb.text, label)
    local width   = widthOverride or math.min(CB_BOX_WIDTH + textW + CB_SLACK, maxWidth)
    local lines   = math.max(1, math.ceil(textW / (width - CB_BOX_SIZE - CB_TEXT_GAP)))
    cb:SetWidth(width)
    SetCBLines(cb, lines)
end

-- Safety net for the estimate: a label still cut off ("...") gets another line (max 4);
-- checked a few frames in a row and on every show (hidden tabs do not lay out).
local function GrowCBIfTruncated(cb, tries)
    if not cb.text:IsVisible() then return end
    if cb.text:IsTruncated() and (cb.raLines or 1) < 4 then
        SetCBLines(cb, (cb.raLines or 1) + 1)
        if tries > 0 then
            RunNextFrame(function() GrowCBIfTruncated(cb, tries - 1) end)
        end
    end
end

-- Bare checkbox in the game's current style (MinimalCheckboxTemplate, ElvUI skin).
local function MakeCheckBox(parent)
    local box = CreateFrame("CheckButton", nil, parent, "MinimalCheckboxTemplate")
    box:SetSize(CB_BOX_SIZE, CB_BOX_SIZE)
    -- The template's textures keep their atlas size: stretch them to the (smaller) box.
    for _, key in ipairs({ "NormalTexture", "PushedTexture", "HighlightTexture", "CheckedTexture",
                           "DisabledCheckedTexture" }) do
        local tex = box[key]
        if tex then
            tex:ClearAllPoints()
            tex:SetAllPoints(box)
        end
    end
    RA.Skin.CheckBox(box)
    return box
end

-- Checkbox row in the game's current style (MinimalCheckboxTemplate box + label; a click
-- anywhere on the row toggles). The caller positions cb.frame. Methods: SetValue,
-- GetValue, SetDisabled, SetCallback("OnValueChanged", fn(cb, event, value)), and
-- Toggle(value): like a click (sets the box and runs the callbacks), for the feature
-- overview.
-- widthOverride: fixed width, else sized to the label, at most maxWidth (default 520, the
-- General tab's room).
local function MakeCB(parent, label, checked, onChange, widthOverride, maxWidth)
    local frame = CreateFrame("Button", nil, parent)
    local box = MakeCheckBox(frame)

    local text = frame:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    text:SetJustifyH("LEFT")   -- the font's default is centered
    text:SetText(label)
    box:SetChecked(checked and true or false)

    local cb = { frame = frame, box = box, text = text }

    function cb:SetValue(value) box:SetChecked(value and true or false) end
    function cb:GetValue() return box:GetChecked() and true or false end
    function cb:SetWidth(width) frame:SetWidth(width) end
    function cb:SetCallback(_, fn) self.callback = fn end
    function cb:SetDisabled(disabled)
        box:SetEnabled(not disabled)
        frame:SetEnabled(not disabled)
        local shade = disabled and 0.5 or 1
        text:SetTextColor(shade, shade, shade)
    end

    local function Fire()
        local value = box:GetChecked() and true or false
        if onChange then onChange(value) end
        if cb.callback then cb.callback(cb, "OnValueChanged", value) end
    end
    local function Changed()
        PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON)
        Fire()
    end
    function cb:Toggle(value)
        box:SetChecked(value and true or false)
        Fire()
    end
    box:SetScript("OnClick", Changed)
    frame:SetScript("OnClick", function()
        box:SetChecked(not box:GetChecked())
        Changed()
    end)
    frame:SetScript("OnEnter", function() box:LockHighlight() end)
    frame:SetScript("OnLeave", function() box:UnlockHighlight() end)

    maxWidth = maxWidth or 520
    FitCB(cb, label, widthOverride, maxWidth)
    -- Again once the font is final (ElvUI re-fonts).
    RunNextFrame(function()
        FitCB(cb, label, widthOverride, maxWidth)
        RunNextFrame(function() GrowCBIfTruncated(cb, 3) end)
    end)
    frame:HookScript("OnShow", function()
        RunNextFrame(function() GrowCBIfTruncated(cb, 3) end)
    end)
    return cb
end

-- Runs fn() once the page's checkboxes have settled: MakeCB re-fits on the next frame and
-- then lets truncated labels grow for 3 more frames. Right away too, for the common case.
local CB_SETTLE_FRAMES = 6
local function RunWhenCheckboxesSettled(fn)
    RunNextFrame(fn)
    RA.RunAfterFrames(CB_SETTLE_FRAMES, fn)
end

-- Gray description text below a checkbox/dropdown/label; anchor, offsets and width
-- are passed through.
local function MakeInfoText(parent, anchor, xOffset, yOffset, width, text)
    local info = parent:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    info:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", xOffset, yOffset)
    info:SetWidth(width)
    info:SetJustifyH("LEFT")
    info:SetTextColor(0.6, 0.6, 0.6, 1)
    info:SetText(text)
    return info
end

-- Fixed header of an options page, the same on every page: title, one-line gray subtitle,
-- the line below it and the addon logo at the line's right end. leftX / rightInset place the
-- header inside `panel`. Returns title, subtitle, line.
local function MakePageHeader(panel, titleText, infoText, leftX, rightInset)
    local title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", panel, "TOPLEFT", leftX, -10)
    title:SetText(titleText)

    local info = MakeInfoText(panel, title, 0, -6, 510, infoText)

    local line = panel:CreateTexture(nil, "ARTWORK")
    line:SetHeight(1)
    line:SetPoint("TOPLEFT", info, "BOTTOMLEFT", 0, -10)
    line:SetPoint("RIGHT", panel, "RIGHT", -rightInset, 0)
    line:SetColorTexture(0.3, 0.3, 0.3, 0.8)
    RA.AddHeaderLogo(panel, line)
    return title, info, line
end

-- Width of a QoL category's content (between nav and scrollbar); descriptions are indented 20.
local QOL_CONTENT_W = PAGE_W
local QOL_INFO_W    = QOL_CONTENT_W - 20

-- Checkboxes the feature overview can switch, by saved key (MakeToggle registers its own).
RA.ToggleControls = {}

-- Gold "!" at `target`; hovering it shows `text` as a tooltip under `title`. `target` is a
-- label (the "!" follows the end of its text) or, with onFrame, a frame: true = the "!" hangs
-- at its right edge (checkbox row), "column" = it sits in its top-left corner (fixed column
-- left of the text). `parent` owns the "!": hiding it hides the "!" too.
local function MakeInfoMark(parent, target, title, text, onFrame)
    local btn = CreateFrame("Button", nil, parent)
    btn:SetSize(18, 20)
    if onFrame == "column" then
        btn:SetPoint("TOPLEFT", target, "TOPLEFT", 2, -1)
    elseif onFrame then
        btn:SetPoint("TOPLEFT", target, "TOPRIGHT", 2, -2)
    else
        btn:SetPoint("LEFT", target, "LEFT", target:GetStringWidth() + 4, 0)
    end
    local mark = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    mark:SetAllPoints()
    mark:SetText("!")
    btn:SetScript("OnEnter", function(self)
        mark:SetTextColor(1, 1, 1)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(title, 1, 0.82, 0)
        GameTooltip:AddLine(text, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    btn:SetScript("OnLeave", function()
        mark:SetTextColor(1, 0.82, 0)
        GameTooltip:Hide()
    end)
    return btn
end

-- The "!" of a checkbox row made by MakeToggle. Returns the invisible 1x1 anchor frame
-- (indented 20, so the next element hangs below it); hiding it hides the "!" too.
local function MakeInfoButton(parent, cb, title, text)
    local holder = CreateFrame("Frame", nil, parent)
    holder:SetSize(1, 1)
    holder:SetPoint("TOPLEFT", cb.frame, "BOTTOMLEFT", 20, -2)
    if text and text ~= "" then MakeInfoMark(holder, cb.frame, title, text, true) end
    return holder
end

-- Checkbox bound to RollAwayDB[opts.dbKey]; its description (opts.info) is the tooltip of a
-- "!" behind the label. Placed (xOffset, yOffset) below `anchor` (nil: from the parent's
-- top-left). opts.onChange(checked) runs after saving; opts.width sets the width, else the
-- box grows with its label up to opts.maxWidth (default QOL_CONTENT_W) and wraps.
-- Returns checkbox, anchor (what the next element hangs below).
local function MakeToggle(parent, anchor, xOffset, yOffset, opts)
    local cb = MakeCB(parent, opts.label, RollAwayDB[opts.dbKey], function(checked)
        RollAwayDB[opts.dbKey] = checked
        if opts.onChange then opts.onChange(checked) end
    end, opts.width, opts.maxWidth or QOL_CONTENT_W)
    RA.ToggleControls[opts.dbKey] = cb
    if anchor then
        cb.frame:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", xOffset, yOffset)
    else
        cb.frame:SetPoint("TOPLEFT", parent, "TOPLEFT", xOffset, yOffset)
    end
    return cb, MakeInfoButton(parent, cb, opts.label, opts.info)
end

-- Dropdown in the game's current style (WowStyle1DropdownTemplate, radio menu). Methods:
-- SetList(list, order), SetValue(key), SetCallback("OnValueChanged", fn(dd, event, key)),
-- SetDisabled. The caller shows the label as a FontString above. dd.frame is a holder that
-- includes the box's overhang (the art reaches 8px sideways, 7 above, 9 below the button),
-- positioned (xOffset, yOffset) below `anchor`: anchor what follows to it.
local function MakeDropdown(parent, anchor, xOffset, yOffset, width)
    local holder = CreateFrame("Frame", nil, parent)
    holder:SetSize(width + 16, 42)
    holder:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", xOffset, yOffset)
    local frame = CreateFrame("DropdownButton", nil, holder, "WowStyle1DropdownTemplate")
    frame:SetWidth(width)
    frame:SetPoint("TOPLEFT", holder, "TOPLEFT", 8, -8)

    local dd = { frame = holder, list = {}, order = {} }

    local function IsSelected(key) return dd.value == key end
    local function SetSelected(key)
        dd.value = key
        if dd.callback then dd.callback(dd, "OnValueChanged", key) end
    end
    frame:SetupMenu(function(_, root)
        for _, key in ipairs(dd.order) do
            root:CreateRadio(dd.list[key], IsSelected, SetSelected, key)
        end
    end)

    function dd:SetList(list, order)
        self.list = list
        if not order then
            order = {}
            for key in pairs(list) do order[#order + 1] = key end
            table.sort(order, function(a, b) return tostring(a) < tostring(b) end)
        end
        self.order = order
        frame:GenerateMenu()
    end
    function dd:SetValue(key)
        self.value = key
        frame:GenerateMenu()
    end
    function dd:SetCallback(_, fn) self.callback = fn end
    function dd:SetDisabled(disabled) frame:SetEnabled(not disabled) end

    RA.Skin.Dropdown(frame, width)
    return dd
end

-- Game-style slider (MinimalSliderWithSteppersTemplate), value in the label above the track,
-- (xOffset, yOffset) below `anchor`. opts: min, max, step, value, formatLabel(value) -> text,
-- onChange(rounded value). Returns the slider frame.
local function MakeValueSlider(parent, anchor, xOffset, yOffset, opts)
    local frame = CreateFrame("Frame", nil, parent, "MinimalSliderWithSteppersTemplate")
    frame:SetSize(300, 40) -- room for the longest label ("Transparenz bekannter Items 100%")
    frame:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", xOffset, yOffset)
    frame:Init(opts.value, opts.min, opts.max, (opts.max - opts.min) / opts.step, {
        [MinimalSliderWithSteppersMixin.Label.Top] = function(v) return opts.formatLabel(math.floor(v)) end,
    })
    frame:RegisterCallback(MinimalSliderWithSteppersMixin.Event.OnValueChanged,
        function(_, value) opts.onChange(math.floor(value)) end, frame)
    RA.Skin.StepSlider(frame)
    return frame
end

-- UIPanelButtonTemplate button (ElvUI skin when active).
local function MakeSkinnedButton(parent, label, width)
    local btn = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    btn:SetText(label)
    -- At least as wide as the label (German is longer).
    btn:SetSize(math.max(width or 110, btn:GetTextWidth() + 24), 22)
    RA.Skin.Button(btn)
    return btn
end

-- Game-style slider without label (the caller shows the value) and optional min/max
-- footers. Returns slider frame, minLabel, maxLabel (nil without opts.minText).
local function MakeTemplateSlider(parent, globalName, anchor, opts)
    local slider = CreateFrame("Frame", globalName, parent, "MinimalSliderWithSteppersTemplate")
    slider:SetSize(opts.width or 200, 24)
    slider:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -8)
    slider:Init(opts.value, opts.min, opts.max, (opts.max - opts.min) / opts.step, nil)
    slider:RegisterCallback(MinimalSliderWithSteppersMixin.Event.OnValueChanged,
        function(_, value) opts.onChange(value) end, slider)

    local minLabel, maxLabel
    if opts.minText then
        minLabel = parent:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        minLabel:SetPoint("TOPLEFT", slider, "BOTTOMLEFT", 19, -2)
        minLabel:SetText(opts.minText)
        maxLabel = parent:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        maxLabel:SetPoint("TOPRIGHT", slider, "BOTTOMRIGHT", -19, -2)
        maxLabel:SetJustifyH("RIGHT")
        maxLabel:SetText(opts.maxText)
    end

    RA.Skin.StepSlider(slider)
    return slider, minLabel, maxLabel
end

-- ScrollFrame with the game's slim scroll bar, shown only when there is something to
-- scroll. The bar sits right of the frame: end the frame ~12px before the panel edge.
-- ElvUI skin when active.
local function MakeScrollFrame(parent, name)
    local scroll = CreateFrame("ScrollFrame", name, parent, "ScrollFrameTemplate")
    scroll.ScrollBar:SetHideIfUnscrollable(true)
    RA.Skin.ScrollBar(scroll.ScrollBar)
    return scroll
end

-- Tab buttons left to right, `gap` apart, closing gaps of hidden ones. placeFirst(btn)
-- anchors the first visible one; placeHidden(btn), if given, hidden ones (valid anchor).
local function ReflowTabRow(order, gap, placeFirst, placeHidden)
    local prevVisible = nil
    for _, btn in ipairs(order) do
        if btn:IsShown() then
            btn:ClearAllPoints()
            if prevVisible then
                btn:SetPoint("LEFT", prevVisible, "RIGHT", gap, 0)
            else
                placeFirst(btn)
            end
            prevVisible = btn
        elseif placeHidden then
            placeHidden(btn)
        end
    end
end

-- Gold label for the active tab, gray for the others (ElvUI-skinned buttons restyle the
-- backdrop too, via raApplyActive/raApplyInactive).
local function SetTabButtonActive(btn, active)
    if active and btn.raApplyActive then
        btn.raApplyActive()
    elseif not active and btn.raApplyInactive then
        btn.raApplyInactive()
    else
        local color = active and GOLD or GRAY
        local text = btn:GetFontString()
        if text then text:SetTextColor(color.r, color.g, color.b, 1) end
    end
end

-- function(key) that shows panels[key] (hiding the others) and styles buttons[key] as
-- active. Both tables may be filled later; they are read on selection.
local function MakeTabSelector(panels, buttons)
    return function(key)
        for k, panel in pairs(panels) do panel:SetShown(k == key) end
        for k, btn in pairs(buttons) do SetTabButtonActive(btn, k == key) end
    end
end

-- A page of the window's list besides the main one (QoL, Profile, Developer): inset by 16,
-- registered, with the shared header. Returns panel, title, header line.
local function MakeSubPage(parent, registerPage, key, label, title, info)
    local panel = CreateFrame("Frame", nil, parent)
    panel:SetPoint("TOPLEFT",     parent, "TOPLEFT",      16, 0)
    panel:SetPoint("BOTTOMRIGHT", parent, "BOTTOMRIGHT", -16, 0)
    registerPage(key, label, panel)
    local titleText, _, line = MakePageHeader(panel, title, info, 0, 16)
    return panel, titleText, line
end

-- Category buttons down the left of a page, below its header line. defs: { key, label } in
-- shown order; classColor: ElvUI tab highlight. Returns pages (filled by MakeCategoryPage),
-- buttons and show(key).
local function MakeCategoryNav(panel, headerLine, width, defs, classColor)
    local pages, buttons = {}, {}
    local show = MakeTabSelector(pages, buttons)
    local previous
    for _, def in ipairs(defs) do
        local key = def.key
        local btn = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
        btn:SetSize(width, 24)
        btn:SetText(def.label)
        if previous then
            btn:SetPoint("TOP", previous, "BOTTOM", 0, -4)
        else
            btn:SetPoint("TOPLEFT", headerLine, "BOTTOMLEFT", 0, -14)
        end
        previous = btn
        btn:SetScript("OnClick", function() show(key) end)
        RA.Skin.OptionTab(btn, pages, key, classColor)
        buttons[key] = btn
    end
    return pages, buttons, show
end

-- A row of checkboxes below anchorFrame. Returns the row's invisible full-width container
-- (an anchor for what comes next, e.g. MakeSeasonTabs) and the checkboxes.
local function MakeCheckboxRow(parent, anchorFrame, items, dbTable, onClickKeyOf, gap)
    gap = gap or 20
    local row = CreateFrame("Frame", nil, parent)
    row:SetPoint("TOPLEFT", anchorFrame, "BOTTOMLEFT", 0, -8)
    row:SetSize(PAGE_W, 24)

    local checkboxes = {}
    local prevFrame = nil
    for _, item in ipairs(items) do
        local key = item.key
        local cb = MakeCB(row, item.label, dbTable and dbTable[key], function(checked)
            onClickKeyOf(key, checked)
        end)
        if prevFrame then
            cb.frame:SetPoint("LEFT", prevFrame, "RIGHT", gap, 0)
        else
            cb.frame:SetPoint("LEFT", row, "LEFT", 0, 0)
        end
        prevFrame = cb.frame
        table.insert(checkboxes, cb)
    end
    return row, checkboxes
end

-- Season sub-tabs in a parent panel below anchorFrame. Returns panels[key] = contentFrame, tabRowFrame.
local function MakeSeasonTabs(parent, anchorFrame, seasons)
    local TAB_H   = 22
    local TAB_GAP = 4
    local panels  = {}
    local buttons = {}
    local buttonOrder = {}

    local classColor = RA.Skin.ClassColor()

    -- devOnly season tabs (seasons other than RA.ACTIVE_SEASON) need debug mode.
    local devDebugActive = RollAwayDB and RollAwayDB.debug

    -- Tab row
    local tabRow = CreateFrame("Frame", nil, parent)
    tabRow:SetPoint("TOPLEFT",  anchorFrame, "BOTTOMLEFT",  0, -10)
    tabRow:SetPoint("TOPRIGHT", anchorFrame, "BOTTOMRIGHT", 0, -10)
    tabRow:SetHeight(TAB_H)

    local ShowSeason = MakeTabSelector(panels, buttons)

    -- Re-anchors the visible tabs without gaps.
    local function ReflowTabButtons()
        ReflowTabRow(buttonOrder, TAB_GAP, function(btn)
            btn:SetPoint("LEFT", tabRow, "LEFT", 0, 0)
        end)
    end

    local devOnlyKeys = {}
    local defaultKey

    for _, s in ipairs(seasons) do
        local key = s.key
        local btn = CreateFrame("Button", nil, tabRow, "UIPanelButtonTemplate")
        btn:SetSize(100, TAB_H)
        btn:SetText(s.label)

        -- OnClick before Skin.OptionTab (HandleButton would overwrite it)
        btn:SetScript("OnClick", function() ShowSeason(key) end)
        buttons[key] = btn
        buttonOrder[#buttonOrder + 1] = btn

        RA.Skin.OptionTab(btn, panels, key, classColor)

        -- No season sub-tabs without bonus rolls
        if not RA.BONUS_ROLLS_ENABLED then btn:Hide() end

        -- Tracked so the debug checkbox can enable/disable all.
        RA.SeasonTabButtons = RA.SeasonTabButtons or {}
        table.insert(RA.SeasonTabButtons, btn)

        -- devOnly sub-tabs (seasons other than RA.ACTIVE_SEASON) only for dev characters with debug mode.
        if s.devOnly then
            devOnlyKeys[key] = true
            if not devDebugActive then btn:Hide() end
            RA.DevOnlyTabButtons = RA.DevOnlyTabButtons or {}
            table.insert(RA.DevOnlyTabButtons, btn)
        end
        if s.default then defaultKey = key end

        -- Content
        local panel = CreateFrame("Frame", nil, tabRow)
        panel:SetPoint("TOPLEFT",  tabRow, "BOTTOMLEFT",  0, -10)
        panel:SetPoint("TOPRIGHT", tabRow, "BOTTOMRIGHT", 0, -10)
        panel:SetHeight(500)
        panel:SetClipsChildren(true)
        panel:Hide()
        panels[key] = panel
    end

    ReflowTabButtons()

    -- Without debug mode the buttons are clickable only if there is more than one to choose.
    local visible = 0
    for _, s in ipairs(seasons) do
        if not s.devOnly then visible = visible + 1 end
    end
    for _, btn in ipairs(buttonOrder) do
        btn.raKeepEnabled = visible > 1
        if devDebugActive or btn.raKeepEnabled then btn:Enable() else btn:Disable() end
    end

    -- Registered so the debug checkbox can re-flow the rows (Dungeons + Raids).
    RA.SeasonTabReflows = RA.SeasonTabReflows or {}
    table.insert(RA.SeasonTabReflows, ReflowTabButtons)

    -- Default season if debug turns off on a devOnly tab.
    local function EnsureValidSeasonSelected()
        if RollAwayDB and RollAwayDB.debug then return end
        for k, panel in pairs(panels) do
            if devOnlyKeys[k] and panel:IsShown() then
                if defaultKey then ShowSeason(defaultKey) end
                return
            end
        end
    end

    RA.SeasonTabDebugChecks = RA.SeasonTabDebugChecks or {}
    table.insert(RA.SeasonTabDebugChecks, EnsureValidSeasonSelected)

    -- Default season
    if defaultKey then ShowSeason(defaultKey) end

    return panels, tabRow
end

-- Entry `i` (1-based) of a two-column checkbox grid: even entries start a row below the
-- previous left entry (the first below firstAnchor, firstOffsetY), odd ones sit right of
-- theirs. `leftEntries[row]` (0-based) collects the left entries; the caller anchors what
-- follows to leftEntries[math.floor((n - 1) / 2)].
local function CreateGridEntry(parent, i, leftEntries, firstAnchor, firstOffsetY)
    local col = (i - 1) % 2
    local row = math.floor((i - 1) / 2)
    local entry = CreateFrame("Frame", nil, parent)
    entry:SetSize(ENTRY_W, ENTRY_H)
    if col == 0 then
        local yOff   = (row == 0) and firstOffsetY or -ROW_GAP
        local anchor = (row == 0) and firstAnchor or leftEntries[row - 1]
        entry:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, yOff)
        leftEntries[row] = entry
    else
        entry:SetPoint("LEFT", leftEntries[row], "RIGHT", COL_GAP, 0)
    end
    return entry
end

-- Checkbox inside a grid entry, bound to dbTable[key].
local function MakeGridCheckbox(entry, label, dbTable, key)
    local cb = MakeCB(entry, label, dbTable[key], function(checked)
        dbTable[key] = checked
    end)
    cb.frame:SetPoint("LEFT", entry, "LEFT", 0, 0)
    return cb
end

local function MakeCheckboxGrid(parent, anchorFrame, anchorOffsetY, items, dbTable, keyPrefix)
    local leftEntries = {}
    local checkboxes  = {}
    for i, item in ipairs(items) do
        local entry = CreateGridEntry(parent, i, leftEntries, anchorFrame, anchorOffsetY)
        checkboxes[#checkboxes + 1] = MakeGridCheckbox(entry, RA_L[keyPrefix..item.key], dbTable, item.key)
    end
    return leftEntries, checkboxes
end

-- Stack of boss checkbox sections (header + 2-column grid per raid) below anchorFrame;
-- empty sections are skipped.
-- sections: { { key = "voidspire", bosses = { {key=..}, ... } }, ... }
-- labelSuffixes: optional { [sectionKey] = "|cff888888(12.0.7)|r", ... }
local function MakeBossSectionGrid(parent, anchorFrame, sections, dbTable, labelSuffixes)
    local prevAnchor  = anchorFrame
    local prevOffsetY = -8
    for _, section in ipairs(sections) do
        if #section.bosses > 0 then
            local secLabel = parent:CreateFontString(nil, "ARTWORK", "GameFontNormal")
            secLabel:SetPoint("TOPLEFT", prevAnchor, "BOTTOMLEFT", 0, prevOffsetY)
            local labelText = RA_L["raid_"..section.key]
            if labelSuffixes and labelSuffixes[section.key] then
                labelText = labelText.." "..labelSuffixes[section.key]
            end
            secLabel:SetText(labelText)

            local leftEntries = {}
            for i, b in ipairs(section.bosses) do
                local entry = CreateGridEntry(parent, i, leftEntries, secLabel, -8)
                MakeGridCheckbox(entry, RA_L["boss_"..b.key], dbTable, b.key)
            end
            prevAnchor  = leftEntries[math.floor((#section.bosses - 1) / 2)]
            prevOffsetY = -14
        end
    end
    return prevAnchor, prevOffsetY
end

-- One category of a page with a left nav (QoL, Developer): a scrolling area next to the nav.
-- Its height hugs the lowest element, measured on every show (a hidden page has no layout;
-- checkboxes settle a few frames after creation).
--   panel, headerLine  the panel and the line under its header
--   navWidth           width of the nav buttons
--   prefix, name       global name of the scroll frame: <prefix><name>Scroll
--   pages, key         the nav's pages table; the page is stored there
-- Returns the scroll child for the page's content.
local function MakeCategoryPage(panel, headerLine, navWidth, prefix, name, pages, key)
    local function FitContentHeight(content)
        local top = content:GetTop()
        if not top then return end
        local lowest = top
        local function Consider(obj)
            if obj:IsShown() then
                local bottom = obj:GetBottom()
                if bottom and bottom < lowest then lowest = bottom end
            end
        end
        for _, child in ipairs({ content:GetChildren() }) do Consider(child) end
        for _, region in ipairs({ content:GetRegions() }) do Consider(region) end
        content:SetHeight(math.max(1, (top - lowest) + 12))
    end

    local page = CreateFrame("Frame", nil, panel)
    page:SetPoint("TOPLEFT",     headerLine, "BOTTOMLEFT", navWidth + 16, -14)
    page:SetPoint("BOTTOMRIGHT", panel,      "BOTTOMRIGHT", 0, 0)
    page:Hide()

    local scroll = MakeScrollFrame(page, prefix .. name .. "Scroll")
    scroll:SetPoint("TOPLEFT",     page, "TOPLEFT",     0,   0)
    scroll:SetPoint("BOTTOMRIGHT", page, "BOTTOMRIGHT", -12, 0)

    local content = CreateFrame("Frame", nil, scroll)
    content:SetSize(QOL_CONTENT_W, 1)  -- real height set by FitContentHeight
    scroll:SetScrollChild(content)

    page:SetScript("OnShow", function()
        RunWhenCheckboxesSettled(function() FitContentHeight(content) end)
    end)

    pages[key] = page
    return content
end

-- Public exports (Options, OptionsQoL, OptionsDev, OptionsProfile)
RA.OptionsUI = {
    MakeCategoryPage  = MakeCategoryPage,
    MakeCategoryNav   = MakeCategoryNav,
    MakeSubPage       = MakeSubPage,
    RunWhenCheckboxesSettled = RunWhenCheckboxesSettled,
    PAGE_W            = PAGE_W,
    ENTRY_W           = ENTRY_W,
    COL_GAP           = COL_GAP,
    ROW_GAP           = ROW_GAP,
    GOLD             = GOLD,
    QOL_CONTENT_W     = QOL_CONTENT_W,
    QOL_INFO_W        = QOL_INFO_W,
    GRAY              = GRAY,
    MakeCB            = MakeCB,
    MakeCheckBox      = MakeCheckBox,
    MakeInfoText      = MakeInfoText,
    MakeInfoMark      = MakeInfoMark,
    MakePageHeader    = MakePageHeader,
    MakeToggle        = MakeToggle,
    MakeDropdown      = MakeDropdown,
    MakeValueSlider   = MakeValueSlider,
    MakeSkinnedButton = MakeSkinnedButton,
    MakeTemplateSlider = MakeTemplateSlider,
    MakeScrollFrame   = MakeScrollFrame,
    MakeTabSelector   = MakeTabSelector,
    MakeCheckboxRow   = MakeCheckboxRow,
    MakeSeasonTabs    = MakeSeasonTabs,
    CreateGridEntry   = CreateGridEntry,
    MakeGridCheckbox  = MakeGridCheckbox,
    MakeCheckboxGrid  = MakeCheckboxGrid,
    MakeBossSectionGrid = MakeBossSectionGrid,
}

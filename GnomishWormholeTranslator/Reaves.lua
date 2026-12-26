local _, addon = ...
-- Hides and rearranges Reaves' modes after Dialogue UI has drawn its option list. Options are
-- moved between the existing buttons, so number keys and gamepad order follow the new list.
local isReavesMode = {}
for _, optionID in ipairs(addon.reavesModes) do isReavesMode[optionID] = true end
local rank = { [44987] = 1, [44982] = 2 }

-- Returns the buttons of the current page, or nil if the page isn't a plain list of options.
local function GetCurrentButtons(frame)
    local pool = frame.optionButtonPool
    if not pool or not pool.objects then return end
    local buttons, hasHistory = {}, false
    for i = 1, pool.numActive or 0 do
        local button = pool.objects[i]
        if button and button:IsShown() then
            if not button:IsEnabled() then
                hasHistory = true -- A previous page kept by Dialogue UI's gossip history.
            elseif button.type == "gossip" and button.gossipOptionID and button.SetGossip and button.Name then
                buttons[#buttons + 1] = button
            else
                return
            end
        end
    end
    return buttons, hasHistory
end

-- Pairs each button with its option data; nil if they don't match one to one.
local function GetEntries(buttons)
    local dataByID, count = {}, 0
    for _, data in ipairs(C_GossipInfo.GetOptions() or {}) do
        if data.gossipOptionID then
            dataByID[data.gossipOptionID] = data
            count = count + 1
        end
    end
    if count ~= #buttons then return end
    local entries, hasReavesMode = {}, false
    for i, button in ipairs(buttons) do
        local id = button.gossipOptionID
        local data = dataByID[id]
        if not data then return end
        dataByID[id] = nil
        hasReavesMode = hasReavesMode or isReavesMode[id]
        entries[i] = { id = id, data = data, position = i }
    end
    return hasReavesMode and entries
end

local function GetWantedEntries(entries)
    local wanted = {}
    for _, entry in ipairs(entries) do
        if not isReavesMode[entry.id] or addon.GetSetting("showReaves" .. entry.id) then
            wanted[#wanted + 1] = entry
        end
    end
    if #wanted == 0 then
        for i, entry in ipairs(entries) do wanted[i] = entry end
    end
    if addon.GetSetting("rearrangeReaves") then
        table.sort(wanted, function(a, b)
            local rankA, rankB = rank[a.id] or 3, rank[b.id] or 3
            if rankA ~= rankB then return rankA < rankB end
            return a.position < b.position
        end)
    end
    return wanted
end

-- Dialogue UI prefixes the label with "1. " when number keys are enabled.
local function GetHotkey(button, name)
    local text = button.Name:GetText()
    if text and name and #text > #name and text:sub(-#name) == name then
        return text:sub(1, #text - #name):match("^(.-)%. $")
    end
end

local function RemoveFromGamepad(frame, hidden)
    local objects = frame.gamepadObjects
    if not objects then return end
    for i = #objects, 1, -1 do
        if hidden[objects[i]] then
            table.remove(objects, i)
            if frame.gamepadMaxIndex then frame.gamepadMaxIndex = frame.gamepadMaxIndex - 1 end
        end
    end
end

function addon.ArrangeReavesOptions(frame)
    local buttons, hasHistory = GetCurrentButtons(frame)
    if not buttons or #buttons == 0 then return end
    local entries = GetEntries(buttons)
    if not entries then return end
    local wanted = GetWantedEntries(entries)

    local changed = #wanted ~= #entries
    for i, entry in ipairs(wanted) do
        changed = changed or entry.position ~= i
    end
    if not changed then return end

    local oldBottom = buttons[#buttons]:GetBottom()
    local hotkeys = {}
    for i, entry in ipairs(entries) do hotkeys[i] = GetHotkey(buttons[i], entry.data.name) end
    for i, entry in ipairs(wanted) do buttons[i]:SetGossip(entry.data, hotkeys[i]) end
    if #wanted == #entries then return end

    local hidden = {}
    for i = #wanted + 1, #buttons do
        hidden[buttons[i]] = true
        buttons[i]:Disable()
        buttons[i]:Hide()
    end
    RemoveFromGamepad(frame, hidden)

    -- Shrink the page. With gossip history Dialogue UI has already set its own scroll range,
    -- so only correct the height that the next page is positioned from.
    local newBottom = buttons[#wanted]:GetBottom()
    if not (oldBottom and newBottom and frame.contentHeight) then return end
    local contentHeight = frame.contentHeight - (newBottom - oldBottom)
    if hasHistory or not frame.SetScrollRange then
        frame.contentHeight = contentHeight
    else
        frame:SetScrollRange(contentHeight)
    end
end

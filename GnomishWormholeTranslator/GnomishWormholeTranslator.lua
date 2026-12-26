local _, addon = ...
local function VisitOptions(frame, callback)
    local pool = frame and frame.optionButtonPool
    if not pool or not pool.objects then return end
    for i = 1, pool.numActive or 0 do
        local button = pool.objects[i]
        -- Reused buttons can keep an old gossipOptionID, so check the type as well.
        if button and button:IsShown() and button.type == "gossip" and button.gossipOptionID
            and button.SetButtonText then
            callback(button)
        end
    end
end
local atlasIcons = {}
local labelIcons = {}
local LABEL_ICON_GAP = 6
-- Dialogue UI's Layout puts the label back at its normal position, so move it after each layout.
local function MakeRoomForLabelIcon(button)
    local labelIcon = labelIcons[button]
    if not labelIcon:IsShown() then return end
    local point, relativeTo, relativePoint, x, y = button.Name:GetPoint(1)
    if point then
        button.Name:SetPoint(point, relativeTo, relativePoint, x + labelIcon:GetWidth() + LABEL_ICON_GAP, y)
    end
end
-- Sizes and centers the icon on the option's own icon, so it follows Dialogue UI's font size.
-- Call this before SetButtonText, which triggers the layout.
local function SetLabelIcon(button, atlas)
    local labelIcon = labelIcons[button]
    if not atlas then
        if labelIcon then labelIcon:Hide() end
        return
    end
    if not (button.Content and button.Icon and button.Layout) then return end
    if not labelIcon then
        labelIcon = button.Content:CreateTexture(nil, "OVERLAY")
        labelIcons[button] = labelIcon
        hooksecurefunc(button, "Layout", MakeRoomForLabelIcon)
    end
    local info = C_Texture.GetAtlasInfo(atlas)
    local height = button.Icon:GetHeight()
    local width = info and info.height > 0 and height * info.width / info.height or height
    labelIcon:SetAtlas(atlas)
    labelIcon:SetSize(width, height)
    labelIcon:ClearAllPoints()
    labelIcon:SetPoint("LEFT", button.Icon, "RIGHT", LABEL_ICON_GAP, 0)
    labelIcon:Show()
end
local frame = DUIQuestFrame
if frame and type(frame.HandleGossip) == "function" then
    hooksecurefunc(frame, "HandleGossip", function(self)
        addon.ArrangeReavesOptions(self)
        VisitOptions(self, function(button)
            local replacement = addon.replacements[button.gossipOptionID]
            SetLabelIcon(button, type(replacement) == "table" and replacement.labelAtlas)
            if type(replacement) == "string" then
                button:SetButtonText(replacement)
            elseif type(replacement) == "table" then
                if type(replacement.text) == "string" then
                    button:SetButtonText(replacement.text)
                end
                local icon = button.Icon
                if replacement.iconAtlas and icon and icon.SetAtlas then
                    icon:SetAtlas(replacement.iconAtlas)
                    atlasIcons[icon] = true
                end
            end
        end)
    end)
    if type(frame.ReleaseAllObjects) == "function" then
        -- Atlases crop the icon texture; undo that before Dialogue UI reuses the button.
        hooksecurefunc(frame, "ReleaseAllObjects", function()
            for icon in pairs(atlasIcons) do icon:SetTexCoord(0, 1, 0, 1) end
            wipe(atlasIcons)
            for _, labelIcon in pairs(labelIcons) do labelIcon:Hide() end
        end)
    end
else
    print("Gnomish Wormhole Translator: Dialogue UI gossip frame unavailable.")
end
SLASH_GNOMISHWORMHOLETRANSLATOR1 = "/gwt"
local function DebugGossipOptions()
    local count = 0
    VisitOptions(DUIQuestFrame, function(button)
        count = count + 1
        local label = button.Name and button.Name:GetText() or ""
        print("Gossip option ID:", button.gossipOptionID, label)
    end)
    if count == 0 then
        print("Gnomish Wormhole Translator: No visible gossip options.")
    end
end
SlashCmdList.GNOMISHWORMHOLETRANSLATOR = function(command)
    if command and command:lower() == "debug" then
        DebugGossipOptions()
        return
    end
    print("Gnomish Wormhole Translator: Use /gwt debug to print visible gossip option IDs.")
end

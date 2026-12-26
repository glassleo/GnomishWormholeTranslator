local _, addon = ...
local function VisitOptions(frame, callback)
    local pool = frame and frame.optionButtonPool
    if not pool or not pool.objects then return end
    for i = 1, pool.numActive or 0 do
        local button = pool.objects[i]
        if button and button:IsShown() and button.gossipOptionID
            and button.SetButtonText then
            callback(button)
        end
    end
end
local frame = DUIQuestFrame
if frame and type(frame.HandleGossip) == "function" then
    hooksecurefunc(frame, "HandleGossip", function(self)
        VisitOptions(self, function(button)
            local replacement = addon.replacements[button.gossipOptionID]
            if type(replacement) == "string" then
                button:SetButtonText(replacement)
            elseif type(replacement) == "table" then
                if type(replacement.text) == "string" then
                    button:SetButtonText(replacement.text)
                end
                local icon = button.Icon
                if replacement.iconAtlas and icon and icon.SetAtlas then
                    icon:SetAtlas(replacement.iconAtlas)
                end
            end
        end)
    end)
else
    print("Gnomish Wormhole Translator: Dialogue UI gossip frame unavailable.")
end
SLASH_GNOMISHWORMHOLETRANSLATOR1 = "/gwt"
SlashCmdList.GNOMISHWORMHOLETRANSLATOR = function()
    local count = 0
    VisitOptions(DUIQuestFrame, function(button)
        count = count + 1
        print(button.gossipOptionID, button.Name and button.Name:GetText() or "")
    end)
    if count == 0 then print("Gnomish Wormhole Translator: No visible gossip options.") end
end

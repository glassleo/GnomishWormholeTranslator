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
            local label = addon.replacements[button.gossipOptionID]
            if type(label) == "string" then
                button:SetButtonText(label)
            end
        end)
    end)
else
    print("Gnomish Wormhole Translator: Dialogue UI gossip frame unavailable.")
end
SLASH_GNOMISHWORMHOLETRANSLATOR1 = "/gwt"
SLASH_GNOMISHWORMHOLETRANSLATOR2 = "/duiwormholes"
SlashCmdList.GNOMISHWORMHOLETRANSLATOR = function()
    local count = 0
    VisitOptions(DUIQuestFrame, function(button)
        count = count + 1
        print(button.gossipOptionID, button.Name and button.Name:GetText() or "")
    end)
    if count == 0 then print("Gnomish Wormhole Translator: No visible gossip options.") end
end

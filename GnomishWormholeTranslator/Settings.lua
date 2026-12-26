local addonName, addon = ...
-- Reaves' modes in the order they appear on the settings page. Names come from Database.lua.
addon.reavesModes = { 44987, 44982, 44983, 44984, 44985, 44986, 44988 }

local defaults = { randomLast = true, rearrangeReaves = true }
for _, optionID in ipairs(addon.reavesModes) do
    defaults["showReaves" .. optionID] = true
end

function addon.GetSetting(key)
    local value = GnomishWormholeTranslatorDB and GnomishWormholeTranslatorDB[key]
    if value == nil then return defaults[key] end
    return value
end

local function RegisterSettings()
    local category, layout = Settings.RegisterVerticalLayoutCategory("Gnomish Wormhole Translator")
    local function AddHeader(text)
        layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(text))
    end
    local function AddCheckbox(key, name, tooltip)
        local setting = Settings.RegisterAddOnSetting(category, addonName .. "_" .. key, key,
            GnomishWormholeTranslatorDB, Settings.VarType.Boolean, name, defaults[key])
        Settings.CreateCheckbox(category, setting, tooltip)
    end
    AddHeader("Wormholes")
    AddCheckbox("randomLast", "Place Random Destination last",
        "List Random Destination after the other destinations in every wormhole menu that has it.")
    AddHeader("Reaves: Option Order")
    AddCheckbox("rearrangeReaves", "Rearrange Reaves gossip options",
        "List Wormhole Generator: Broken Isles first and Repair Mode second, followed by the other modes.")
    AddHeader("Reaves: Options to Show")
    for _, optionID in ipairs(addon.reavesModes) do
        local name = addon.replacements[optionID].text
        AddCheckbox("showReaves" .. optionID, name,
            "Show " .. name .. " when talking to Reaves. If every available mode is turned off, they are all shown.")
    end
    Settings.RegisterAddOnCategory(category)
end

local loader = CreateFrame("Frame")
loader:RegisterEvent("ADDON_LOADED")
loader:SetScript("OnEvent", function(self, _, loadedName)
    if loadedName ~= addonName then return end
    self:UnregisterEvent("ADDON_LOADED")
    GnomishWormholeTranslatorDB = GnomishWormholeTranslatorDB or {}
    RegisterSettings()
end)

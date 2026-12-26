local _, addon = ...
-- Keys are Blizzard gossip option IDs; values are replacement labels.
addon.replacements = {
    -- [12345] = "Destination name",
    [42586] = {
        text = "Spires of Arak",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [42587] = {
        text = "Talador",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [42588] = {
        text = "Shadowmoon Valley",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [42589] = {
        text = "Nagrand",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [42590] = {
        text = "Gorgrond",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [42591] = {
        text = "Frostfire Ridge",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [63908] = {
        text = "Thaldraszus",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [63909] = {
        text = "The Azure Span",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [63910] = {
        text = "Ohn'ahran Plains",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [63911] = {
        text = "The Waking Shores",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [108016] = {
        text = "The Forbidden Reach",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [109715] = {
        text = "Zaralek Cavern",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [114080] = {
        text = "Emerald Dream",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [63907] = {
        text = CreateAtlasMarkup("lootroll-toast-icon-need-up", nil, nil, 0, -6) .. " Random Destination",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
}

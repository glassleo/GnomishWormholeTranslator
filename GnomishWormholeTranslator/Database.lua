local _, addon = ...
-- Keys are Blizzard gossip option IDs; values are replacement labels.
addon.replacements = {
    -- [12345] = "Destination name",
    [137791] = {
        text = "Test",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
}

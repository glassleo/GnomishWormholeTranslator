local _, addon = ...
-- Keys are Blizzard gossip option IDs; values are replacement labels.
-- isRandom marks the option that can be placed last in the list.
-- iconAtlas replaces the option's icon; labelAtlas adds a second icon in front of the label.
addon.replacements = {
    -- [12345] = "Destination name",
    [38054] = {
        text = "Borean Tundra",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [38055] = {
        text = "Howling Fjord",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [38056] = {
        text = "Sholazar Basin",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [38057] = {
        text = "Icecrown",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [38058] = {
        text = "The Storm Peaks",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [38059] = {
        text = "Underground...",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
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
    [44982] = {
        text = "Repair Mode",
        iconAtlas = "Repair",
    },
    [44983] = {
        text = "Failure Detection Mode",
        iconAtlas = "mechagon-projects",
    },
    [44984] = {
        text = "Fireworks Mode",
        iconAtlas = "mechagon-projects",
    },
    [44985] = {
        text = "Snack Distribution Mode",
        iconAtlas = "mechagon-projects",
    },
    [44986] = {
        text = "Bling Mode",
        iconAtlas = "mechagon-projects",
    },
    [44987] = {
        text = "Wormhole Generator: Broken Isles",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [44988] = {
        text = "Piloted Combat Mode",
        iconAtlas = "mechagon-projects",
    },
    [46325] = {
        text = "Azsuna",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [46326] = {
        text = "Val'sharah",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [46327] = {
        text = "Highmountain",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [46328] = {
        text = "Stormheim",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [46329] = {
        text = "Suramar",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [51934] = {
        text = "Oribos",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [51935] = {
        text = "Bastion",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [51936] = {
        text = "Maldraxxus",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [51937] = {
        text = "Ardenweald",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [51938] = {
        text = "Revendreth",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [51939] = {
        text = "The Maw",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [51941] = {
        text = "Korthia",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [51942] = {
        text = "Zereth Mortis",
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
        text = "Random Destination",
        isRandom = true,
        labelAtlas = "lootroll-toast-icon-need-up",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [122358] = {
        text = "Azj-Kahet",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [122359] = {
        text = "Hallowfall",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [122360] = {
        text = "The Ringing Deeps",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [122361] = {
        text = "Isle of Dorn",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [122362] = {
        text = "Random Destination",
        isRandom = true,
        labelAtlas = "lootroll-toast-icon-need-up",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [131563] = {
        text = "Undermine",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [134978] = {
        text = "Voidstorm",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [134979] = {
        text = "Harandar",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [134980] = {
        text = "Zul'Aman",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [134981] = {
        text = "Eversong Woods",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [134982] = {
        text = "Random Destination",
        isRandom = true,
        labelAtlas = "lootroll-toast-icon-need-up",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
    [144000] = {
        text = "The Coiled Isle",
        iconAtlas = "TaxiNode_Continent_Neutral",
    },
}

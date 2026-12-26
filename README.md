# Gnomish Wormhole Translator

A World of Warcraft addon that makes engineering wormhole menus easier to read in [Dialogue UI](https://www.curseforge.com/wow/addons/dialogueui). Each option shows the name of its destination and a matching icon, and random destinations are marked with a dice.

## Requirements

- World of Warcraft (retail)
- [Dialogue UI](https://www.curseforge.com/wow/addons/dialogueui)

The addon only changes Dialogue UI's window, not the default game dialogue. Labels are in English.

## Supported wormholes

| Device | Destinations |
| --- | --- |
| Wormhole Generator: Northrend | Borean Tundra, Howling Fjord, Sholazar Basin, Icecrown, The Storm Peaks, Underground... |
| Wormhole Centrifuge (Draenor) | Spires of Arak, Talador, Shadowmoon Valley, Nagrand, Gorgrond, Frostfire Ridge |
| Reaves (Broken Isles) | Azsuna, Val'sharah, Highmountain, Stormheim, Suramar |
| Wormhole Generator: Shadowlands | Oribos, Bastion, Maldraxxus, Ardenweald, Revendreth, The Maw, Korthia, Zereth Mortis |
| Wyrmhole Generator: Dragon Isles | The Waking Shores, Ohn'ahran Plains, The Azure Span, Thaldraszus, The Forbidden Reach, Zaralek Cavern, Emerald Dream, Random Destination |
| Wormhole Generator: Khaz Algar | Isle of Dorn, The Ringing Deeps, Hallowfall, Azj-Kahet, Undermine, Random Destination |
| Wormhole Generator: Quel'Thalas | Eversong Woods, Zul'Aman, Harandar, Voidstorm, The Coiled Isle, Random Destination |

The game only lists destinations that are available to your character. The Pandaria, Argus, Kul Tiras and Zandalar wormholes have no menu and always pick a random destination, so there is nothing to translate.

## Reaves

Reaves' modes get shorter names and their own icons. You can also change the list under **Options > AddOns > Gnomish Wormhole Translator**:

- **Rearrange Reaves gossip options** puts Wormhole Generator: Broken Isles first and Repair Mode second, followed by the other modes. This is on by default.
- **Options to Show** lets you hide the modes you don't use. If you hide every available mode, they are all shown.

Dialogue UI's number keys follow the new order. Changes apply the next time you talk to Reaves.

## Installation

1. Install [Dialogue UI](https://www.curseforge.com/wow/addons/dialogueui).
2. Download this repository and copy the inner `GnomishWormholeTranslator` folder (the one containing `GnomishWormholeTranslator.toc`) into `World of Warcraft/_retail_/Interface/AddOns`.
3. Restart the game.

## Adding or changing a label

If an option isn't translated, open its menu and type `/gwt debug`. This prints the ID and text of every visible option to the chat window. Then add the ID to `GnomishWormholeTranslator/Database.lua`:

```lua
[63911] = {
    text = "The Waking Shores",
    iconAtlas = "TaxiNode_Continent_Neutral",
},
```

- `text` is the new label.
- `iconAtlas` (optional) replaces the option's icon with a game texture atlas.
- `labelAtlas` (optional) adds a second icon in front of the label, such as the dice.

Type `/reload` to see the change.

## License

[MIT](LICENSE)

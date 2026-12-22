# Ideas
This file is to track and start outlines of ideas for overaching features I want to build or am currently working on.

## App / Conf Specific
**Starship**
- Create a starship.toml for systems
- at least git and cwd

**fastfetch**
- Handle the different themes for different systems to auto populate poke.txt

## Overarching
**Cheatsheet**
- Find way to make the text fit perfectly in the window
    - last character of longest line would be at edge

**Tui-Applets**
- Handle differring settings across machines
- one or two more applets?
    - an applet to handle media playing?
- 'ESC' can exit the applet(s)

**Themes**
- Have a place where a script can curl for a given wallpaper
    - In this place start with a wallpaper for each season
    - then create a relevant poke.txt for each season
- Set some way in orchestrated-install.sh for user to choose a theme it uses
- Command / Key Shortcut to 'switch' themes easily?

**Dunst**
- Battery notifications every 10% below 50
- Bluetooth Connections
- Make pop up window a bit prettier
- More consistent WiFi connection notifications
- Machines receive notifs from homelab
- Initial simple configuration with different colors for certain sources
    - gmail = red
        - typically from kdeconnect
        - would be amazing if I could get per account notifs
    - discord = purple
        - ignore from kde if open on pc, don't want to see it so many times
    - battery = yellow
- Maybe round the corners of the window and have it pop up top middle screen

## Unknowns
- Handle font differences for TUI apps across devices
- pagers or replacements for man/less?
- have a way for phone connection to my arch linux machines like phone link for windows?

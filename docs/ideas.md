# Ideas
This file is to track and start outlines of ideas for overaching features I want to build or am currently working on.

## Starship
- Create a starship.toml for systems
- at least git and cwd

## Fastfetch
- Handle the different themes for different systems to auto populate poke.txt
- revisit fields showable for other useful info

## Overarching
- get a login screen, would prefer..
    - very minimal
    - perhaps a fancy 8bit terminal prompt with the necessaries (user, if password was right or wrong, DE, etc.
    - will outline idea later for a prompt

## Cheatsheet
- Find way to make the text fit perfectly in the window
    - last character of longest line would be at edge

## Tui-Applets
- Handle differring settings across machines
- one or two more applets?
    - an applet to handle media playing?
- 'ESC' can exit the applet(s)
- When closed they slide back up
- Different applets slide down at different points of the screen horizontally


## Themes
- Have a place where a script can curl for a given wallpaper
    - In this place start with a wallpaper for each season
    - then create a relevant poke.txt for each season
- Set some way in orchestrated-install.sh for user to choose a theme it uses
- Command / Key Shortcut to 'switch' themes easily?

## Dunst
- Battery notifications every 10% below 50
- Bluetooth Connections
- Make pop up window a bit prettier
- More consistent WiFi connection notifications
- Machines receive notifs from homelab
- Match background in some way?
    - find similar background for phone

## KDE-Connect
- Monitor for dark mode fix

## Unknowns
- pros / cons of running dunst as a dbus service rather than at startup through hyprland exec-once (what i'm currently doing)
- Handle font size differences for TUI apps across devices
- kdeconnect tui client? Or just kdeconnect as an applet
- Centralizing colors for a theme
    - have various color schemes for apps read and calculate themselves based on a designated colors file for system wide coloring
    - Would be a file that lists things like primary secondary tertiary etc. that can be read by other applications so I have only one spot to change colors for most, hopefully all, of my system. This would allow for very easy theme manipulation, switching, and all the above

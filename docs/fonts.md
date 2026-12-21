# Fonts

While getting the proper fonts to be able to see Japanese, I realized how I needed an extra step or two in the fonts setup. First to get the japanese font package: ```yay -S noto-fonts-cjk```

But this made the whole system that font which was... undesirable. So now we have a fonts config file found at: ```~/.config/fontconfig/fonts.conf```. The initial version uses fonts fron ```ttf-liberation``` as the primary, and the above noto fonts as a fallback.

# Colors shared with qtile: reads the theme named in
# ../qtile/config/config.json from ../qtile/config/themes/, so changing the
# theme there changes it for both desktops.
#
# Each qtile theme entry is a pair like [ "#458588" "#458588" ]; this returns
# the first color of each, without the "#":  { focus = "458588"; ... }.
let
  qtileConfig = ../qtile/config;
  themeName = (builtins.fromJSON (builtins.readFile (qtileConfig + "/config.json"))).theme;
  theme = builtins.fromJSON (builtins.readFile (qtileConfig + "/themes/${themeName}.json"));
  stripHash = color: builtins.replaceStrings [ "#" ] [ "" ] color;
in
builtins.mapAttrs (_: pair: stripHash (builtins.head pair)) theme

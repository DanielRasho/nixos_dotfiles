{ pkgs, ... }:

{
  programs.kitty = {
    enable = true;

    font = {
      name = "Iosevka Nerd Font";
      package = pkgs.nerd-fonts.iosevka;
      size = 14;
    };

    settings = {
      bold_font = "Iosevka Nerd Font";
      italic_font = "Iosevka Nerd Font";

      # Window
      background_opacity = "0.8";
      window_padding_width = 5;

      # Colors
      background = "#212121";
      foreground = "#c5c9de";

      color0 = "#181a29";
      color1 = "#f07178";
      color2 = "#cdea9f";
      color3 = "#ffd47e";
      color4 = "#93bbff";
      color5 = "#d3a7ee";
      color6 = "#98e4ff";
      color7 = "#bfd5de";

      color8 = "#282a40";
      color9 = "#eb7f84";
      color10 = "#e0ffad";
      color11 = "#ffee7e";
      color12 = "#a3c5ff";
      color13 = "#d6afed";
      color14 = "#98fffd";
      color15 = "#d1e5ed";
    };
  };
}

# The bar: qtile's powerline bar (settings/widgets.py, screens.py) in waybar.
# Home Manager writes ~/.config/waybar/config and style.css; Hyprland starts
# waybar (config/autostart.lua), so it doesn't run in Plasma or qtile.
#
# Every monitor gets the same full bar (qtile's primary_widgets). qtile gave
# the other screens a smaller one (secondary_widgets); waybar doesn't need to.
{ ... }:

let
  c = import ./theme.nix;

  # Nerd Font icons, written as JSON escapes (\uXXXX; the icons past U+FFFF
  # as two escapes, a "surrogate pair"). Cheat sheet:
  # https://www.nerdfonts.com/cheat-sheet
  icon = escaped: builtins.fromJSON ''"${escaped}"'';
  i = {
    firefox = icon "\\uf269"; # nf-fa-firefox
    terminal = icon "\\ue795"; # nf-dev-terminal
    music = icon "\\udb80\\udf88"; # nf-md-music (U+F0388)
    book = icon "\\uf02d"; # nf-fa-book
    cat = icon "\\udb80\\udd1b"; # nf-md-cat (U+F011B)
    arrow = icon "\\ue0b2"; # powerline left-pointing triangle
    keyboard = icon "\\uf11c"; # nf-fa-keyboard
    layout = icon "\\uf009"; # nf-fa-th_large
    clock = icon "\\uf017"; # nf-fa-clock
    bell = icon "\\uf0f3"; # nf-fa-bell
    bellSlash = icon "\\uf1f6"; # nf-fa-bell_slash
    dot = icon "\\uf444"; # nf-oct-dot_fill
    volOff = icon "\\uf026"; # nf-fa-volume_off
    volDown = icon "\\uf027"; # nf-fa-volume_down
    volUp = icon "\\uf028"; # nf-fa-volume_up
    batEmpty = icon "\\uf244";
    batQuarter = icon "\\uf243";
    batHalf = icon "\\uf242";
    batThreeQuarters = icon "\\uf241";
    batFull = icon "\\uf240";
    bolt = icon "\\uf0e7"; # charging
  };

  # A powerline arrow. Its color/background are set per arrow in the CSS.
  arrow = {
    format = i.arrow;
    tooltip = false;
  };
in
{
  programs.waybar = {
    enable = true;

    # One bar; with no "output" set, waybar puts it on every monitor.
    settings = [
      {
        layer = "top";
        position = "top";
        height = 40;
        margin-top = 10;
        margin-left = 15;
        margin-right = 15;
        spacing = 0;

        modules-left = [
          "hyprland/workspaces"
          "hyprland/window"
        ];

        modules-right = [
          "custom/arrow1"
          "pulseaudio"
          "battery"
          "custom/arrow2"
          "hyprland/language"
          "custom/arrow3"
          "custom/layout"
          "custom/arrow4"
          "clock"
          "custom/arrow5"
          "group/end"
        ];

        "hyprland/workspaces" = {
          format = "{icon}";
          # Workspaces of every monitor, like qtile's GroupBox.
          all-outputs = true;
          # Clicking one shows it on this monitor (swapping if it's visible on
          # another), like mod+N in keys.lua and qtile's toscreen. Without this
          # the click jumps to the workspace's monitor, cursor and all.
          move-to-monitor = true;
          format-icons = {
            "1" = i.firefox;
            "2" = i.terminal;
            "3" = i.music;
            "4" = i.book;
            "5" = i.cat;
          };
        };

        # The title of the focused window on this monitor.
        "hyprland/window" = {
          format = "{}";
          max-length = 80;
          separate-outputs = true;
        };

        # Notification bell + tray share the last segment, which has the
        # bar's rounded right corners.
        "group/end" = {
          orientation = "horizontal";
          modules = [
            "custom/notification"
            "tray"
          ];
        };

        "custom/arrow1" = arrow;
        "custom/arrow2" = arrow;
        "custom/arrow3" = arrow;
        "custom/arrow4" = arrow;
        "custom/arrow5" = arrow;

        # Volume (qtile: volumeicon). Click: pavucontrol; scroll: volume.
        pulseaudio = {
          format = "{icon} {volume}%";
          format-muted = "${i.volOff} muted";
          format-icons.default = [
            i.volOff
            i.volDown
            i.volUp
          ];
          on-click = "pavucontrol";
        };

        # Battery (qtile: cbatticon)
        battery = {
          states = {
            warning = 30;
            critical = 15;
          };
          format = "{icon} {capacity}%";
          format-charging = "${i.bolt} {capacity}%";
          format-plugged = "${i.bolt} {capacity}%";
          format-icons = [
            i.batEmpty
            i.batQuarter
            i.batHalf
            i.batThreeQuarters
            i.batFull
          ];
        };

        # Keyboard layout (us / es)
        "hyprland/language" = {
          format = "${i.keyboard} {short}";
          on-click = "hyprctl switchxkblayout all next";
        };

        # The layout of the workspace on this bar's monitor, written by
        # config/layouts.lua. Waybar gives the command the monitor's name.
        "custom/layout" = {
          exec = ''cat "$XDG_RUNTIME_DIR/hypr-layout-$WAYBAR_OUTPUT_NAME" 2>/dev/null || echo monadtall'';
          interval = "once";
          signal = 8;
          format = "${i.layout} {}";
          tooltip = false;
        };

        clock = {
          format = "${i.clock} {:%d/%m/%Y - %H:%M}";
          tooltip-format = "<tt>{calendar}</tt>";
        };

        # Notification center (swaync). Left click: open it;
        # right click: clear all; middle click: do not disturb.
        "custom/notification" = {
          exec = "swaync-client -swb";
          return-type = "json";
          restart-interval = 2;
          escape = true;
          tooltip = false;
          format = "{icon}";
          format-icons = {
            notification = "${i.bell}${i.dot}";
            none = i.bell;
            dnd-notification = "${i.bellSlash}${i.dot}";
            dnd-none = i.bellSlash;
            inhibited-notification = "${i.bell}${i.dot}";
            inhibited-none = i.bell;
            dnd-inhibited-notification = "${i.bellSlash}${i.dot}";
            dnd-inhibited-none = i.bellSlash;
          };
          on-click = "swaync-client -t -sw";
          on-click-right = "swaync-client -C -sw";
          on-click-middle = "swaync-client -d -sw";
        };

        tray = {
          icon-size = 16;
          spacing = 8;
        };
      }
    ];

    # Colors come from qtile's theme (theme.nix).
    style = ''
      * {
        font-family: "Mononoki Nerd Font";
        font-weight: bold;
        font-size: 14px;
        min-height: 0;
        border: none;
        border-radius: 0;
      }

      window#waybar {
        background: alpha(#${c.dark}, 0.92);
        color: #${c.light};
        border-radius: 10px;
      }

      tooltip {
        background: #${c.dark};
        border: 1px solid #${c.grey};
        border-radius: 8px;
      }

      /* ---------- Workspaces (qtile GroupBox) ---------- */

      #workspaces {
        background: #${c.grey};
        border-radius: 8px;
        margin: 5px 5px 5px 10px;
        padding: 0 3px;
      }

      /* Like qtile's GroupBox: the icon is light if the workspace has
         windows and dark grey if not; the focused monitor's workspace is
         blue and an urgent one red. Being shown on another monitor
         (.visible) and hovering have no style of their own. GTK can miss
         the pointer leaving a button you click, so a hover style would
         stay stuck on it. */
      #workspaces button {
        font-size: 18px;
        color: #${c.active};
        background: transparent;
        box-shadow: none;
        text-shadow: none;
        padding: 0 10px;
        margin: 3px 0;
        border-radius: 6px;
        transition: background 200ms ease, color 200ms ease;
      }

      #workspaces button.empty {
        color: #${c.inactive};
      }

      #workspaces button.active {
        background: #${c.focus};
        color: #${c.light};
      }

      #workspaces button.urgent {
        background: #${c.urgent};
        color: #${c.text};
      }

      #window {
        color: #${c.focus};
        padding: 0 10px;
      }

      /* ---------- Powerline segments ---------- */

      #pulseaudio, #battery, #language, #custom-layout, #clock,
      #custom-notification, #tray {
        color: #${c.text};
        padding: 0 6px;
      }

      /* The arrows: a big triangle in the color of the segment on their
         right, over the color of the segment on their left. */
      #custom-arrow1, #custom-arrow2, #custom-arrow3, #custom-arrow4,
      #custom-arrow5 {
        font-size: 33px;
        padding: 0;
        margin: 0 -1px;
      }

      /* dark | color4 | color3 | color2 | color1 | color4 */
      #custom-arrow1 { color: #${c.color4}; background: transparent; }
      #pulseaudio,
      #battery        { background: #${c.color4}; }
      #custom-arrow2  { color: #${c.color3}; background: #${c.color4}; }
      #language       { background: #${c.color3}; }
      #custom-arrow3  { color: #${c.color2}; background: #${c.color3}; }
      #custom-layout  { background: #${c.color2}; }
      #custom-arrow4  { color: #${c.color1}; background: #${c.color2}; }
      #clock          { background: #${c.color1}; }
      #custom-arrow5  { color: #${c.color4}; background: #${c.color1}; }
      #end {
        background: #${c.color4};
        padding-right: 8px;
        border-radius: 0 10px 10px 0;
      }
      #custom-notification { font-size: 16px; }

      #battery.warning:not(.charging) { color: #${c.urgent}; }
      #battery.critical:not(.charging) {
        background: #${c.urgent};
        color: #${c.light};
      }
    '';
  };
}

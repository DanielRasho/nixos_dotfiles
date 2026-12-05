from os import path

# The folder holding config.py (this file lives in <qtile_path>/settings/).
# Works wherever the config is installed: /etc/xdg/qtile (NixOS) or ~/.config/qtile.
qtile_path = path.dirname(path.dirname(path.abspath(__file__)))

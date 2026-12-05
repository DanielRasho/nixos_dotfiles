{config, ...} : {
  
  programs.discord.enable = true;

  # Discord replaces Home Manager's settings.json symlink with a regular
  # file every time it starts, which made the next rebuild fail when the
  # backup already existed. The file's contents come from Nix anyway, so
  # just overwrite it without a backup.
  home.file."${config.xdg.configHome}/discord/settings.json".force = true;
}
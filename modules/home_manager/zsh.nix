{ pkgs, ... }:

{
  programs.zsh = {
    enable = true;

    # What manjaro-zsh-config used to provide.
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    historySubstringSearch.enable = true;
    history = {
      size = 10000;
      save = 10000;
      ignoreDups = true;
      share = true;
    };

    # bindkey -v
    defaultKeymap = "viins";

    shellAliases = {
      vi = "nvim";
      exa = "ls";
      lz = "lazygit";
      nx = "nix-shell";
      fz = "searchfzf"; # cd with fzf
      npr = "npm run";
      startDocker = "sudo systemctl start docker.service";
    };

    initContent = ''
      # Menu-style completion
      zstyle ':completion:*' menu select

      # cd into a directory picked with fzf
      function searchfzf() {
          cd $(fd --hidden --follow --exclude '.git' --type d | fzf)
      }
    '';
  };

  # Starship hooks itself into zsh (programs.starship, see starship.nix).

  home.sessionVariables = {
    PNPM_HOME = "$HOME/.local/share/pnpm";
  };

  # Extra folders on $PATH.
  home.sessionPath = [
    "$HOME/.local/share/pnpm/bin" # pnpm global installs
    "$HOME/go/bin" # `go install` binaries (default GOPATH)
    "$HOME/.yarn/bin" # yarn global packages
    "$HOME/OTHERS/MyDocs/INBOX/DataGrip-2024.2.2/bin"
  ];

  # fzf: Ctrl-T (files), Ctrl-R (history), Alt-C (cd) bindings + completion.
  programs.fzf = {
    enable = true;
    defaultCommand = "fd --hidden --follow --exclude '.git'";
    changeDirWidget.command = "fd --hidden --follow --exclude '.git' --type d";
    defaultOptions = [
      "--layout=reverse"
      "--info=inline"
      "--height=80%"
      "--multi"
      "--preview-window=:hidden"
      "--preview '([[ -f {} ]] && (bat --style=numbers --color=always {} || cat {})) || ([[ -d {} ]] && (tree -C {} | less)) || echo {} 2> /dev/null | head -200'"
      "--bind 'ctrl-u:toggle-preview'"
    ];
    colors = {
      fg = "#cbccc6";
      bg = "#1f2430";
      hl = "#707a8c";
      "fg+" = "#707a8c";
      "bg+" = "#191e2a";
      "hl+" = "#ffcc66";
      info = "#73d0ff";
      prompt = "#707a8c";
      pointer = "#cbccc6";
      marker = "#73d0ff";
      spinner = "#73d0ff";
      header = "#d4bfff";
    };
  };

  # Used by the fzf commands and preview above.
  home.packages = with pkgs; [
    fd
    bat
    tree
  ];
}

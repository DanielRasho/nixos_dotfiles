# Plugins and language servers come from nixpkgs, replacing lazy.nvim and
# Mason. Update them with `nix flake update` + rebuild.
# Options: https://nix-community.github.io/nixvim/
{ inputs, lib, ... }:

{
  imports = [ inputs.nixvim.homeModules.nixvim ];

  programs.nixvim = {
    enable = true;
    defaultEditor = true; # EDITOR=nvim

    # Build nixvim's packages from the same nixpkgs as the system.
    nixpkgs.source = inputs.nixpkgs;

    # nixvim uses its own nixpkgs instance, which doesn't see the system's
    # allowUnfree. These two plugins are marked unfree in nixpkgs.
    nixpkgs.config.allowUnfreePredicate =
      pkg:
      builtins.elem (lib.getName pkg) [
        "coq.artifacts"
        "barbar.nvim"
      ];

    globals = {
      mapleader = " ";
      maplocalleader = "\\";
    };

    # vim.o.<name> = <value>
    opts = {
      mouse = "a";

      # Themes and encoding
      termguicolors = true;
      encoding = "utf-8";
      foldmethod = "marker";

      # Rulers
      relativenumber = true;
      number = true;
      numberwidth = 1;

      # Splitting buffers
      splitright = true;
      splitbelow = true;

      # File history
      undofile = true;
      undodir.__raw = ''vim.fn.expand("~/.vim/undodir")'';
      swapfile = false;

      # Indent
      tabstop = 2;
      softtabstop = 2;
      shiftwidth = 2;
      expandtab = true;
      smartindent = true;
      wrap = false;

      # Others
      showcmd = true;
      cmdheight = 2;
      errorbells = false;
      scrolloff = 8;
      signcolumn = "yes";
    };

    # clipboard = "unnamedplus", plus the tools it needs.
    clipboard = {
      register = "unnamedplus";
      providers.xclip.enable = true; # X11 (qtile)
      providers.wl-copy.enable = true; # Wayland (KDE)
    };

    colorschemes.tokyonight = {
      enable = true;
      settings.style = "night"; # tokyonight-night
    };

    keymaps = [
      # Save / close buffer
      {
        mode = "n";
        key = "<Leader>s";
        action = ":w<CR>";
      }
      {
        mode = "n";
        key = "<Leader>e";
        action = ":BufferClose<CR>";
      }

      # Keep the selection after changing indentation
      {
        mode = "v";
        key = "<";
        action = "<gv";
      }
      {
        mode = "v";
        key = ">";
        action = ">gv";
      }

      # Move the selected lines up (K) or down (J)
      {
        mode = "x";
        key = "K";
        action = ":move '<-2<CR>gv-gv";
      }
      {
        mode = "x";
        key = "J";
        action = ":move '>+1<CR>gv-gv";
      }

      # Next / previous buffer
      {
        mode = "n";
        key = "<Leader>p";
        action = ":BufferNext<CR>";
      }
      {
        mode = "n";
        key = "<Leader>o";
        action = ":BufferPrevious<CR>";
      }

      # neo-tree
      {
        mode = "n";
        key = "<leader>m";
        action = "<Cmd>Neotree toggle<CR>";
      }

      # oil: parent directory in the current window / in a floating window
      {
        mode = "n";
        key = "-";
        action = "<CMD>Oil<CR>";
        options.desc = "Open parent directory";
      }
      {
        mode = "n";
        key = "<space>-";
        action.__raw = ''function() require("oil").toggle_float() end'';
      }
    ];

    plugins = {
      # Icons for oil and neo-tree
      web-devicons.enable = true;

      # Buffer tabs: :BufferNext, :BufferPrevious, :BufferClose (keymaps above)
      barbar.enable = true;

      neo-tree.enable = true;

      oil = {
        enable = true;
        settings = {
          columns = [ "icon" ];
          keymaps = {
            "<C-h>" = false;
            "<C-l>" = false;
            "<C-k>" = false;
            "<C-j>" = false;
            "<M-h>" = "actions.select_split";
          };
          view_options.show_hidden = true;
        };
      };

      telescope = {
        enable = true;
        keymaps = {
          "<leader>ff" = "find_files";
          "<leader>fg" = "live_grep";
          "<leader>fb" = "buffers";
          "<leader>fh" = "help_tags";
        };
      };

      # Completion
      # Your Lua config had auto_start = "shut-up"; coq v2 removed that
      # setting. v2 starts on its own, but only if g:coq_settings is set,
      # so `settings` must not be empty.
      coq-nvim = {
        enable = true;
        installArtifacts = true; # coq.artifacts: 9000+ snippets
        settings.keymap.recommended = true; # coq's default keymaps
      };

      # Default settings for each language server below.
      lspconfig.enable = true;

      # Rust (brings rust-analyzer)
      rustaceanvim.enable = true;
    };

    # Language servers, installed from nixpkgs (replaces Mason).
    lsp.servers = {
      lua_ls.enable = true;
      eslint.enable = true;
      ts_ls.enable = true;
      pyright.enable = true;
      gopls.enable = true;
    };

    # Programs telescope calls.
    dependencies = {
      ripgrep.enable = true; # live_grep
      fd.enable = true; # find_files
    };
  };

  # undodir above points here, and Neovim won't create the folder.
  home.file.".vim/undodir/.keep".text = "";
}

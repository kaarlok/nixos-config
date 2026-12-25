{
  pkgs,
  inputs,
  lib,
  ...
}:

{
  home.packages = with pkgs; [
    # toolchains and LSPs TODO move elsewhere
    # ponytail: stable pinned via fenix flake input, follows nixpkgs so binary cache hits
    (inputs.fenix.packages.${pkgs.system}.stable.withComponents [
      "cargo"
      "clippy"
      "rust-src"
      "rustc"
      "rustfmt"
      "rust-analyzer"
    ])

    # gcc
    clang-tools
    clang
    gdb
    # lldb
    vscode-extensions.vadimcn.vscode-lldb # provides codelldb
    claude-code

    go
    gopls

    python3

    nil
    nixfmt

    lua-language-server
    stylua

    vscode-langservers-extracted # provides html/css lsp
    typescript-language-server

    gofumpt
    pyright

    nodejs

    zig
    zls

    # other stuff
    ripgrep
    # shortcut: nixpkgs anki's offline wheel set lacks meteorjson (orjson's new dep), drop once fixed upstream
    (anki.overrideAttrs (old: {
      env = old.env // {
        UV_FIND_LINKS = symlinkJoin {
          name = "uv-wheels";
          paths = [
            old.env.UV_FIND_LINKS
            python3Packages.meteorjson.dist
          ];
        };
      };
    })) # for studying
    miniflux
    codex

    quickshell
    kdePackages.qtdeclarative
  ];

  programs.git = {
    enable = true;
    settings = {
      user.name = "Kaarlo Kirvelä";
      user.email = "kkirvela@gmail.com";
    };
  };

  programs.gh.enable = true; # for git auth
  programs.neovim = {
    enable = true;
    waylandSupport = true;
    defaultEditor = true;
    # stylix's neovim target appends its colorscheme config to programs.neovim.initLua,
    # which home-manager writes to $XDG_CONFIG_HOME/nvim/init.lua — the same path
    # dev.nix links the hand-written init.lua to. Sideloading loads that generated
    # config through a wrapper --cmd instead, so the hand-written init.lua survives.
    sideloadInitLua = true;
  };
  # why don't we just include the whole nvim directory?
  # because we want lazylock.json to remain writable, which is in the nvim directory
  # so we manage everything else except lazylock.json
  # TODO manage all of this with nix with Nixvim or NVF
  xdg.configFile."nvim/lua" = {
    source = ../config/nvim/lua;
    recursive = true;
  };
  xdg.configFile."nvim/luasnippets" = {
    source = ../config/nvim/luasnippets;
    recursive = true;
  };
  # programs.neovim with sideloadInitLua sets this same path to enable = false,
  # so without mkForce the hand-written init.lua is dropped from the generation.
  xdg.configFile."nvim/init.lua" = {
    source = ../config/nvim/init.lua;
    enable = lib.mkForce true;
  };

  programs.zsh = {
    enable = true;
    oh-my-zsh = {
      enable = true;
      # plugins = [ "git" ];
      theme = "robbyrussell";
    };
    initContent = ''
      nix_shell_prompt() {
        [[ -n $IN_NIX_SHELL ]] && echo "%{$fg_bold[yellow]%}(nix)%{$reset_color%} "
      }
      PROMPT='$(nix_shell_prompt)'$PROMPT
    '';

  };

  programs.kitty = {
    enable = true;
    enableGitIntegration = true;
    # font, colors and background_opacity all come from stylix (targets.kitty)
    settings = {
      cursor_shape = "block";
      cursor_blink_interval = 0;
      dynamic_background_opacity = "no";
    };
    shellIntegration = {
      mode = "no-cursor";
      enableZshIntegration = true;
    };
  };
}

{ config, pkgs, ... }:

{
  home.username = "kaarlo";
  home.homeDirectory = "/home/kaarlo";
  imports = [
    ./modules/dev.nix
    ./modules/wm.nix
    ./modules/tmux.nix
    ./modules/misc.nix
    ./modules/pi-agent.nix
    ./modules/spicetify.nix
    ./modules/latex.nix
    ./modules/librewolf.nix
    ./modules/theme.nix
    ./modules/autolith.nix
    ./modules/quickshell.nix
  ];

  home.stateVersion = "26.05";
}

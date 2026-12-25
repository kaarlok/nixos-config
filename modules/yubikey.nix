{
  config,
  lib,
  pkgs,
  ...
}:
{
  services.pcscd.enable = true;
  services.udev.packages = [ pkgs.yubikey-personalization ]; # lets your user reach the OTP slots
  environment.systemPackages = with pkgs; [
    keepassxc
    pam_u2f
    yubikey-manager
  ];

  services.syncthing = {
    enable = true;
    user = "kaarlo";
    dataDir = "/home/kaarlo";
    configDir = "/home/kaarlo/.config/syncthing";
    overrideDevices = false; # so devices/folders added in the GUI aren't wiped on rebuild
    overrideFolders = false;
  };

  security.polkit.enable = true;
  security.soteria.enable = true; # Polkit agent; niri doesn't ship one

  # Tap only for Polkit prompts. sudo, login and greetd stay password-only.
  security.pam.u2f = {
    control = "sufficient"; # tap OR password
    settings = {
      cue = true; # shows "touch your key"
      origin = "pam://kaarlo"; # same on every machine, so one key registration works everywhere
    };
  };
  security.pam.services.polkit-1.u2fAuth = true;

}

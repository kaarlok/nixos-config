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
  security.pam.u2f.settings.authfile = pkgs.writeText "u2f_keys" ''
    kaarlo:YbulQibdOCRZhXSC1kE65OlMAfjX8OQoe2ICvxBF9G78KDWrQwQ3v8CIPcd2+aAwqE64TKbT7/RBWpsHu87o1g==,/WUtiK6Ac8Hwv0aNNmnqgbTn15+FdkmkwzAvFnCaacABXozBrdM6TkflwmPGs31PHU9BeUjExCAo9AxQgjmGiA==,es256,+presence
  '';

  # security.pam.services.sudo.u2fAuth = true;
  # security.pam.services.swaylock.u2fAuth = true;
  # security.pam.services.login.u2fAuth = true;
  # security.pam.services.polkit-1.u2fAuth = true;
  # Don't set polkit-1.u2fAuth: a tap leaves the key's OTP side
  # unresponsive for ~2s, which breaks KeePassXC quick unlock (challenge-response on the same key).
  security.pam.u2f = {
    control = "sufficient"; # tap OR password
    settings = {
      cue = true; # shows "touch your key"
      origin = "pam://kaarlo"; # same on every machine, so one key registration works everywhere
    };
  };

}

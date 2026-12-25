{
  config,
  lib,
  pkgs,
  ...
}:
{
  services.fprintd.enable = true;
  security.polkit.enable = true;
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (action.id.indexOf("net.reactivated.fprint.") == 0 &&
          subject.isInGroup("wheel")) {
        return polkit.Result.YES;
      }
    });
  '';
  # fprintd.enable already turns fprintAuth on for every PAM service (sudo, login, ly, polkit-1, ...);
  # these just make the important ones explicit.
  security.pam.services.sudo.fprintAuth = true;
  security.pam.services.swaylock.fprintAuth = true;
  security.pam.services.login.fprintAuth = true;
}

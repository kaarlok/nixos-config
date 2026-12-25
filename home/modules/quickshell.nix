{
  pkgs,
  ...
}:
{
  xdg.configFile."quickshell" = {
    source = ../config/quickshell;
    recursive = true;
  };

  systemd.user.services.quickshell = {
    Unit = {
      Description = "Quickshell";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };

    Service = {
      ExecStart = "${pkgs.quickshell}/bin/quickshell -p /home/kaarlo/.config/quickshell/laptop.qml"; # prob shouldn't hardcode but whatever
      Restart = "on-failure";
      RestartSec = 2;
    };

    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };

}

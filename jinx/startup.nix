{ config, pkgs, inputs, ... }:
{
  imports =
    [
      ./hardware-configuration.nix
    ];

  # Systemd wallpaper service
  systemd.user.services.swww-daemon = {
    description = "sets wallpaper with swww-daemon";

    wantedBy = [ "default.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];

    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.swww}/bin/swww-daemon";
      ExecStartPost="${pkgs.swww}/bin/swww img /home/chiefchen/apps/wallpapers/wallpaper.jpg --transition-type none";

      Restart = "on-failure";
      RestartSec = "1";
    };
  };

  systemd.services.test = {
    wantedBy = [ "default.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "/run/current-system/sw/bin/echo hello";
    };

  };

  systemd.timers."test1" = {
    wantedBy = [ "timers.target" ];
      timerConfig = {
	OnCalendar = "*-*-* 3:00:00";
	Unit = "test.service";
      };
  };

}

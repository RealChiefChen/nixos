{ config, pkgs, inputs, ... }:
{
  imports =
    [
      ./hardware-configuration.nix
    ];

  # Systemd wallpaper service
  systemd.user.services.wallpaper = {
    description = "sets wallpaper with swww-daemon";

    wantedBy = [ "default.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];

    serviceConfig = {
      Type = "simple";
      #ExecStart = "${pkgs.swww}/bin/swww-daemon";
      #ExecStartPost="${pkgs.swww}/bin/swww img /home/chiefchen/apps/wallpapers/wallpaper.jpg --transition-type none";

      Restart = "on-failure";
      RestartSec = "2";
    };
  }; 

}

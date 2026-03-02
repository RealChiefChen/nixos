{ config, pkgs, ... }:

{

  imports = [
    ../../modules/jinx/waybar.nix
    ../../modules/jinx/hyprland.nix
  ];


  home.username = "chiefchen";
  home.homeDirectory = "/home/chiefchen";
  home.stateVersion = "25.05";

  wayland.windowManager.hyprland.systemd.variables = ["--all"];

  fonts.fontconfig.enable = true;

  programs.kitty = {
    enable = true;
    shellIntegration.enableBashIntegration = true;
    font = {
      name = "minecraftia";
      package = pkgs.minecraftia;
      size = 12;
    };
    settings = {
      scrollback_lines = 10000;
      enable_audio_bell = false;
      confirm_os_window_close = 0;
    };
  };
  
  gtk = {
    enable = true;
    theme = {
      package = pkgs.flat-remix-gtk;
      name = "Flat-Remix-GTK-Grey-Darkest";
    };
  };
  
  home.pointerCursor = {
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 16;
  };



  programs.home-manager.enable = true;
}

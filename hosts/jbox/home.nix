{ config, pkgs, ... }:

{
  
  imports = [
    ../../modules/jbox/waybar.nix
    ../../modules/jbox/hyprland.nix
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

  programs.btop = {

    enable = true;

    settings = {
      net_iface = "enp42s0";
      color_theme = "TTY";
      truecolor = true;
      force_tty = false;
      vim_keys = false;
      update_ms = 100;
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

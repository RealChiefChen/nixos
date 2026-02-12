{ config, pkgs, inputs, hyprland, hyprlandPlugins, ... }:
{
  imports =
    [
      ./hardware-configuration.nix
      ./apps.nix
      ./startup.nix
      ./alias.nix
      inputs.home-manager.nixosModules.default
    ];
    
  programs.bash.shellAliases = {
    jinx = "sudo nvim /etc/nixos/configuration.nix";
    build = "sudo nixos-rebuild switch";
    jhome = "sudo nvim /etc/nixos/home.nix";
    jhypr = "sudo nvim /etc/nixos/hyprland.nix";
    jbar = "sudo nvim /etc/nixos/waybar.nix";
    jflake = "sudo nvim /etc/nixos/flake.nix";
    fix-nixos = "sudo systemctl reset-failed && sudo systemctl stop nixos-rebuild-switch-to-configuration.service && sudo systemctl daemon-reload";
    clean = "sudo nix-collect-garbage -d";
    apps = "sudo nvim /etc/nixos/apps.nix";
    startup = "sudo nvim /etc/nixos/startup.nix";
    files = "sftp -P 32911 admin@knocker-ssh.playit.plus";
    jphone = "bluetoothctl connect A0:0C:E2:7C:97:3C";
    jphone-off = "bluetoothctl disconnect A0:0C:E2:7C:97:3C";
    jssh = "ssh admin@knocker-ssh.playit.plus -p 32911";
    jcal = "ikhal";
  };
  
  networking.hostName = "Jinx";
  networking.networkmanager.enable = true;

  services.displayManager.autoLogin.enable = true;
  services.displayManager.autoLogin.user = "chiefchen";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  services.automatic-timezoned.enable = true;
  i18n.defaultLocale = "en_US.UTF-8";
  
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  fonts = {
    packages = with pkgs; [ 
      font-awesome
    ];
  };

  services.xserver.enable = true;
  programs.hyprland.enable = true;

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  users.users.chiefchen = {
    isNormalUser = true;
    description = "ChiefChen";
    extraGroups = [ "networkmanager" "wheel" "audio" ];
    packages = with pkgs; [
    ];
  };

  home-manager = {
    extraSpecialArgs = { inherit inputs; };
    users = {
      "chiefchen" = import ./home.nix;
    };
  };

  # Bluetooth
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.openssh = {
    enable = true;
    ports = [ 22 ];
    settings = {
      PasswordAuthentication = true;
      AllowUsers = null;
      UseDns = true;
      X11Forwarding = false;
      PermitRootLogin = "prohibit-password";
    };
  };

  # Custom
  # ---------------
  nix.settings.experimental-features = [ "nix-command" "flakes"];
  programs.firefox.enable = true;
  programs.steam.enable = true;
  programs.nix-ld.enable = true;
  nixpkgs.config.allowBroken = true;
  programs.dconf.enable = true;
  nixpkgs.config.allowUnfree = true;
   
  system.stateVersion = "25.05";

}

{ config, pkgs, inputs, hyprland, hyprlandPlugins, ... }:
{
  imports =
    [
      ./hardware-configuration.nix
      ../../modules/apps.nix
      ../../modules/startup.nix
      ../../modules/cmds.nix
      inputs.home-manager.nixosModules.default
    ];
  
  networking.hostName = "jinx";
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
    extraGroups = [ "networkmanager" "wheel" "audio" "adm" "sys"];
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
  services.udisks2.enable = true;
   
  system.stateVersion = "25.05";

}

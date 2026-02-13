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
    
  networking.hostName = "jbox";
  networking.networkmanager.enable = true;

  services.displayManager.autoLogin.enable = true;
  services.displayManager.autoLogin.user = "chiefchen";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelParams = [ "drm_kms_helper.poll=0" ];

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
    enableDefaultPackages = true;    
    
    packages = with pkgs; [ 
      font-awesome
      nerd-fonts.fira-code
      minecraftia
    ];
  
    fontconfig = {
      defaultFonts = {
        serif = [  "minecraftia" ];
        sansSerif = [ "minecraftia" ];
        monospace = [ "minecraftia" ];
      };
    };
  };

  hardware.graphics = {
    enable = true;
  };

  services.xserver.videoDrivers = ["nvidia"];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false; 
    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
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

  programs.foot = {
    enable = true;
    enableBashIntegration = true;
    settings = { 
      tweak = {
        font-monospace-warn = "no";
      };
      
      main = {
        font = "Minecraftia:size=11";
      };
      
      scrollback = {
        lines = 100000;
      };

      colors = {
        alpha = 1.0;
        background = 111111;
      };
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


  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;
   
  system.stateVersion = "25.05";

}

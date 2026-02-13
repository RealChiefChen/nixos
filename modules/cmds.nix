{ inputs, config, ... }:

{

 programs.bash.shellAliases = {
    
    ${config.networking.hostName} = "sudo nvim /etc/nixos/hosts/${config.networking.hostName}/${config.networking.hostName}.nix";
    
    build = "sudo nixos-rebuild switch";
    
    jhome = "sudo nvim /etc/nixos/hosts/${config.networking.hostName}/home.nix";
    
    jflake = "sudo nvim /etc/nixos/flake.nix";
    
    jhypr = "sudo nvim /etc/nixos/modules/${config.networking.hostName}/hyprland.nix";
    
    jbar = "sudo nvim /etc/nixos/modules/${config.networking.hostName}/waybar.nix";
    
    fix-nixos = "sudo systemctl reset-failed && sudo systemctl stop nixos-rebuild-switch-to-configuration.service && sudo systemctl daemon-reload";
    
    clean = "sudo nix-collect-garbage -d";
    
    apps = "sudo nvim /etc/nixos/modules/apps.nix";
    
    startup = "sudo nvim /etc/nixos/modules/startup.nix";
    
    files = "sftp -P 32911 admin@knocker-ssh.playit.plus";
    
    jphone = "bluetoothctl connect A0:0C:E2:7C:97:3C";

    jphone-off = "bluetoothctl disconnect A0:0C:E2:7C:97:3C";
    
    jcal = "ikhal";

    jssh = "ssh admin@knocker-ssh.playit.plus -p 32911";

    cmds = "sudo nvim /etc/nixos/modules/cmds.nix";

    nix-sync = "sudo /etc/nixos/apps/nix-sync";
  };

}

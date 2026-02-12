{ inputs, ... }:

{

 programs.bash.shellAliases = {
    
    jbox = "sudo nvim /etc/nixos/jbox/jbox.nix";
    
    build = "sudo nixos-rebuild switch";
    
    jhome = "sudo nvim /etc/nixos/jbox/home.nix";
    
    jflake = "sudo nvim /etc/nixos/flake.nix";
    
    jhypr = "sudo nvim /etc/nixos/jbox/hyprland.nix";
    
    jbar = "sudo nvim /etc/nixos/jbox/waybar.nix";
    
    jstyle = "sudo nvim /etc/nixos/jbox/style.nix";
    
    fix-nixos = "sudo systemctl reset-failed && sudo systemctl stop nixos-rebuild-switch-to-configuration.service && sudo systemctl daemon-reload";
    
    clean = "sudo nix-collect-garbage -d";
    
    apps = "sudo nvim /etc/nixos/jbox/apps.nix";
    
    startup = "sudo nvim /etc/nixos/jbox/startup.nix";
    
    files = "sftp -P 32911 admin@knocker-ssh.playit.plus";
    
    jphone = "bluetoothctl connect A0:0C:E2:7C:97:3C";
    
    jssh = "ssh admin@knocker-ssh.playit.plus -p 32911";

    cmds = "sudo nvim /etc/nixos/jbox/alias.nix";

    nix-sync = "sudo /etc/nixos/apps/nix-sync";
  };

}

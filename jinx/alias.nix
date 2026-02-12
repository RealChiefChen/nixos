{ input, ... }:

{

 programs.bash.shellAliases = {
    jinx = "sudo nvim /etc/nixos/jinx/jinx.nix";
    build = "sudo nixos-rebuild switch";
    jhome = "sudo nvim /etc/nixos/jinx/home.nix";
    jhypr = "sudo nvim /etc/nixos/jinx/hyprland.nix";
    jbar = "sudo nvim /etc/nixos/jinx/waybar.nix";
    jflake = "sudo nvim /etc/nixos/flake.nix";
    fix-nixos = "sudo systemctl reset-failed && sudo systemctl stop nixos-rebuild-switch-to-configuration.service && sudo systemctl daemon-reload";
    clean = "sudo nix-collect-garbage -d";
    apps = "sudo nvim /etc/nixos/jinx/apps.nix";
    startup = "sudo nvim /etc/nixos/jinx/startup.nix";
    files = "sftp -P 32911 admin@knocker-ssh.playit.plus";
    jphone = "bluetoothctl connect A0:0C:E2:7C:97:3C";
    jphone-off = "bluetoothctl disconnect A0:0C:E2:7C:97:3C";
    jssh = "ssh admin@knocker-ssh.playit.plus -p 32911";
    jcal = "ikhal";
  };

}

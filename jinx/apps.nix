{ pkgs, ... }:

{

  environment.systemPackages = with pkgs; [
	yazi
	kitty
	foot
	neovim
	tmux
	discord
	steam
	firefox
	ncdu
	btop
	cmatrix
	cava
	gimp
	git
    	vlc
    	xclicker
	ffmpeg
	yt-dlp
	mpv
	wofi
	waybar
	pavucontrol
	geeqie
	swww
	mpvpaper
	fastfetch
	brightnessctl
	kdePackages.dolphin
	retroarch-free
  	evince
	wev
	sway-contrib.grimshot
	cool-retro-term
	obsidian
	xclip
	gnome-calculator
	prismlauncher
	unzip
	gedit
	playerctl
	dunst
	libnotify
	khal
  ];

}

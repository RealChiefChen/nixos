{ pkgs, ... }:

{

  environment.systemPackages = with pkgs; [
	htop
	yazi
	kitty
	neovim
	tmux
	discord
	steam
	firefox
	gimp
	ncdu
	btop
	cmatrix
	cava
	git
        vlc
        xclicker
	obs-studio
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
	wev
	sway-contrib.grimshot
	cool-retro-term
	obsidian
	xclip
	gnome-calculator
	prismlauncher
	wget
	unzip
	gedit
	playerctl
	dunst
	libnotify
	qemu_kvm
	qemu
        virt-manager
	uv
	blender
	shotcut
	wine
	wine64
	papers
  	fzf
	khal
	tree
	signal-desktop
	revolt-desktop

  ];

}

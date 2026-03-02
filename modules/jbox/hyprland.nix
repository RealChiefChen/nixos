{ pkgs, lib, config, ... }:

{


  wayland.windowManager.hyprland = {

    enable = true;

    xwayland.enable = true;

    plugins = [

    ];
    
    settings = {
      "ecosystem:no_update_news" = true;
      "ecosystem:no_donation_nag" = true;

      "monitor" = [
        "desc:ONN 100140682 000000000000,preferred,auto,auto"
        "desc:BNQ BenQ GL2460 ABG01609SL0,preferred,auto,auto"
        "desc:HCT HDMI 0x00000001,preferred,auto,auto"
      ];

      "$menu" = "wofi -IS drun";
      "$screenshot" = "grimshot save active ~/Pictures/Screenshots/$(date +'screenshot_%Y-%m-%d-%H%M%S.png')";
      "$screenshot2" = "grimshot save area ~/Pictures/Screenshots/$(date +'screenshot_%Y-%m-%d-%H%M%S.png')";


      exec-once = [
        "waybar"
        "[ workspace 10 silent] kitty --start-as=fullscreen --override='font_size 8' -e btop"
        
	"${pkgs.swww}/bin/swww-daemon"
	"${pkgs.swww}/bin/swww img /etc/nixos/wallpapers/wallpaper1 --transition-type none"
        
	#"${pkgs.mpvpaper}/bin/mpvpaper all /etc/nixos/wallpapers/oneshot.mkv"

	"hyprctl dispatch workspace 1"
      ];

      exec = [
        "gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'"
        "gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3'"
      ];

      "env" = [
        "XCURSOR_SIZE,24"
	"HYPRCURSOR_SIZE,24"
      ];


      general = {
        gaps_in = 2;
        gaps_out = 4;
        border_size = 3;

        #PURPLE
        "col.active_border" = "rgba(800080FF) 45deg";
    
        "col.inactive_border" = "rgba(595959aa)";
	
        resize_on_border = false;
        allow_tearing = false;
        layout = "dwindle";
      };

      workspace = [
      	"10, monitor:HDMI-A-2, default:true"
      	"1, monitor:HDMI-A-1, default:true"
      	"2, monitor:DP-3, default:true"
      ];

      decoration = {
        rounding = 20;
        rounding_power = 0;

        active_opacity = 0.85;
        inactive_opacity = 0.9;

        shadow = {
          enabled = false;
          range = 4;
          render_power = 3;
          color = "rgba(1a1a1aee)";
        };

        blur = {
          enabled = true;
          size = 2;
          passes = 1;

          vibrancy = 0.1696;
        };
      };

      animations = {
        enabled = "yes";

        #        NAME,           X0,   Y0,   X1,   Y1
        bezier = [
	  "easeOutQuint,   0.23, 1,    0.32, 1"
          "easeInOutCubic, 0.65, 0.05, 0.36, 1"
          "linear,         0,    0,    1,    1"
          "almostLinear,   0.5,  0.5,  0.75, 1"
          "quick,          0.15, 0,    0.1,  1"
        ];

        #           NAME,          ONOFF, SPEED, CURVE,        [STYLE]
        animation = [
	  "global,        1,     10,    default"
          "border,        1,     5.39,  easeOutQuint"
          "windows,       1,     4.79,  easeOutQuint"
          "windowsIn,     1,     4.1,   easeOutQuint, popin 87%"
          "windowsOut,    1,     1.49,  linear,       popin 87%"
          "fadeIn,        1,     1.73,  almostLinear"
          "fadeOut,       1,     1.46,  almostLinear"
          "fade,          1,     3.03,  quick"
          "layers,        1,     3.81,  easeOutQuint"
          "layersIn,      1,     4,     easeOutQuint, fade"
          "layersOut,     1,     1.5,   linear,       fade"
          "fadeLayersIn,  1,     1.79,  almostLinear"
          "fadeLayersOut, 1,     1.39,  almostLinear"
          "workspaces,    1,     1.94,  almostLinear, fade"
          "workspacesIn,  1,     1.21,  almostLinear, fade"
          "workspacesOut, 1,     1.94,  almostLinear, fade"
          "zoomFactor,    1,     7,     quick"
        ];
      
      };

      dwindle = {
        pseudotile = true;
        preserve_split = true;
      };

      master = {
        new_status = "master";
      };

      misc = {
        force_default_wallpaper = 1;
        disable_hyprland_logo = true;
        vfr = true;
      };


      input = {
        kb_layout = "us";
        # kb_variant =
        # kb_model =
        # kb_options =
        # kb_rules =

        follow_mouse = 1;

        sensitivity = 0; # -1.0 - 1.0, 0 means no modification.

        touchpad = {
          natural_scroll = false;
        };
      };

      gesture = "3, horizontal, workspace";

      device = {
        name = "epic-mouse-v1";
        sensitivity = -0.5;
      };


      "$mainMod" = "SUPER";

      bind = [
        "$mainMod, Q, exec, kitty"
        "$mainMod, C, killactive"
        "$mainMod, E, exec, dolphin"
        "$mainMod, W, exec, $menu"
        "$mainMod, D, exec, discord"
        "$mainMod, F, exec, firefox"
        "$mainMod, A, fullscreen"
        "$mainMod, S, exec, steam"
        "$mainMod, Z, exec, $screenshot"
        "$mainMod, X, exec, $screenshot2"
        "$mainMod, B, exec, obsidian"
        "$mainMod, G, exec, gedit"
	"$mainMod, P, exec, prismlauncher"
	"$mainMod, R, exec, retroarch"

        "$mainMod, left, movefocus, l"
        "$mainMod, right, movefocus, r"
        "$mainMod, up, movefocus, u"
        "$mainMod, down, movefocus, d"

        # Switch workspaces with mainMod + [0-9]
        "$mainMod, 1, workspace, 1"
        "$mainMod, 2, workspace, 2"
        "$mainMod, 3, workspace, 3"
        "$mainMod, 4, workspace, 4"
        "$mainMod, 5, workspace, 5"
        "$mainMod, 6, workspace, 6"
        "$mainMod, 7, workspace, 7"
        "$mainMod, 8, workspace, 8"
        "$mainMod, 9, workspace, 9"
        "$mainMod, 0, workspace, 10"
        
        # Move active window to a workspace with mainMod + SHIFT + [0-9]
        "$mainMod SHIFT, 1, movetoworkspace, 1"
        "$mainMod SHIFT, 2, movetoworkspace, 2"
        "$mainMod SHIFT, 3, movetoworkspace, 3"
        "$mainMod SHIFT, 4, movetoworkspace, 4"
        "$mainMod SHIFT, 5, movetoworkspace, 5"
        "$mainMod SHIFT, 6, movetoworkspace, 6"
        "$mainMod SHIFT, 7, movetoworkspace, 7"
        "$mainMod SHIFT, 8, movetoworkspace, 8"
        "$mainMod SHIFT, 9, movetoworkspace, 9"
        "$mainMod SHIFT, 0, movetoworkspace, 10"

        # Example special workspace (scratchpad)
        "$mainMod, S, togglespecialworkspace, magic"
        "$mainMod SHIFT, S, movetoworkspace, special:magic"

        # Scroll through existing workspaces with mainMod + scroll
        "$mainMod, mouse_down, workspace, e+1"
        "$mainMod, mouse_up, workspace, e-1"
      ];

      # Move/resize windows with mainMod + LMB/RMB and dragging
      bindm = [
        "$mainMod, mouse:272, movewindow"
        "$mainMod, mouse:273, resizewindow"
      ];

      # Laptop multimedia keys for volume and LCD brightness
      bindel = [
        ",XF86AudioRaiseVolume, exec, wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
        ",XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
        ",XF86AudioMute, exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
        ",XF86AudioMicMute, exec, wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
        ",XF86MonBrightnessUp, exec, brightnessctl -e4 -n2 set 5%+"
        ",XF86MonBrightnessDown, exec, brightnessctl -e4 -n2 set 5%-"
      ];

      # Requires playerctl
      bindl = [
        ", XF86AudioNext, exec, playerctl next"
        ", XF86AudioPause, exec, playerctl play-pause"
        ", XF86AudioPlay, exec, playerctl play-pause"
        ", XF86AudioPrev, exec, playerctl previous"
      ];
      
      "windowrule" = [
        # Ignore maximize requests from apps. You'll probably like this.
        #"suppress_event maximize, class:.*"

        # Fix some dragging issues with XWayland
        #"nofocus,class:^$,title:^$,xwayland:1,floating:1,fullscreen:0,pinned:0"
      ];
  
    };
  
  };

}

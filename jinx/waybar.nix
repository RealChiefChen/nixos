{ config, ... }:

{

  programs.waybar = {
    enable = true;

    settings = [{

      layer = "bottom";
      position = "top";
      

      modules-left = [
        "clock#date"
        "hyprland/workspaces"
        "wlr/taskbar"
      ];
    

      modules-center = [
        "cava#left"
        "clock"
        "cava#right"
      ];
    

      modules-right = [
        "pulseaudio"
        "temperature" 
        "network"
	"custom/vpn"
        "cpu"
        "memory"
        "battery"
        "custom/power"
      ];
    

      "sway/window" = {
        max-length = "50";
      };


      "wlr/taskbar" = {
        "icon-size" = "15";
        "format" = "{icon}";
        "on-click" = "activate";
	"tooltip" = false;
      };


      battery = {
        "bat" = "BAT0";
        
	"states" = {
          "warning" = 30;
          "critical" = 10;
        };
	
	tooltip = false;
        format = "{icon} {capacity}%";
        format-icons = ["" "" "" "" ""];
      };


      "clock#date" = {
	"format" = "{:%a %b %d }";
	"rotate" = 0;
	"tooltip" = false;
      };
    

      clock = {
        "format" = "{:%I:%M:%S %p}";	
	"rotate" = 0;
    	"interval" = 1;
	"tooltip" = false;
      };
    

      "hyprland/workspaces" = {
	"format" = "{name}";
	/*
	"format-icons" = {
          "0" = "";
          "1" = "";
	  "2" = "";
	  "3" = "";
	  "4" = "";
	  "5" = "";
	  "6" = "";
	  "7" = "";
	  "8" = "";
	  "9" = "";
	  "active" = "";
    	};
        */

	"persistent-workspaces" = {
      	  "Virtual-0" = [0 1 2 3 4 5 6 7 8 9];
    	};
      };


      network = {
        "rotate" = 0;
        "format-ethernet" = " ";
        "format-linked" = "  (linked)";
        "format-disconnected" = "󰖪 ";
        "interval" = 2;
	"tooltip" = false;
	"format-wifi" = " {signalStrength}%";
      };

      "custom/vpn" = {
        "interval" = 1;
        "format" = "VPN {}";
        "exec" = "ip add show | grep -qF proton0 && echo ON || echo OFF";
        "tooltip" = false;
        "on-click" = "protonvpn-app";
      };

      "cava#left" = {
        framerate = 30;
        autosens = 1;
        sensitivity = 100;
        bars = 2;
        lower_cutoff_freq = 50;
        higher_cutoff_freq = 10000;
        hide_on_silence = false;
        method = "pulse";
        source = "auto";
        stereo = true;
        reverse = false;
        bar_delimiter = 0;
        monstercat = false;
        waves = false;
        noise_reduction = 0.77;
        input_delay = 2;
        "format-icons" = ["▁" "▂" "▃" "▄" "▅" "▆" "▇" "█" ];
        actions = {
            "on-click-right" = "mode";
        };
      };


      "cava#right" = {
        framerate = 30;
        autosens = 1;
        sensitivity = 100;
        bars = 2;
        lower_cutoff_freq = 50;
        higher_cutoff_freq = 10000;
        hide_on_silence = false;
        method = "pulse";
        source = "auto";
        stereo = true;
        reverse = false;
        bar_delimiter = 0;
        monstercat = false;
        waves = false;
        noise_reduction = 0.77;
        input_delay = 2;
        format-icons = ["▁" "▂" "▃" "▄" "▅" "▆" "▇" "█" ];
        actions = {
            "on-click-right" = "mode";
        };
      };


      "custom/power" = {
        format = " ⏻ ";
        tooltip = false;
        menu = "on-click";
        menu-file = "/etc/nixos/modules/jinx/power_menu.xml";
        menu-actions = {
          "shutdown" = "systemctl poweroff";
          "reboot" = "reboot";
          "suspend" = "systemctl suspend";
          "hibernate" = "systemctl hibernate";
        };
      };


      memory = {
        format = " {percentage}%";
	interval = 5;
	tooltip = false;
      };


      temperature = {
        thermal-zone = 0;
        format = "{temperatureC}°C";
    	tooltip = false;
      }; 


      cpu = {
        format = " {usage}%";
    	interval = 5;
	tooltip = false;
      };


      pulseaudio = {
	format = "{icon} {volume}%";
	format-bluetooth = "{icon} {volume}%";
	format-muted = "";
	format-icons = {
	  "alsa_output.pci-0000_00_1f.3.analog-stereo" = "";
	  "alsa_output.pci-0000_00_1f.3.analog-stereo-muted" = "";
	  "headphones" = "";
	  "handsfree" = "";
	  "headset" = "";
	  "phone" = "";
	  "phone-muted" = "";
	  "portable" = "";
	  "car" = "";
	  "default" = ["" ""];
	};

        tooltip = false;
	scroll-step = 1;
      };


    # settings
    }];


    style = ''
    
         /* Variables */
	@define-color background rgba(0, 0, 0, 0.8);
	@define-color white rgba(255, 255, 255, 1);
	@define-color border rgba(102, 102, 102, 1);

	* {
	    border: none;
	    border-radius: 0px 0px 0px 0px;
	    font-family: "Fira Code", "FontAwesome";
	    font-weight: bold;
	    font-size: 14px;
	    min-height: 0;
	    color: #FFFFFF;
	    background-color: rgba(0, 0, 0, 0);
	}

	window#waybar {
	    background: rgba(0, 0, 0, 0);
	}

	menu {
	    background: rgba(0, 0, 0, 0.8);
	}

	menuitem:hover {
	    background: rgba(102, 102, 102, 0.5);
	}

	#custom-power {
	    background: @background;
	    border-bottom: 2px solid @border;
	    padding: 2px;
	    color: @white;
	}

	#cava.left {
	    background: @background;
	    border-bottom: 2px solid @border;
	    border-left: 2px solid @border;
	    padding: 5px;
	}

	#cava.right {
	    background: @background;
	    border-bottom: 2px solid @border;
	    border-right: 2px solid @border;
	    padding: 5px;
	}

	#workspaces {
	    background: @background;
	    border-bottom: 2px solid @border;
	    padding: 1px;
	    color: @white;
	}

	#workspaces button {
	    color: rgba(0, 0, 0, 0.8);
	    background: @background;
	    border-radius: 4px 4px 4px 4px;
	}

	#workspaces button:hover {
	    background: rgba(102, 102, 102, 0.8);
	    color: @white;
	}

	#workspaces button.active {
	    background-color: rgba(100, 100, 100, 0.8);
	    color: @white;
	}

	#taskbar {
	    background: @background;
	    border-bottom: 2px solid @border; 
	    border-right: 2px solid @border;
	    padding: 1px;
	    color: @white;
	}

	#clock {
	    background: @background;
	    border-bottom: 2px solid @border;
	    padding: 5px;
	}

	#clock.menu {
	    background: @white;
	}

	#battery {
	    background: @background;
	    border-bottom: 2px solid @border;
	    padding: 5px;
	}

	#cpu {
	    background: @background;
	    border-bottom: 2px solid @border;
	    padding: 5px;
	}

	#network {
	    background: @background;
	    border-bottom: 2px solid @border;
	    padding: 5px;
	}

	#custom-vpn { 
	    background: @background;
	    border-bottom: 2px solid @border;
	    padding: 5px;
	}

	#temperature {
	    background: @background;
	    border-bottom: 2px solid @border;
	    padding: 5px;
	}

	#memory {
	    background: @background;
	    border-bottom: 2px solid @border;
	    padding: 5px;
	}

	#pulseaudio {
	    background: @background;
	    border-bottom: 2px solid @border;
	    border-left: 2px solid @border;
	    padding: 5px;
	}

	#battery.warning {
	    color: #FFFF00
	}

	#battery.critical {
	    color: #FF0000
	}

	#battery.plugged {
	    color: #00FF00;
	}

	#battery.charging {
	    color: #00FF00;
	}

	#battery.full {
	    color: #2222FF;
	}

    '';


  # programs.waybar
  };


# EOF
}

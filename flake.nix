/*

   ====================AYO DUMMY REMBER THIS====================
	For new NixOS installs you need to change:
	"Jinx = nixpkgs.lib.nixosSystem" -> "nixos = nixpkgs.lib.nixosSystem"
	This is because a fresh install will not be named Jinx until a restart happens.
	Which doesn't help when you cannot rename configuration.nix because flake.nix is looking for a system named Jinx
	...which you need to restart your mahcine to fix...
	So rename it to nixos -> reboot -> re-rename it to Jinx -> DONE!

*/
{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    hyprland.url = "github:hyprwm/Hyprland";
    flake-parts.url = "github:hercules-ci/flake-parts";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland-plugins = {
      url = "github:hyprwm/hyprland-plugins";
      inputs.hyprland.follows = "hyprland";
    };
  
  };



  outputs = { self, nixpkgs, flake-parts, ... }@inputs: {

    nixosConfigurations = {
    
    
      jbox = nixpkgs.lib.nixosSystem {      
        system = "x86_64-linux";  
        specialArgs = { inherit inputs; };
      
        modules = [
          jbox/jbox.nix
        ];
      };
      
      jinx = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
      
        modules = [
          ./jinx/jinx.nix
        ];
      };
    
    };
  };
}

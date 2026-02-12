{
  description = "My Jbox+Jinx nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    hyprland.url = "github:hyprwm/Hyprland";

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
      
      test = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
      
        modules = [
          ./test.nix
        ];
      };
    
    };
  };
}

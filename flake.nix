{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    hyprland.url = "github:hyprwm/Hyprland";
    flake-parts.url = "github:hercules-ci/flake-parts";
    iamb.url = "github:ulyssa/iamb/latest";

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
          ./hosts/jbox/jbox.nix
        ];
      };
      
      jinx = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
      
        modules = [
          ./hosts/jinx/jinx.nix
        ];
      };
    
    };
  };
}

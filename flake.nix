{
  description = "Home Manager Flake";

  # These inputs are passed to the configuration.nix file, the hyprland one is used to inform what package the system uses for hyprland
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    hyprland.url = "git+https://github.com/hyprwm/Hyprland?submodules=1"; # Get Hyprland from official flake to give more control when installing plugins (see home.nix file)

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    configuredNvim.url = "github:Grayson-Robbins/nvf-config/master";
    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri-flake = {
      url = "github:epireyn/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    vintagestory-nix = {
      url = "git+https://codeberg.org/PierreBorine/vintagestory-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    immich = {
      url = "path:./modules/selfhosted/immich";
    };

    sure = {
      url = "path:./modules/selfhosted/sure";
    };

    grocy = {
      url = "path:./modules/selfhosted/grocy";
    };
    ollama = {
      url = "path:./modules/selfhosted/ollama";
    };
    jellyfin = {
      url = "path:./modules/selfhosted/jellyfin";
    };
  };

  outputs = { 
    self, 
    nixpkgs, 
    home-manager, 
    stylix, 
    niri-flake, 
    configuredNvim, 
    immich,
    sure,
    grocy,
    ollama,
    jellyfin,
    ... 
  }@inputs:
  let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    home_file = import ./hosts/desktop/home.nix; 
    arch_home_file = import ./hosts/arch/home.nix;
  in
  {
    packages."x86_64-linux".default = configuredNvim.packages."x86_64-linux".default;

    nixosConfigurations.desktop = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ./hosts/desktop/default.nix

        niri-flake.nixosModules.niri

          #stylix.nixosModules.stylix

        home-manager.nixosModules.home-manager {
          home-manager = {
            useGlobalPkgs = true; # Use NixOS packages
            useUserPackages = true; # Allow user-specific packages
            users.graysonr = home_file; # Get other home configuration values from home.nix file
          };
        }
      ];
    };

      nixosConfigurations.archnommer = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/arch/default.nix

          niri-flake.nixosModules.niri

          #stylix.nixosModules.stylix

          home-manager.nixosModules.home-manager {
            home-manager = {
              useGlobalPkgs = true; # Use NixOS packages
              useUserPackages = true; # Allow user-specific packages
              users.archnommer = arch_home_file; # Get other home configuration values from home.nix file
            };
          }
        ];
      };

    # Set default config so the rebuild command doesn't require specifying ".#desktop# each time
    nixosConfigurations.nixos = self.nixosConfigurations.desktop;
  };
}

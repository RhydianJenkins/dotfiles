{
  description = "Rhydian's Nix configs";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";

    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-hardware.url = "github:NixOS/nixos-hardware";

    apix.url = "github:rhydianjenkins/apix";

    secrets-file = {
      url = "path:/home/rhydian/.secrets.nix";
      flake = false;
    };
  };

  outputs =
    {
      apix,
      home-manager,
      nix-index-database,
      nixos-hardware,
      nixpkgs,
      nixpkgs-unstable,
      secrets-file,
      ...
    }:
    let
      system = "x86_64-linux";
      username = "rhydian";
      secretsPath = "/home/${username}/.secrets.nix";
      secretsFile = if builtins.pathExists secretsPath then import secretsPath else { };
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
        overlays = [
          (import ./home/customPkgs {
            inherit
              apix
              system
              pkgs-unstable
              ;
          })
        ];
      };

      commonHmModules = [
        ./home/modules
        nix-index-database.homeModules.nix-index
      ];
    in
    {
      nixosConfigurations = {
        uw-laptop = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = {
            inherit secretsFile username;
            hostName = "uw-laptop";
            pkgsUnstable = pkgs-unstable;
          };
          modules = [
            ./system/machines/uw-laptop/hardware-configuration.nix
            ./system/machines/uw-laptop/default.nix
            ./system/modules/common.nix
            ./system/modules/hyprland.nix
            ./system/modules/openlogi.nix
            (nixpkgs-unstable + "/nixos/modules/programs/openlogi.nix")
            nixos-hardware.nixosModules.lenovo-thinkpad-l14-intel
          ];
        };

        home-desktop = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = {
            inherit username;
            hostName = "home-desktop";
            pkgsUnstable = pkgs-unstable;
          };
          modules = [
            ./system/machines/home-desktop/hardware-configuration.nix
            ./system/machines/home-desktop/nvidia.nix
            ./system/modules/common.nix
            ./system/modules/gaming.nix
            ./system/modules/hyprland.nix
            ./system/modules/logiops.nix
            ./system/modules/openlogi.nix
            (nixpkgs-unstable + "/nixos/modules/programs/openlogi.nix")
          ];
        };
      };

      homeConfigurations = {
        hyprland = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = {
            inherit username;
          };
          modules = commonHmModules ++ [
            ./home/modules/hyprland.nix
            ./home/modules/keybase.nix
          ];
        };

        i3 = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = {
            inherit username;
          };
          modules = commonHmModules ++ [
            ./home/modules/i3.nix
            ./home/modules/keybase.nix
          ];
        };
      };

      devShells.${system}.default = pkgs.mkShell {
        packages = [
          home-manager.packages.${system}.default
          pkgs.git
          pkgs.tmux
          pkgs.vim
        ];
      };
    };
}

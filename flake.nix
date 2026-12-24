{
  description = "personal nix configs";
  
  inputs = {
    bnm.url = "github:dopeCape/better-nm";
    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
    sable.url = "github:SableClient/sable-next";
    nix-amd-ai.url = "github:noamsto/nix-amd-ai";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-avf = {
      url = "github:outlawsanzhang/nixos-avf";
      flake = false;
    };
  };

  outputs = inputs@{ self, nixpkgs, home-manager, nixos-hardware, chaotic, nix-amd-ai, nixos-wsl, nixos-avf, ... }: {
    nixosConfigurations."jolteon" = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./hosts/jolteon
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit inputs; };
          home-manager.users.bush = import ./home/systems/jolteon.nix;
          home-manager.backupFileExtension = "backup";
        }
        chaotic.nixosModules.default
      ];
    };

    nixosConfigurations."sylveon" = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./hosts/sylveon
        home-manager.nixosModules.home-manager
        nix-amd-ai.nixosModules.default
        inputs.bnm.nixosModules.default
        inputs.lanzaboote.nixosModules.lanzaboote
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit inputs; };
          home-manager.users.bush = import ./home/systems/sylveon.nix;
          home-manager.backupFileExtension = "backup";
        }
      ];
    };

    nixosConfigurations."wsl" = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        nixos-wsl.nixosModules.default
        ./hosts/wsl
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit inputs; };
          home-manager.users.bush = import ./home/systems/wsl.nix;
          home-manager.backupFileExtension = "backup";
        }
      ];
    };

    nixosConfigurations."avf" = nixpkgs.lib.nixosSystem {
      system = "aarch64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        "${nixos-avf}/avf"
        ./hosts/avf
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit inputs; };
          home-manager.users.bush = import ./home/systems/avf.nix;
          home-manager.backupFileExtension = "backup";
        }
      ];
    };
  };
}

{
  description = "System configuration of cuddles";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-patcher.url = "github:gepbird/nixpkgs-patcher";
    nixpkgs-patch-fix-basalt-monado-build = {
      url = "https://github.com/NixOS/nixpkgs/pull/609617.diff";
      flake = false;
    };
    #nixpkgs-patch-fix-nitrokey-app-build = {
    #  url = "https://github.com/NixOS/nixpkgs/pull/604466.diff";
    #  flake = false;
    #};
    nixpkgs-patch-fix-libmediainfo-build = {
      url = "https://github.com/NixOS/nixpkgs/pull/609797.diff";
      flake = false;
    };
    nixpkgs-xr = {
      url = "github:nix-community/nixpkgs-xr";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-index-database = {
      url = "github:Mic92/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    bedrockonlinux = {
      url = "github:Wyze3306/BedrockOnLinux";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.1.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    occt-nix = {
      url = "github:Daaboulex/OCCT-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sable-next = {
      url = "git+https://git.sable.moe/SableClient/sable-next?ref=latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    pengvin-nix = {
      url = "github:potjesoep/pengvin-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, home-manager, lanzaboote, nixpkgs, nixpkgs-patcher, nixpkgs-xr, nix-index-database, spicetify-nix, pengvin-nix, ... }@inputs:
  {
    nixosConfigurations = {
      nixos = nixpkgs-patcher.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./apps/cli.nix
          ./apps/gaming.nix
          ./apps/media.nix
          ./apps/online.nix
          ./apps/programming.nix
          ./apps/sync.nix
          ./apps/utilities.nix
          ./hardware/cpu/amd.nix
          ./hardware/disks.nix
          ./hardware/gpu/amd-opencl.nix
          ./hardware/gpu/pci-passthrough.nix
          ./hardware/input.nix
          ./hardware/sound.nix
          ./machines/nixos.nix
          ./system/appformats.nix
          ./system/boot.nix
          ./system/desktop.nix
          ./system/locale.nix
          ./system/networking.nix
          ./system/nix.nix
          ./system/virtualization.nix
          ./users/cuddles.nix
          lanzaboote.nixosModules.lanzaboote
          nixpkgs-xr.nixosModules.nixpkgs-xr
          spicetify-nix.nixosModules.spicetify
          pengvin-nix.nixosModules.default
          home-manager.nixosModules.default {
            home-manager = {
              #useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = { inherit inputs; };
              sharedModules = [
                ./home-manager/modules/editor.nix
                ./home-manager/modules/git.nix
                ./home-manager/modules/shell.nix
                ./home-manager/modules/termutils.nix
                ./home-manager/modules/xdg.nix
                nix-index-database.homeModules.nix-index
                nixpkgs-xr.nixosModules.nixpkgs-xr
              ];
              users.cuddles = ./home-manager/home.nix;
            };
          }
        ];
        specialArgs = inputs // { inherit inputs; };
      };
      nixos-laptop = nixpkgs-patcher.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./apps/cli.nix
          ./apps/gaming.nix
          ./apps/media.nix
          ./apps/online.nix
          ./apps/programming.nix
          ./apps/sync.nix
          ./apps/utilities.nix
          ./hardware/cpu/amd.nix
          ./hardware/disks.nix
          ./hardware/gpu/amd-opencl.nix
          ./hardware/input.nix
          ./hardware/sound.nix
          ./machines/nixos-laptop.nix
          ./system/appformats.nix
          ./system/boot.nix
          ./system/desktop.nix
          ./system/locale.nix
          ./system/networking.nix
          ./system/nix.nix
          ./system/virtualization.nix
          ./users/cuddles.nix
          lanzaboote.nixosModules.lanzaboote
          spicetify-nix.nixosModules.spicetify
        ];
        specialArgs = inputs // { inherit inputs; };
      };
    };
  };
}

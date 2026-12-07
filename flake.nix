{

  ### FLAKE INPUTS ###
  inputs = {

    # Nix repo
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-flatpak.url = "github:NixOS/nixpkgs/51effaf9783e0226281ad10e95a4af6c8a145316";

    # Hardware support
    nixos-hardware.url = "github:nixos/nixos-hardware";

    # Flake utilities
    haumea.url = "github:nix-community/haumea";
    agenix.url = "github:ryantm/agenix";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Apps
    pocket-id-nixos = {
      url = "github:ogglord/pocket-id-nixos";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixarr.url = "github:nix-media-server/nixarr";
    # noctalia = {
    #   url = "github:noctalia-dev/noctalia-shell";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    # helium = {
    #   url = "github:AlvaroParker/helium-nix";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

  };

  ### FLAKE OUTPUTS ###
  outputs = inputs@{ self, nixpkgs, haumea, ... }: let
   
    # Loads nix modules
    nixModules = haumea.lib.load {
      src = ./modules;
      loader = haumea.lib.loaders.path;
    };

    # Loads home modules
    homeModules = haumea.lib.load {
      src = ./home;
      loader = haumea.lib.loaders.path;
    };

    secretFiles = let
      secretDir = ./secrets;
      entries = builtins.readDir secretDir;
      ageFiles = nixpkgs.lib.filterAttrs
        (name: type:
          type == "regular"
          && nixpkgs.lib.hasSuffix ".age" name
        )
        entries;
    in
      nixpkgs.lib.mapAttrs'
        (filename: _:
          nixpkgs.lib.nameValuePair
            (nixpkgs.lib.removeSuffix ".age" filename)
            (secretDir + "/${filename}")
        )
        ageFiles;

  in {

    # Automatically create NixOS hosts from ./hosts/serveres & ./hosts/personal
    nixosConfigurations = let

      # Function to pull all host files
      loadHosts = src: haumea.lib.load {
        inherit src;
        loader = haumea.lib.loaders.path;
      };

      # Function to dynamically create new hosts via host name 
      mkHost = hostName: hostModules: hostRole: nixpkgs.lib.nixosSystem {

        # Passing vars
        specialArgs = { inherit inputs nixModules homeModules secretFiles; };

        # Additional config
        modules = [

          # Define hostname
          { networking.hostName = hostName; }

          # Universal configuration
          nixModules.roles.base
          hostRole

          # Configuration file
          hostModules.configuration

        ];

      };

      # Pulls server hosts
      serverHosts = nixpkgs.lib.mapAttrs
        (hostName: hostModules:
          mkHost hostName hostModules nixModules.roles.server)
        (loadHosts ./hosts/servers);

      # Pulls dekstop hosts
      desktopHosts = nixpkgs.lib.mapAttrs
        (hostName: hostModules:
          mkHost hostName hostModules nixModules.roles.desktop)
        (loadHosts ./hosts/desktops);

    # Return server & desktop hosts
    in serverHosts // desktopHosts;

  };

}



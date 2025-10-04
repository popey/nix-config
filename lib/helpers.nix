{
  inputs,
  outputs,
  stateVersion,
  ...
}:
rec {
  forAllSystems = inputs.nixpkgs.lib.genAttrs [
    "aarch64-linux"
    "x86_64-linux"
    "aarch64-darwin"
    "x86_64-darwin"
  ];

  # Generate configurations for each type
  generateConfigs =
    configType: systems: typeDefaults:
    let
      filteredSystems = inputs.nixpkgs.lib.filterAttrs (name: config: config.type == configType) systems;
    in
    inputs.nixpkgs.lib.mapAttrs (name: config: mkSystemConfig name config typeDefaults) filteredSystems;

  mkDarwin =
    {
      hostname,
      username ? "alan",
      platform ? "aarch64-darwin",
    }:
    inputs.nix-darwin.lib.darwinSystem {
      system = platform;
      specialArgs = {
        inherit
          inputs
          outputs
          hostname
          username
          ;
      };
      modules = [
        inputs.determinate.darwinModules.default
        inputs.mac-app-util.darwinModules.default
        inputs.nix-homebrew.darwinModules.nix-homebrew
        inputs.nix-index-database.darwinModules.nix-index
        ../darwin
      ];
    };

  # Helper function for generating home-manager configs
  mkHome =
    {
      hostname,
      username ? "alan",
      platform ? "aarch64-darwin",
    }:
    inputs.home-manager.lib.homeManagerConfiguration {
      pkgs = inputs.nixpkgs.legacyPackages.${platform};
      extraSpecialArgs = {
        inherit
          inputs
          outputs
          hostname
          username
          stateVersion
          ;
      };
      modules = [
        inputs.catppuccin.homeModules.catppuccin
        inputs.mac-app-util.homeManagerModules.default
        inputs.nix-index-database.homeModules.nix-index
        ../home
      ];
    };

  # Helper function to create system configurations based on type
  mkSystemConfig =
    name: config: typeDefaults:
    let
      # Get type-specific defaults
      defaults = typeDefaults.${config.type} or { };
      # Merge system config with defaults
      finalConfig = defaults // config;
      # Filter config to only include parameters expected by helper functions
      helperConfig = {
        hostname = name;
        username = finalConfig.username;
        platform = finalConfig.platform;
      };
    in
    helperConfig;
}

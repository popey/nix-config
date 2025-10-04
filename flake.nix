{
  description = "Nix Darwin configuration for macOS with Home Manager";

  inputs = {
    catppuccin = {
      url = "github:catppuccin/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/*";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mac-app-util = {
      url = "github:hraban/mac-app-util";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
    nix-index-database = {
      url = "github:Mic92/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nix-darwin,
      nixpkgs,
      ...
    }@inputs:
    let
      inherit (self) outputs;
      # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
      stateVersion = "25.05";
      helper = import ./lib { inherit inputs outputs stateVersion; };

      # System registry - central definition of all systems and their properties
      systems = {
        # Darwin systems
        asimos = {
          type = "darwin";
        };
        tessl8 = {
          type = "darwin";
        };
      };

      # Type defaults for different system types
      typeDefaults = {
        darwin = {
          username = "alan";
          platform = "aarch64-darwin";
        };
      };
    in
    {
      # Expose lib so it can be used by the helper functions
      lib = helper;

      darwinConfigurations = nixpkgs.lib.mapAttrs (name: config: helper.mkDarwin config) (
        helper.generateConfigs "darwin" systems typeDefaults
      );

      homeConfigurations =
        let
          allHomes = helper.generateConfigs "darwin" systems typeDefaults;
        in
        nixpkgs.lib.mapAttrs' (
          name: config: nixpkgs.lib.nameValuePair "${config.username}@${name}" (helper.mkHome config)
        ) allHomes;
      # Custom packages and modifications, exported as overlays
      overlays = import ./overlays { inherit inputs; };
      # Custom packages; accessible via 'nix build', 'nix shell', etc
      packages = helper.forAllSystems (
        system:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
            overlays = builtins.attrValues self.overlays;
          };
        in
        import ./pkgs pkgs
      );
      # Formatter for .nix files, available via 'nix fmt'
      formatter = helper.forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt-rfc-style);

      # Creates a devshell for working with this flake via direnv.
      devShells = helper.forAllSystems (
        system:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
        in
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              bc
              git
              home-manager
              inputs.determinate.packages.${system}.default
              jq
              just
              micro
              nh
              nil
              nixfmt-tree
              nixpkgs-fmt
              nix-output-monitor
              nvd
              sops
              tree
            ];
          };
        }
      );
    };
}

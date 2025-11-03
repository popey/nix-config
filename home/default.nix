{
  inputs,
  lib,
  outputs,
  pkgs,
  stateVersion,
  username,
  ...
}:
{
  imports = [
    ./desktop
    ./development
    ./terminal
    ./user
  ];

  # Enable the Catppuccin theme
  catppuccin = {
    flavor = "mocha";
  };

  home = {
    inherit stateVersion;
    inherit username;
    homeDirectory = if pkgs.stdenv.isDarwin then "/Users/${username}" else "/home/${username}";
  };

  news.display = "silent";

  nix =
    let
      flakeInputs = lib.filterAttrs (_: lib.isType "flake") inputs;
    in
    {
      package = pkgs.nix;
      settings = {
        experimental-features = "nix-command flakes";
        # Workaround for https://github.com/NixOS/nix/issues/9574
        nix-path = lib.mapAttrsToList (n: _: "${n}=flake:${n}") flakeInputs;
        warn-dirty = false;
      };
    };

  nixpkgs = {
    overlays = [
      # Overlays defined via overlays/default.nix and pkgs/default.nix
      outputs.overlays.localPackages
      outputs.overlays.modifiedPackages
      outputs.overlays.unstablePackages
    ];
    config = {
      allowUnfree = true;
      # Workaround for SBCL test failures on Darwin
      # See: https://github.com/NixOS/nixpkgs/issues
      permittedInsecurePackages = [];
      packageOverrides = pkgs: {
        sbcl = pkgs.sbcl.override { };
      };
    };
  };

  programs = {
    home-manager = {
      enable = true;
    };
    nh = {
      enable = true;
      clean = {
        dates = "weekly";
        enable = true;
        extraArgs = "--keep 2 --keep-since 5d";
      };
    };
    nix-index.enable = true;
  };
}

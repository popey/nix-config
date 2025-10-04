# This file defines overlays
{ inputs, ... }:
{
  # Bring in local packages from the 'pkgs/' directory
  localPackages = final: _prev: import ../pkgs final.pkgs;

  # Change versions, add patches, set compilation flags, anything really.
  # https://nixos.wiki/wiki/Overlays
  modifiedPackages = _final: prev: {
  };

  # When applied, Nixpkgs unstable  will be accessible via 'pkgs.unstable'
  unstablePackages = final: _prev: {
    unstable = import inputs.nixpkgs-unstable {
      inherit (final) system;
      config.allowUnfree = true;
    };
  };
}

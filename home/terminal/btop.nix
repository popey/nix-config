{
  config,
  lib,
  pkgs,
  ...
}:
{
  catppuccin.btop.enable = config.programs.btop.enable;

  programs = {
    btop = {
      enable = true;
    };
  };

  xdg = lib.mkIf pkgs.stdenv.isLinux {
    desktopEntries = {
      btop = {
        name = "btop++";
        noDisplay = true;
      };
    };
  };
}

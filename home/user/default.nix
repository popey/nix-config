{
  config,
  lib,
  ...
}:
{
  programs = {
    # Git configuration
    git = lib.mkIf config.programs.git.enable {
      userEmail = "alan@popey.com";
      userName = "Alan Pope";
    };
  };
}

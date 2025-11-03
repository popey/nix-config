{
  config,
  lib,
  ...
}:
{
  programs = {
    # Git configuration
    git = lib.mkIf config.programs.git.enable {
      settings = {
        user = {
          email = "alan@popey.com";
          name = "Alan Pope";
        };
      };
    };
  };
}

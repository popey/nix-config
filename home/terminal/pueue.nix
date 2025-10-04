{
  pkgs,
  ...
}:
let
  shellAliases = {
    pq = "${pkgs.pueue}/bin/pueue";
  };
in
{
  programs = {
    bash.shellAliases = shellAliases;
    fish.shellAliases = shellAliases;
    zsh.shellAliases = shellAliases;
  };

  services = {
    pueue = {
      enable = true;
      # https://github.com/Nukesor/pueue/wiki/Configuration
      settings = {
        daemon = {
          default_parallel_tasks = 1;
        };
      };
    };
  };
}

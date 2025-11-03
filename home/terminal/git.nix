{
  config,
  pkgs,
  ...
}:
let
  shellAliases = {
    gitso = "${pkgs.git}/bin/git --signoff";
  };
in
{
  catppuccin = {
    delta.enable = config.programs.delta.enable;
    #gitui.enable = config.programs.gitui.enable;
  };

  home = {
    packages = with pkgs; [
      git-igitt # git log/graph
      gitsign # Sign Git commits and tags with Sigstore
      pre-commit # Git pre-commit hooks
    ];
  };

  programs = {
    bash = {
      inherit shellAliases;
    };
    fish = {
      inherit shellAliases;
    };
    delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        hyperlinks = true;
        line-numbers = true;
        side-by-side = true;
      };
    };
    git = {
      enable = true;
      settings = {
        advice = {
          statusHints = false;
        };
        alias = {
          ci = "commit";
          cl = "clone";
          co = "checkout";
          puff = "pull --ff-only";
          purr = "pull --rebase";
          fucked = "reset --hard";
          graph = "log --color --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit";
        };
        diff = {
          colorMoved = "default";
        };
        push = {
          default = "matching";
        };
        pull = {
          rebase = false;
        };
        init = {
          defaultBranch = "main";
        };
      };
      ignores = [
        "*.log"
        "*.out"
        ".DS_Store"
        "bin/"
        "dist/"
        "direnv*"
        "result*"
      ];
    };
    gitui = {
      enable = false;
    };
    zsh = {
      inherit shellAliases;
    };
  };
}

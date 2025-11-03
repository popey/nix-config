{
  config,
  inputs,
  lib,
  pkgs,
  username,
  ...
}:
{
  # Determinate Nix darwin module configuration
  determinate-nix = {
    customSettings = {
      experimental-features = "nix-command flakes";
      extra-experimental-features = "parallel-eval";
      lazy-trees = true;
      # Enable parallel evaluation across all cores
      eval-cores = 0;
      warn-dirty = false;
    };
  };

  # Only install the docs I use
  documentation.enable = true;
  documentation.doc.enable = false;
  documentation.info.enable = false;
  documentation.man.enable = true;

  environment = {
    shells = [ pkgs.zsh ];
    systemPackages = with pkgs; [
      # Essential system utilities
      autoraise
      curl
      just
      m-cli
      mas
      plistwatch
      # Additional GUI applications at system level
      #obs-studio        # Screen recording/streaming
      #docker           # Containerization
    ];
    variables = {
      SHELL = "${pkgs.zsh}/bin/zsh";
    };
  };

  # Enable fonts from nixpkgs
  fonts.packages = with pkgs; [
    nerd-fonts.blex-mono
    nerd-fonts.fira-code
    nerd-fonts.meslo-lg
    nerd-fonts.ubuntu
    nerd-fonts.iosevka-term
  ];

  homebrew = {
    enable = true;
    taps = [
      "anchore/syft"
      "anchore/grype"
      "anchore/grant"
    ];
    casks = [
      "1password"
      #"conductor" # fails to install 2025-10-20
      "docker-desktop"
      "granola"
      "loom"
      "love"
      "linear-linear"
      "notion"
      "obs"
      "sublime-text"
      "sublime-merge"
      "telegram"
    ];
    brews = [
      "syft"
      "grype"
      "grant"
      "lynx"
      "imagemagick"
      "nvm"
    ];
    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "zap";
    };
  };

  nix-homebrew = {
    enable = true;
    enableRosetta = if (pkgs.system == "aarch64-darwin") then true else false;
    autoMigrate = true;
    user = "${username}";
    mutableTaps = true;
  };

  nix =
    let
      flakeInputs = lib.filterAttrs (_: lib.isType "flake") inputs;
    in
    {
      settings = {
        # Workaround for https://github.com/NixOS/nix/issues/9574
        nix-path = config.nix.nixPath;
      };
      # Determinate uses its own daemon to manage the Nix installation that
      # conflicts with nix-darwin’s native Nix management.
      enable = false;
      # Disable channels
      channel.enable = false;
      # Make flake registry and nix path match flake inputs
      registry = lib.mapAttrs (_: flake: { inherit flake; }) flakeInputs;
      nixPath = lib.mapAttrsToList (n: _: "${n}=flake:${n}") flakeInputs;
    };

  programs = {
    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
    info.enable = false;
    nix-index-database.comma.enable = true;
    # Create /etc/zshrc that loads the nix-darwin environment.
    zsh.enable = true;
  };

  # Enable sudo authentication with Touch ID
  security.pam.services.sudo_local.touchIdAuth = true;

  services = {
    openssh.enable = true;
    tailscale.enable = true;
  };

  system = {
    # macOS system settings
    defaults = {
      # Dock settings
      dock = {
        autohide = true;
        orientation = "bottom";
        show-recents = false;
        tilesize = 48;
      };

      # Finder settings
      finder = {
        AppleShowAllExtensions = true;
        AppleShowAllFiles = true;
        CreateDesktop = false; # Don't show desktop icons
        ShowPathbar = true;
        ShowStatusBar = true;
      };

      # Global macOS settings
      NSGlobalDomain = {
        AppleShowAllExtensions = true;
        InitialKeyRepeat = 14;
        KeyRepeat = 1;
        ApplePressAndHoldEnabled = false; # Enable key repeat
        NSAutomaticCapitalizationEnabled = false;
        NSAutomaticDashSubstitutionEnabled = false;
        NSAutomaticPeriodSubstitutionEnabled = false;
        NSAutomaticQuoteSubstitutionEnabled = false;
        NSAutomaticSpellingCorrectionEnabled = false;
      };

      # Login window settings
      loginwindow.GuestEnabled = false;

      # Screen capture settings
      screencapture = {
        location = "~/Pictures/Screenshots";
        type = "png";
      };
    };
    # Set the primary user for system defaults
    primaryUser = "${username}";
    # Used for backwards compatibility, please read the changelog before changing.
    stateVersion = 6;
  };
}

{
  pkgs,
  ...
}:
let
  shellAliases = {
    banner = "${pkgs.figlet}/bin/figlet";
    banner-color = "${pkgs.figlet}/bin/figlet $argv | ${pkgs.dotacat}/bin/dotacat";
    egrep = "${pkgs.gnugrep}/bin/egrep --color=auto";
    fgrep = "${pkgs.gnugrep}/bin/fgrep --color=auto";
    #glow = "${pkgs.frogmouth}/bin/frogmouth";
    fm = "${pkgs.frogmouth}/bin/frogmouth";
    grep = "${pkgs.gnugrep}/bin/grep --color=auto";
    hr = ''${pkgs.hr}/bin/hr "─━"'';
    lolcat = "${pkgs.dotacat}/bin/dotacat";
    lsusb = "${pkgs.cyme}/bin/cyme --headings";
    rsync-copy = "${pkgs.rsync}/bin/rsync --archive --block-size=131072 --human-readable --info=progress2 --inplace --no-compress --partial --stats";
    rsync-mirror = "${pkgs.rsync}/bin/rsync --archive --block-size=131072 --delete --human-readable --info=progress2 --no-compress --inplace --partial --stats";
    ruler = ''${pkgs.hr}/bin/hr "╭─³⁴⁵⁶⁷⁸─╮"'';
    speedtest = "${pkgs.speedtest-go}/bin/speedtest-go";
    wormhole = "${pkgs.wormhole-rs}/bin/wormhole-rs";
  };
in
{
  imports = [
    ./atuin.nix # Modern Unix shell history
    ./bat.nix # Modern Unix `cat`
    ./bottom.nix # Modern Unix `top`
    ./btop.nix # Modern Unix `htop`
    #./cava.nix # Terminal audio visualizer
    ./dircolors.nix # Terminal colors
    ./direnv.nix # Modern Unix `env`
    ./eza.nix # Modern Unix `ls`
    ./fastfetch.nix # Modern Unix `neofetch`
    ./fd.nix # Modern Unix `find`
    ./fzf.nix # Terminal fuzzy finder
    ./gh.nix # Terminal GitHub client`
    ./git.nix # Terminal Git client
    ./gpg.nix # Terminal GPG
    ./jq.nix # Terminal JSON processor
    ./micro.nix # Terminal text editor
    ./pueue.nix # Terminal task manager
    ./rclone.nix # Terminal cloud storage sync
    ./ripgrep.nix # Modern Unix `grep`
    ./starship.nix # Modern Unix prompt
    ./tldr.nix # Modern Unix `man`
    ./yazi.nix # Modern Unix `mc`
    ./yt-dlp.nix # Terminal YouTube downloader
    ./zoxide.nix # Modern Unix `cd`
  ];
  home = {
    sessionPath = [ "$HOME/bin" ];
    packages = with pkgs; [
      #bats # Bash testing framework
      bc # Terminal calculator
      bandwhich # Modern Unix `iftop`
      bmon # Modern Unix `iftop`
      byobu # Tmux frontend
      croc # Terminal file transfer
      cyme # Modern Unix `lsusb`
      dogdns # Modern Unix `dig`
      dotacat # Modern Unix lolcat
      dua # Modern Unix `du`
      duf # Modern Unix `df`
      du-dust # Modern Unix `du`
      entr # Modern Unix `watch`
      figlet # Terminal ASCII banners
      file # Terminal file info
      frogmouth # Terminal markdown viewer
      fselect # Modern Unix find with SQL-like syntax
      gdu
      glow
      gping # Modern Unix `ping`
      hexyl # Modern Unix `hexedit`
      hr # Terminal horizontal rule
      hyperfine # Terminal benchmarking
      iperf3 # Terminal network benchmarking
      jpegoptim # Terminal JPEG optimizer
      magic-wormhole-rs # Terminal file transfer
      marp-cli # Terminal Markdown presenter
      mprocs # Terminal parallel process runner
      mtr # Modern Unix `traceroute`
      ncdu
      netdiscover # Modern Unix `arp`
      nvtopPackages.apple # GPU monitor for Apple Silicon
      optipng # Terminal PNG optimizer
      procs # Modern Unix `ps`
      rsync # Traditional `rsync`
      sd # Modern Unix `sed`
      speedtest-go # Terminal speedtest.net
      timer # Terminal timer
      toilet # Like figlet, but better
      unzip # Terminal ZIP extractor
      upterm # Terminal sharing
      vhs # Terminal GIF recorder
      vim # Terminal text editor
      wget # Terminal HTTP client
      wget2 # Terminal HTTP client
      xh # Terminal HTTP client
      yq-go # Terminal `jq` for YAML
    ];
  };

  programs = {
    bash.shellAliases = shellAliases;
    fish.shellAliases = shellAliases;
    zsh = {
      autosuggestion.enable = true;
      enable = true;
      enableCompletion = true;
      shellAliases = shellAliases;
      syntaxHighlighting.enable = true;
    };
  };
}

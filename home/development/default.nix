{
  pkgs,
  ...
}:
{
  home = {
    packages = with pkgs; [
      nodejs_24 # Node.js
      python3 # Python
      uv # Python package manager
      cargo # Rust package manager
      shellcheck # for script checking
      #picotool # needed by pico-sdk
      pkg-config # needed by pico-sdk
      # needed for pico-sdk (required for yarg-lang)
      gcc-arm-embedded.out
      # needed for yarg-lang
      cmake
      vsce
      ninja
    ];
  };
  programs = {
    # More configuration options available
    # https://nix-community.github.io/home-manager/options.xhtml#opt-programs.claude-code.enable
    claude-code = {
      enable = true;
    };
    # More configuration options available
    # https://nix-community.github.io/home-manager/options.xhtml#opt-programs.go.enable
    go = {
      enable = true;
    };
  };
}

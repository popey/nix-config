{
  pkgs,
  ...
}:
{
  home = {
    # Applications to install
    packages = with pkgs; [
      audacity # Audio editor
      code-cursor # AI code editor based on vscode
      discord # Chat
      ffmpeg-full.bin
      signal-desktop-bin
      slack # Team communication
      spotify # Music streaming
      stats # System monitor in the menu bar
      syncthing-macos # Syncthing
      # telegram-desktop # Moved to Homebrew (Qt6 Wayland dependency issue)
      utm # Virtual machines
      whatsapp-for-mac # WhatsApp
      zoom-us # Video conferencing
    ];
  };

  programs = {
    chromium = {
      enable = true;
      package = pkgs.google-chrome;
      extensions = [
        { id = "aeblfdkhhhdcdjpifhhbdiojplfjncoa"; } # 1Password
        { id = "mnjggcdmjocbbbhaepdhchncahnbgone"; } # SponsorBlock for YouTube
        { id = "gebbhagfogifgggkldgodflihgfeippi"; } # Return YouTube Dislike
      ];
    };
    ghostty = {
      enable = true;
      package = pkgs.ghostty-bin;
      settings = {
        font-family = "BlexMono Nerd Font Mono";
        font-size = 20;
      };
    };
    vscode = {
      enable = true;
    };
  };
}

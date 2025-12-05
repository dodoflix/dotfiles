# Font configuration
{
  lib,
  config,
  pkgs,
  ...
}: {
  fonts = {
    enableDefaultPackages = true;

    packages = with pkgs; [
      # Nerd fonts
      (nerdfonts.override {
        fonts = [
          "FiraCode"
          "JetBrainsMono"
          "Hack"
          "Iosevka"
        ];
      })

      # Sans-serif
      inter
      roboto
      noto-fonts

      # Serif
      noto-fonts-emoji
      liberation_ttf

      # CJK support
      noto-fonts-cjk-sans

      # Icons
      font-awesome
    ];

    fontconfig = {
      defaultFonts = {
        serif = ["Noto Serif" "Liberation Serif"];
        sansSerif = ["Inter" "Roboto" "Noto Sans"];
        monospace = ["JetBrainsMono Nerd Font" "Fira Code"];
        emoji = ["Noto Color Emoji"];
      };
    };
  };
}


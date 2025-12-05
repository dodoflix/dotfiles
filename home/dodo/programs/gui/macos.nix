# macOS GUI programs configuration
{
  config,
  lib,
  pkgs,
  ...
}: {
  imports = [
    # Import cross-platform configs that work on macOS
    ./kitty.nix
    # Firefox is tricky on macOS via nix - better to use Homebrew cask
  ];

  # Alacritty as alternative terminal (native macOS support)
  programs.alacritty = {
    enable = true;
    settings = {
      window = {
        padding = {
          x = 10;
          y = 10;
        };
        decorations = "buttonless";
        opacity = 0.95;
      };

      font = {
        normal = {
          family = "JetBrainsMono Nerd Font";
          style = "Regular";
        };
        size = 14.0;
      };

      colors = {
        # Catppuccin Mocha
        primary = {
          background = "#1e1e2e";
          foreground = "#cdd6f4";
        };
      };
    };
  };

  # Kitty modifications for macOS
  programs.kitty.settings = {
    # macOS specific
    macos_option_as_alt = "both";
    macos_quit_when_last_window_closed = true;
    macos_window_resizable = true;
    macos_thicken_font = 0.5;
  };
}


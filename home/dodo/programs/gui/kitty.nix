# Kitty terminal configuration
{
  config,
  lib,
  pkgs,
  ...
}: {
  programs.kitty = {
    enable = true;

    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };

    theme = "Catppuccin-Mocha";

    settings = {
      # Window
      window_padding_width = 10;
      hide_window_decorations = "yes";
      confirm_os_window_close = 0;

      # Cursor
      cursor_shape = "beam";
      cursor_blink_interval = 0;

      # URLs
      url_style = "curly";
      detect_urls = true;

      # Bell
      enable_audio_bell = false;
      visual_bell_duration = 0;

      # Scrollback
      scrollback_lines = 10000;

      # Performance
      repaint_delay = 10;
      input_delay = 3;
      sync_to_monitor = true;
    };

    keybindings = {
      "ctrl+shift+enter" = "new_window_with_cwd";
      "ctrl+shift+t" = "new_tab_with_cwd";
    };
  };
}


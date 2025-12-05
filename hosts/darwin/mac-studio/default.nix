# Mac Studio / Mac Mini configuration
{
  inputs,
  outputs,
  lib,
  config,
  pkgs,
  ...
}: {
  imports = [
    ../common
  ];

  networking.hostName = "mac-studio";

  users.users.dodo = {
    name = "dodo";
    home = "/Users/dodo";
    shell = pkgs.zsh;
  };

  nix-homebrew = {
    enable = true;
    user = "dodo";
    autoMigrate = true;
  };

  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      cleanup = "zap";
      upgrade = true;
    };

    casks = [
      "raycast"
      "arc"
      "1password"
      "discord"
      "slack"
      "spotify"
      "docker"
      "visual-studio-code"
      "iterm2"
      "obsidian"
      # Development tools for workstation
      "tableplus"
      "insomnia"
    ];
  };

  # Desktop Mac specific settings
  system.defaults = {
    dock = {
      autohide = false; # Larger screen, keep dock visible
      tilesize = 48;
      show-recents = false;
      mru-spaces = false;
    };

    finder = {
      AppleShowAllExtensions = true;
      AppleShowAllFiles = true;
      FXDefaultSearchScope = "SCcf";
      FXPreferredViewStyle = "Nlsv";
      ShowPathbar = true;
    };

    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      InitialKeyRepeat = 15;
      KeyRepeat = 2;
      NSAutomaticSpellingCorrectionEnabled = false;
    };
  };

  security.pam.enableSudoTouchIdAuth = true;

  fonts.packages = with pkgs; [
    (nerdfonts.override {fonts = ["JetBrainsMono" "FiraCode"];})
  ];

  programs.zsh.enable = true;

  system.stateVersion = 4;
}


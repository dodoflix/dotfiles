# macOS MacBook configuration (nix-darwin)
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

  # Hostname
  networking.hostName = "macbook";

  # User configuration
  users.users.dodo = {
    name = "dodo";
    home = "/Users/dodo";
    shell = pkgs.zsh;
  };

  # Homebrew packages (for apps not in nixpkgs)
  nix-homebrew = {
    enable = true;
    user = "dodo";
    # Automatically migrate existing Homebrew installations
    autoMigrate = true;
  };

  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      cleanup = "zap";
      upgrade = true;
    };

    # Taps
    taps = [
      "homebrew/services"
    ];

    # CLI tools (prefer nixpkgs when possible)
    brews = [
      # Add brew packages not available in nixpkgs
    ];

    # GUI apps (casks)
    casks = [
      "raycast" # Spotlight replacement
      "arc" # Browser
      "1password" # Password manager
      "discord"
      "slack"
      "spotify"
      "notion"
      "figma"
      "docker"
      "visual-studio-code"
      "iterm2"
      "obsidian"
    ];

    # Mac App Store apps (requires mas)
    masApps = {
      # "App Name" = app_id;
      # Xcode = 497799835;
    };
  };

  # macOS system preferences
  system.defaults = {
    # Dock
    dock = {
      autohide = true;
      autohide-delay = 0.0;
      autohide-time-modifier = 0.4;
      show-recents = false;
      static-only = true;
      mru-spaces = false;
      tilesize = 48;
    };

    # Finder
    finder = {
      AppleShowAllExtensions = true;
      AppleShowAllFiles = true;
      FXDefaultSearchScope = "SCcf"; # Current folder
      FXEnableExtensionChangeWarning = false;
      FXPreferredViewStyle = "Nlsv"; # List view
      ShowPathbar = true;
      ShowStatusBar = true;
    };

    # Global
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      AppleKeyboardUIMode = 3;
      ApplePressAndHoldEnabled = false;
      InitialKeyRepeat = 15;
      KeyRepeat = 2;
      NSAutomaticCapitalizationEnabled = false;
      NSAutomaticDashSubstitutionEnabled = false;
      NSAutomaticPeriodSubstitutionEnabled = false;
      NSAutomaticQuoteSubstitutionEnabled = false;
      NSAutomaticSpellingCorrectionEnabled = false;
      NSDocumentSaveNewDocumentsToCloud = false;
      NSNavPanelExpandedStateForSaveMode = true;
      NSNavPanelExpandedStateForSaveMode2 = true;
      _HIHideMenuBar = false;
    };

    # Trackpad
    trackpad = {
      Clicking = true;
      TrackpadRightClick = true;
      TrackpadThreeFingerDrag = true;
    };

    # Screenshots
    screencapture = {
      location = "~/Pictures/Screenshots";
      type = "png";
    };

    # Login window
    loginwindow = {
      GuestEnabled = false;
    };
  };

  # Keyboard settings
  system.keyboard = {
    enableKeyMapping = true;
    remapCapsLockToEscape = true;
  };

  # Touch ID for sudo
  security.pam.enableSudoTouchIdAuth = true;

  # Fonts
  fonts.packages = with pkgs; [
    (nerdfonts.override {fonts = ["JetBrainsMono" "FiraCode"];})
    inter
  ];

  # System packages
  environment.systemPackages = with pkgs; [
    vim
    git
    curl
    wget
  ];

  # Enable zsh
  programs.zsh.enable = true;

  # Used for backwards compatibility
  system.stateVersion = 4;
}


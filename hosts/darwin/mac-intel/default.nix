# Intel Mac configuration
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

  networking.hostName = "mac-intel";

  users.users.dodo = {
    name = "dodo";
    home = "/Users/dodo";
    shell = pkgs.zsh;
  };

  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      cleanup = "zap";
    };

    casks = [
      "raycast"
      "1password"
      "discord"
      "visual-studio-code"
      "iterm2"
    ];
  };

  system.defaults = {
    dock = {
      autohide = true;
      tilesize = 48;
      show-recents = false;
    };

    finder = {
      AppleShowAllExtensions = true;
      FXDefaultSearchScope = "SCcf";
      FXPreferredViewStyle = "Nlsv";
    };

    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      InitialKeyRepeat = 15;
      KeyRepeat = 2;
    };
  };

  fonts.packages = with pkgs; [
    (nerdfonts.override {fonts = ["JetBrainsMono"];})
  ];

  programs.zsh.enable = true;

  system.stateVersion = 4;
}


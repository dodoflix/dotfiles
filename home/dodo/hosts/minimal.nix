# Minimal portable home configuration
# Works on any system with just Nix installed
{
  inputs,
  lib,
  config,
  pkgs,
  ...
}: {
  # No GUI - CLI only

  # Minimal set of packages
  home.packages = with pkgs; [
    # Essential CLI tools only
    vim
    git
    curl
    wget
    htop
    tree
    ripgrep
    fd
    jq
  ];

  # Minimal git config
  programs.git = {
    enable = true;
    userName = "dodo";
    userEmail = "dodo@example.com";
    extraConfig = {
      init.defaultBranch = "main";
      push.autoSetupRemote = true;
    };
  };

  # Basic shell with minimal config
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      ll = "ls -la";
      ".." = "cd ..";
      g = "git";
    };
  };

  # No fancy prompt - use basic
  programs.starship.enable = false;

  # Enable generic Linux target if on Linux
  targets.genericLinux.enable = pkgs.stdenv.isLinux;
}


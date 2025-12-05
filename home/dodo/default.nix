# Home Manager configuration for dodo
# Cross-platform base configuration
{
  inputs,
  outputs,
  lib,
  config,
  pkgs,
  ...
}: {
  imports = [
    # Platform-agnostic modules
    ./programs
    ./shell
  ];

  # Enable Home Manager
  programs.home-manager.enable = true;

  # User info (platform-specific home set in host configs)
  home = {
    username = "dodo";
    homeDirectory =
      if pkgs.stdenv.isDarwin
      then "/Users/dodo"
      else "/home/dodo";

    # Cross-platform packages
    packages = with pkgs; [
      # CLI tools (work everywhere)
      eza # modern ls
      bat # better cat
      fzf # fuzzy finder
      zoxide # smart cd
      lazygit # git TUI
      delta # better git diff
      jq # JSON processor
      yq-go # YAML processor
      tldr # simplified man pages
      duf # disk usage
      dust # du alternative
      procs # ps alternative
      bottom # system monitor
      ripgrep
      fd
      tree
      wget
      curl

      # Development
      gh # GitHub CLI
      just # command runner
      direnv # directory environments
      nix-direnv
    ];
  };

  # XDG directories (Linux/macOS)
  xdg = {
    enable = true;
    userDirs = lib.mkIf pkgs.stdenv.isLinux {
      enable = true;
      createDirectories = true;
    };
  };

  # Nicely reload system units when changing configs
  systemd.user.startServices = lib.mkIf pkgs.stdenv.isLinux "sd-switch";

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  home.stateVersion = "24.05";
}

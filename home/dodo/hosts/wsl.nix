# WSL2 home configuration
# Optimized for Windows Subsystem for Linux
{
  inputs,
  lib,
  config,
  pkgs,
  ...
}: {
  # No GUI imports - use Windows apps instead

  # WSL-specific packages
  home.packages = with pkgs; [
    wslu # WSL utilities
    wl-clipboard # Clipboard integration with Windows
  ];

  # Enable generic Linux target
  targets.genericLinux.enable = true;

  # Browser - open in Windows
  home.sessionVariables = {
    BROWSER = "wslview";
  };

  # Git credential helper - use Windows credential manager
  programs.git.extraConfig = {
    credential.helper = "/mnt/c/Program\\ Files/Git/mingw64/bin/git-credential-manager.exe";
  };

  # SSH - share with Windows
  programs.ssh = {
    enable = true;
    extraConfig = ''
      # Use Windows SSH agent
      # Host *
      #   IdentityAgent /mnt/c/Users/dodo/.ssh/agent.sock
    '';
  };

  # WSL-specific shell config
  programs.zsh.initExtra = ''
    # Windows interop helpers
    alias explorer="explorer.exe"
    alias code="code.exe"
    alias clip="clip.exe"

    # Open URLs in Windows browser
    export BROWSER="wslview"

    # Fix for slow git in WSL with Windows filesystem
    # Only run git status in Linux filesystem
    function git() {
      case "$PWD" in
        /mnt/*) command git -c core.fsmonitor=false "$@" ;;
        *) command git "$@" ;;
      esac
    }
  '';

  # Disable services that don't work in WSL
  services.dunst.enable = false;
}


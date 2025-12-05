# Common nix-darwin configuration
{
  inputs,
  outputs,
  lib,
  config,
  pkgs,
  ...
}: {
  imports = [
    ./nix.nix
  ];

  # Enable Nix daemon
  services.nix-daemon.enable = true;

  # Set system-wide environment variables
  environment.variables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  # System packages available to all users
  environment.systemPackages = with pkgs; [
    vim
    git
    curl
    wget
    htop
    tree
    ripgrep
    fd
    jq
    yq-go
  ];

  # Enable zsh as default shell
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    enableBashCompletion = true;
  };

  # Time zone
  time.timeZone = "Europe/Berlin";
}


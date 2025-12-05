# Laptop-specific home configuration (NixOS)
{
  inputs,
  lib,
  config,
  pkgs,
  ...
}: {
  imports = [
    ../programs/gui
  ];

  # Laptop packages (more battery conscious)
  home.packages = with pkgs; [
    discord
    mpv
    obsidian
  ];

  # Enable desktop services
  services.dunst.enable = true;

  # Battery-friendly settings
  programs.git.extraConfig.credential.helper = "libsecret";
}


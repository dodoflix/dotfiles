# Desktop-specific home configuration (NixOS)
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

  # Desktop packages
  home.packages = with pkgs; [
    # Communication
    discord
    slack

    # Media
    spotify
    mpv

    # Productivity
    obsidian
    libreoffice

    # Graphics
    gimp
    inkscape
  ];

  # Enable desktop services
  services.dunst.enable = true;

  # Desktop-specific git config
  programs.git.extraConfig.credential.helper = "libsecret";
}


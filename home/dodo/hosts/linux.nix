# Generic Linux home configuration
# For non-NixOS distributions (Ubuntu, Fedora, Arch, etc.)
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

  # Packages for generic Linux
  home.packages = with pkgs; [
    # Most GUI apps should be installed via the distro's package manager
    # Only include CLI tools and apps that are better from nixpkgs
  ];

  # Enable services that work on any Linux
  services.dunst.enable = true;

  # Targets for non-NixOS
  targets.genericLinux.enable = true;

  # XDG integration
  xdg = {
    enable = true;
    mime.enable = true;
    systemDirs.data = [
      "/usr/share"
      "/usr/local/share"
      "${config.home.homeDirectory}/.local/share/flatpak/exports/share"
      "/var/lib/flatpak/exports/share"
    ];
  };

  # Font configuration
  fonts.fontconfig.enable = true;
}


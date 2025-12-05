# Desktop environment configuration
{
  lib,
  config,
  pkgs,
  ...
}: {
  imports = [
    ./fonts.nix
  ];

  # XDG portal for screen sharing, file dialogs, etc.
  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [pkgs.xdg-desktop-portal-gtk];
  };

  # Common desktop packages
  environment.systemPackages = with pkgs; [
    # File management
    nautilus
    file-roller

    # Media
    vlc
    eog

    # Utilities
    gnome-calculator
    gnome-system-monitor
  ];

  # Enable CUPS for printing
  services.printing.enable = true;

  # Enable Flatpak (for additional apps)
  services.flatpak.enable = true;

  # DBus
  services.dbus.enable = true;
}


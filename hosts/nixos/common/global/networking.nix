# Network configuration
{
  lib,
  config,
  pkgs,
  ...
}: {
  # Enable NetworkManager for desktop systems
  networking.networkmanager.enable = lib.mkDefault true;

  # Disable wait-online to speed up boot
  systemd.services.NetworkManager-wait-online.enable = lib.mkDefault false;

  # Enable mDNS for .local resolution
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  # Firewall defaults
  networking.firewall = {
    enable = lib.mkDefault true;
    allowPing = true;
  };
}


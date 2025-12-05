# Laptop-specific configuration
{
  lib,
  config,
  pkgs,
  ...
}: {
  # Power management
  services.upower.enable = true;

  # Automatic CPU frequency scaling
  services.thermald.enable = true;

  # Suspend and hibernate
  services.logind = {
    lidSwitch = "suspend";
    lidSwitchExternalPower = "lock";
  };

  # Battery optimization
  powerManagement = {
    enable = true;
    powertop.enable = true;
  };

  # Network power saving
  networking.networkmanager.wifi.powersave = true;

  # SSD optimization
  services.fstrim.enable = true;
}


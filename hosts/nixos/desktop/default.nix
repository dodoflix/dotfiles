# Desktop machine configuration
{
  inputs,
  outputs,
  lib,
  config,
  pkgs,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
    ../common/global
    ../common/users/dodo
    ../common/optional/desktop
    ../common/optional/gaming
    ../common/optional/virtualization
  ];

  networking.hostName = "desktop";

  # Desktop specific hardware
  hardware = {
    # GPU drivers (uncomment the one you need)
    # nvidia.enable = true;  # For NVIDIA GPUs
    # amdgpu.enable = true;  # For AMD GPUs
    opengl.enable = true;
  };

  # Desktop environment
  services.xserver = {
    enable = true;
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;
  };

  # Audio
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  # System packages specific to this host
  environment.systemPackages = with pkgs; [
    # Add desktop-specific packages here
  ];

  # This value determines the NixOS release version
  system.stateVersion = "24.05";
}


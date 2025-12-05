# Global configuration shared across all hosts
{
  inputs,
  outputs,
  lib,
  config,
  pkgs,
  ...
}: {
  imports = [
    ./locale.nix
    ./nix.nix
    ./networking.nix
    ./sops.nix
  ];

  # Enable firmware updates
  services.fwupd.enable = true;

  # Bootloader defaults
  boot.loader.systemd-boot.enable = lib.mkDefault true;
  boot.loader.efi.canTouchEfiVariables = lib.mkDefault true;

  # Use latest kernel by default
  boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;

  # Enable redistributable firmware
  hardware.enableRedistributableFirmware = true;

  # Base system packages
  environment.systemPackages = with pkgs; [
    vim
    wget
    curl
    git
    htop
    tree
    unzip
    ripgrep
    fd
  ];

  # Security
  security.rtkit.enable = true;
  security.polkit.enable = true;

  # Enable dconf for user settings
  programs.dconf.enable = true;

  # Zsh as default shell
  programs.zsh.enable = true;
}


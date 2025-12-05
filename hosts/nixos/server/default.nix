# Server machine configuration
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
    ./disko.nix
    ../common/global
    ../common/users/dodo
    ../common/optional/server
  ];

  networking.hostName = "server";

  # Headless server setup
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # SSH access
  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
    };
  };

  # Firewall
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [22 80 443];
  };

  # Automatic updates
  system.autoUpgrade = {
    enable = true;
    flake = "github:dodo/dotfiles#server";
    flags = ["--update-input" "nixpkgs"];
    dates = "04:00";
    randomizedDelaySec = "45min";
  };

  # Garbage collection
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  system.stateVersion = "24.05";
}


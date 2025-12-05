# NixOS on WSL2 configuration
{
  inputs,
  outputs,
  lib,
  config,
  pkgs,
  ...
}: {
  imports = [
    ../common/global
    ../common/users/dodo
  ];

  networking.hostName = "wsl";

  # WSL specific settings
  wsl = {
    enable = true;
    defaultUser = "dodo";
    startMenuLaunchers = true;

    # Enable native Docker instead of Docker Desktop
    docker-native.enable = true;

    # Windows interop
    wslConf = {
      automount.root = "/mnt";
      interop.enabled = true;
      interop.appendWindowsPath = true;
      network.generateHosts = true;
      network.generateResolvConf = true;
    };
  };

  # Don't need these in WSL
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.efi.canTouchEfiVariables = lib.mkForce false;

  # WSL uses its own kernel
  boot.isContainer = true;

  # Networking is handled by Windows
  networking.networkmanager.enable = lib.mkForce false;

  # No GUI needed by default (use Windows apps)
  services.xserver.enable = false;

  # Enable VSCode server for remote development
  programs.nix-ld = {
    enable = true;
    # Libraries for VSCode Server and other tools
    libraries = with pkgs; [
      stdenv.cc.cc
      zlib
      openssl
      curl
      expat
    ];
  };

  # Useful packages for WSL
  environment.systemPackages = with pkgs; [
    wslu # WSL utilities (wslview, etc.)
    wl-clipboard # Clipboard support
  ];

  # Git credential helper for Windows
  programs.git.config = {
    credential.helper = "/mnt/c/Program\\ Files/Git/mingw64/bin/git-credential-manager.exe";
  };

  system.stateVersion = "24.05";
}


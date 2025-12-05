# Nix settings for macOS
{
  inputs,
  outputs,
  lib,
  config,
  pkgs,
  ...
}: {
  nix = {
    # Use the latest Nix
    package = pkgs.nix;

    settings = {
      # Enable flakes
      experimental-features = ["nix-command" "flakes"];

      # Optimize store
      auto-optimise-store = true;

      # Trust admin users
      trusted-users = ["root" "@admin" "dodo"];

      # Binary caches
      substituters = [
        "https://cache.nixos.org"
        "https://nix-community.cachix.org"
      ];
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];

      warn-dirty = false;
    };

    # Garbage collection
    gc = {
      automatic = true;
      interval = {
        Weekday = 0;
        Hour = 2;
        Minute = 0;
      };
      options = "--delete-older-than 7d";
    };
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Apply overlays
  nixpkgs.overlays = [
    outputs.overlays.additions
    outputs.overlays.modifications
  ];
}


# CLI programs configuration
{
  config,
  lib,
  pkgs,
  ...
}: {
  imports = [
    ./git.nix
    ./neovim.nix
    ./tmux.nix
  ];
}


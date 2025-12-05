# GUI programs configuration
{
  config,
  lib,
  pkgs,
  ...
}: {
  imports = [
    ./kitty.nix
    ./firefox.nix
    ./vscode.nix
  ];
}


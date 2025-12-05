# Custom library functions
{lib, ...}: {
  # Import all custom functions
  # helpers = import ./helpers.nix {inherit lib;};

  # Example helper functions

  # Check if a path exists
  pathExists = path: builtins.pathExists path;

  # Make a list of enabled modules from a set of options
  mkEnabledModules = modules:
    lib.filterAttrs (_: v: v.enable or false) modules;

  # Create a host configuration with common defaults
  mkHost = {
    system ? "x86_64-linux",
    hostname,
    users ? ["dodo"],
    modules ? [],
  }: {
    inherit system;
    specialArgs = {inherit hostname users;};
    modules =
      [
        ../hosts/${hostname}
      ]
      ++ modules;
  };

  # Create a home-manager configuration
  mkHome = {
    system ? "x86_64-linux",
    username,
    hostname ? "generic",
    modules ? [],
  }: {
    pkgs = import lib.nixpkgs {inherit system;};
    extraSpecialArgs = {inherit username hostname;};
    modules =
      [
        ../home/${username}
      ]
      ++ modules;
  };
}


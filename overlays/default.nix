# Overlays - modify or add packages
{inputs, ...}: {
  # Bring custom packages from the 'pkgs' directory
  additions = final: _prev: import ../pkgs final.pkgs;

  # Modify existing packages
  modifications = final: prev: {
    # Example: override a package
    # hello = prev.hello.overrideAttrs (oldAttrs: {
    #   patches = (oldAttrs.patches or []) ++ [
    #     ./patches/hello-custom.patch
    #   ];
    # });
  };

  # Access packages from other flake inputs
  unstable-packages = final: _prev: {
    # Example: Use packages from nixpkgs-unstable
    # unstable = import inputs.nixpkgs-unstable {
    #   system = final.system;
    #   config.allowUnfree = true;
    # };
  };
}


# Custom packages
# Packages defined here are accessible via `pkgs.<name>` when using overlays
pkgs: {
  # Example custom package
  # my-custom-package = pkgs.callPackage ./my-custom-package {};

  # Example script as package
  # my-script = pkgs.writeShellScriptBin "my-script" ''
  #   echo "Hello from my custom script!"
  # '';
}


# Example custom package
# This demonstrates how to create a simple package
{
  lib,
  stdenv,
  fetchFromGitHub,
  ...
}:
stdenv.mkDerivation rec {
  pname = "example-package";
  version = "1.0.0";

  # Example: fetch from GitHub
  # src = fetchFromGitHub {
  #   owner = "example";
  #   repo = "example";
  #   rev = "v${version}";
  #   sha256 = lib.fakeSha256;
  # };

  # For now, just create a placeholder
  src = builtins.toFile "example.sh" ''
    #!/bin/sh
    echo "This is an example package"
  '';

  dontUnpack = true;

  installPhase = ''
    mkdir -p $out/bin
    cp $src $out/bin/example
    chmod +x $out/bin/example
  '';

  meta = with lib; {
    description = "An example custom package";
    homepage = "https://github.com/dodo/dotfiles";
    license = licenses.mit;
    maintainers = [];
    platforms = platforms.all;
  };
}


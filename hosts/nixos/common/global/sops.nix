# SOPS secrets management configuration
{
  inputs,
  lib,
  config,
  ...
}: {
  # SOPS configuration
  # Uncomment and configure when you have secrets set up
  # sops = {
  #   defaultSopsFile = ../../../secrets/secrets.yaml;
  #   defaultSopsFormat = "yaml";
  #
  #   # Age key for decryption
  #   age.keyFile = "/var/lib/sops-nix/key.txt";
  #
  #   # Secrets will be mounted at /run/secrets/<name>
  #   secrets = {
  #     # Example secret
  #     # "my-secret" = {
  #     #   owner = "dodo";
  #     # };
  #   };
  # };
}


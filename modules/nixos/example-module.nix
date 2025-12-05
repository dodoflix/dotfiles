# Example NixOS module template
# This shows best practices for creating reusable NixOS modules
{
  config,
  lib,
  pkgs,
  ...
}:
with lib; let
  cfg = config.modules.example;
in {
  options.modules.example = {
    enable = mkEnableOption "example module";

    package = mkOption {
      type = types.package;
      default = pkgs.hello;
      description = "Package to use";
    };

    settings = mkOption {
      type = types.submodule {
        options = {
          greeting = mkOption {
            type = types.str;
            default = "Hello, World!";
            description = "The greeting message";
          };

          port = mkOption {
            type = types.port;
            default = 8080;
            description = "Port to listen on";
          };
        };
      };
      default = {};
      description = "Configuration settings";
    };
  };

  config = mkIf cfg.enable {
    environment.systemPackages = [cfg.package];

    # Example: Create a systemd service
    # systemd.services.example = {
    #   description = "Example Service";
    #   wantedBy = ["multi-user.target"];
    #   serviceConfig = {
    #     ExecStart = "${cfg.package}/bin/hello";
    #     Restart = "always";
    #   };
    # };
  };
}


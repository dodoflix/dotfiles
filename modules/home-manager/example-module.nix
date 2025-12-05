# Example Home Manager module template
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
    enable = mkEnableOption "example home-manager module";

    package = mkOption {
      type = types.package;
      default = pkgs.cowsay;
      description = "Package to install";
    };

    extraConfig = mkOption {
      type = types.lines;
      default = "";
      description = "Extra configuration";
    };
  };

  config = mkIf cfg.enable {
    home.packages = [cfg.package];

    # Example: Create a config file
    # xdg.configFile."example/config" = {
    #   text = ''
    #     # Example configuration
    #     ${cfg.extraConfig}
    #   '';
    # };
  };
}


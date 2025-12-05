# User configuration for dodo
{
  inputs,
  outputs,
  lib,
  config,
  pkgs,
  ...
}: {
  users.users.dodo = {
    isNormalUser = true;
    description = "dodo";
    shell = pkgs.zsh;

    # Add user to groups
    extraGroups = [
      "wheel" # sudo access
      "networkmanager" # network management
      "video" # display/brightness control
      "audio" # audio control
      "docker" # docker access (if enabled)
      "libvirtd" # virtualization (if enabled)
    ];

    # SSH authorized keys
    openssh.authorizedKeys.keys = [
      # Add your public SSH keys here
      # "ssh-ed25519 AAAA... your-key-comment"
    ];
  };

  # Passwordless sudo for wheel group
  security.sudo.wheelNeedsPassword = lib.mkDefault false;

  # Home Manager integration
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {inherit inputs outputs;};
    users.dodo = import ../../../../../home/dodo;
  };
}


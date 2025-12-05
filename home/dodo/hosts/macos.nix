# macOS home configuration
{
  inputs,
  lib,
  config,
  pkgs,
  ...
}: {
  imports = [
    ../programs/gui/macos.nix
  ];

  # macOS-specific packages from nixpkgs
  home.packages = with pkgs; [
    # CLI tools that work better from nix
    coreutils # GNU coreutils
    gnused # GNU sed
    gawk # GNU awk
    gnugrep # GNU grep
    findutils # GNU find

    # macOS specific
    mas # Mac App Store CLI
    m-cli # macOS CLI utilities
  ];

  # macOS-specific environment
  home.sessionVariables = {
    # Prefer GNU tools
    PATH = "$HOME/.nix-profile/bin:/etc/profiles/per-user/$USER/bin:/run/current-system/sw/bin:/nix/var/nix/profiles/default/bin:$PATH";
  };

  # SSH with 1Password agent (if using 1Password)
  programs.ssh = {
    enable = true;
    extraConfig = ''
      # 1Password SSH Agent
      # Host *
      #   IdentityAgent "~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
    '';
  };

  # macOS-specific shell aliases
  programs.zsh.shellAliases = {
    # macOS specific
    flushdns = "sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder";
    showfiles = "defaults write com.apple.finder AppleShowAllFiles YES; killall Finder";
    hidefiles = "defaults write com.apple.finder AppleShowAllFiles NO; killall Finder";

    # Use GNU tools by default
    sed = "gsed";
    awk = "gawk";
    grep = "ggrep";

    # Open apps
    preview = "open -a Preview";
    finder = "open -a Finder";
  };

  # Git credential helper for macOS keychain
  programs.git.extraConfig = {
    credential.helper = "osxkeychain";
  };
}


# Shell configuration
{
  config,
  lib,
  pkgs,
  ...
}: {
  imports = [
    ./zsh.nix
    ./starship.nix
  ];

  # Direnv for per-directory environments
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  # Zoxide for smart directory navigation
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  # Fzf for fuzzy finding
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    defaultCommand = "fd --type f --hidden --follow --exclude .git";
    defaultOptions = [
      "--height 40%"
      "--layout=reverse"
      "--border"
      "--preview 'bat --color=always --style=numbers --line-range=:500 {}'"
    ];
    colors = {
      fg = "#cdd6f4";
      bg = "#1e1e2e";
      hl = "#f38ba8";
      "fg+" = "#cdd6f4";
      "bg+" = "#313244";
      "hl+" = "#f38ba8";
      info = "#cba6f7";
      prompt = "#cba6f7";
      pointer = "#f5e0dc";
      marker = "#f5e0dc";
      spinner = "#f5e0dc";
      header = "#f38ba8";
    };
  };
}


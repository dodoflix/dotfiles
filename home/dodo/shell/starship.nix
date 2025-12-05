# Starship prompt configuration
{
  config,
  lib,
  pkgs,
  ...
}: {
  programs.starship = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      format = lib.concatStrings [
        "$username"
        "$hostname"
        "$directory"
        "$git_branch"
        "$git_state"
        "$git_status"
        "$nix_shell"
        "$python"
        "$rust"
        "$nodejs"
        "$cmd_duration"
        "$line_break"
        "$character"
      ];

      add_newline = true;
      scan_timeout = 10;

      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
        vimcmd_symbol = "[❮](bold green)";
      };

      directory = {
        truncation_length = 4;
        truncation_symbol = "…/";
        style = "bold cyan";
      };

      git_branch = {
        symbol = " ";
        style = "bold purple";
      };

      git_status = {
        style = "bold yellow";
        conflicted = "⚔️ ";
        ahead = "⇡\${count} ";
        behind = "⇣\${count} ";
        diverged = "⇕⇡\${ahead_count}⇣\${behind_count} ";
        untracked = "?\${count} ";
        stashed = "📦 ";
        modified = "!\${count} ";
        staged = "+\${count} ";
        deleted = "✘\${count} ";
      };

      nix_shell = {
        symbol = "❄️ ";
        style = "bold blue";
        format = "via [$symbol$state]($style) ";
      };

      python = {
        symbol = "🐍 ";
        style = "bold yellow";
      };

      rust = {
        symbol = "🦀 ";
        style = "bold orange";
      };

      nodejs = {
        symbol = " ";
        style = "bold green";
      };

      cmd_duration = {
        min_time = 2000;
        format = "took [$duration]($style) ";
        style = "bold yellow";
      };

      hostname = {
        ssh_only = true;
        format = "[@$hostname]($style) ";
        style = "bold green";
      };

      username = {
        show_always = false;
        format = "[$user]($style)";
        style_user = "bold blue";
        style_root = "bold red";
      };
    };
  };
}


# VS Code configuration
{
  config,
  lib,
  pkgs,
  ...
}: {
  programs.vscode = {
    enable = true;
    package = pkgs.vscode;

    mutableExtensionsDir = false;

    extensions = with pkgs.vscode-extensions; [
      # Theme
      catppuccin.catppuccin-vsc
      catppuccin.catppuccin-vsc-icons

      # Nix
      jnoortheen.nix-ide

      # Languages
      rust-lang.rust-analyzer
      ms-python.python
      ms-python.vscode-pylance
      esbenp.prettier-vscode
      dbaeumer.vscode-eslint

      # Git
      eamodio.gitlens

      # Utilities
      vscodevim.vim
      christian-kohler.path-intellisense
      usernamehw.errorlens
      gruntfuggly.todo-tree
    ];

    userSettings = {
      # Editor
      "editor.fontSize" = 14;
      "editor.fontFamily" = "'JetBrainsMono Nerd Font', 'Fira Code', monospace";
      "editor.fontLigatures" = true;
      "editor.tabSize" = 2;
      "editor.formatOnSave" = true;
      "editor.minimap.enabled" = false;
      "editor.cursorBlinking" = "smooth";
      "editor.cursorSmoothCaretAnimation" = "on";
      "editor.smoothScrolling" = true;
      "editor.renderWhitespace" = "boundary";
      "editor.bracketPairColorization.enabled" = true;

      # Workbench
      "workbench.colorTheme" = "Catppuccin Mocha";
      "workbench.iconTheme" = "catppuccin-mocha";
      "workbench.startupEditor" = "none";

      # Terminal
      "terminal.integrated.fontSize" = 13;
      "terminal.integrated.fontFamily" = "'JetBrainsMono Nerd Font'";

      # Files
      "files.autoSave" = "afterDelay";
      "files.autoSaveDelay" = 1000;
      "files.trimTrailingWhitespace" = true;
      "files.insertFinalNewline" = true;

      # Git
      "git.autofetch" = true;
      "git.confirmSync" = false;

      # Nix
      "nix.enableLanguageServer" = true;
      "nix.serverPath" = "nil";
      "nix.serverSettings" = {
        "nil" = {
          "formatting" = {
            "command" = ["alejandra"];
          };
        };
      };

      # Vim
      "vim.leader" = "<space>";
      "vim.useSystemClipboard" = true;
    };

    keybindings = [
      {
        key = "ctrl+h";
        command = "workbench.action.focusLeftGroup";
      }
      {
        key = "ctrl+l";
        command = "workbench.action.focusRightGroup";
      }
    ];
  };
}


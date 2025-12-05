# Zsh configuration
{
  config,
  lib,
  pkgs,
  ...
}: {
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    enableCompletion = true;

    history = {
      size = 50000;
      save = 50000;
      ignoreDups = true;
      ignoreAllDups = true;
      ignoreSpace = true;
      share = true;
    };

    shellAliases = {
      # Navigation
      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";

      # Modern replacements
      ls = "eza --icons";
      ll = "eza -l --icons --git";
      la = "eza -la --icons --git";
      lt = "eza --tree --icons --level=2";
      cat = "bat";

      # Git shortcuts
      g = "git";
      ga = "git add";
      gc = "git commit";
      gco = "git checkout";
      gd = "git diff";
      gl = "git log --oneline --graph";
      gp = "git push";
      gpl = "git pull";
      gs = "git status";
      lg = "lazygit";

      # NixOS
      rebuild = "sudo nixos-rebuild switch --flake .";
      rebuild-test = "sudo nixos-rebuild test --flake .";
      rebuild-boot = "sudo nixos-rebuild boot --flake .";
      hm = "home-manager switch --flake .";
      update = "nix flake update";
      garbage = "sudo nix-collect-garbage -d";
      optimize = "sudo nix-store --optimize";

      # Misc
      v = "nvim";
      vim = "nvim";
      c = "clear";
      mkdir = "mkdir -pv";
      df = "duf";
      du = "dust";
      ps = "procs";
      top = "btm";
    };

    initExtra = ''
      # Better history search with up/down arrows
      bindkey '^[[A' history-search-backward
      bindkey '^[[B' history-search-forward

      # Ctrl+Space to accept autosuggestion
      bindkey '^ ' autosuggest-accept

      # Edit command in editor
      autoload -z edit-command-line
      zle -N edit-command-line
      bindkey '^x^e' edit-command-line

      # Custom functions
      mkcd() {
        mkdir -p "$1" && cd "$1"
      }

      # Extract any archive
      extract() {
        if [ -f "$1" ]; then
          case "$1" in
            *.tar.bz2)   tar xjf "$1"   ;;
            *.tar.gz)    tar xzf "$1"   ;;
            *.tar.xz)    tar xJf "$1"   ;;
            *.bz2)       bunzip2 "$1"   ;;
            *.gz)        gunzip "$1"    ;;
            *.tar)       tar xf "$1"    ;;
            *.tbz2)      tar xjf "$1"   ;;
            *.tgz)       tar xzf "$1"   ;;
            *.zip)       unzip "$1"     ;;
            *.Z)         uncompress "$1";;
            *.7z)        7z x "$1"      ;;
            *)           echo "'$1' cannot be extracted" ;;
          esac
        else
          echo "'$1' is not a valid file"
        fi
      }

      # Quick NixOS rebuild with logging
      nrs() {
        echo "🔄 Rebuilding NixOS..."
        sudo nixos-rebuild switch --flake . 2>&1 | tee /tmp/nixos-rebuild.log
        if [ $? -eq 0 ]; then
          echo "✅ Rebuild successful!"
        else
          echo "❌ Rebuild failed. Check /tmp/nixos-rebuild.log"
        fi
      }
    '';

    plugins = [
      {
        name = "zsh-nix-shell";
        file = "nix-shell.plugin.zsh";
        src = pkgs.fetchFromGitHub {
          owner = "chisui";
          repo = "zsh-nix-shell";
          rev = "v0.8.0";
          sha256 = "1lzrn0n4fxfcgg65v0qhnj7wnybybqzs4adz7xsrkgmcsr0ii8b7";
        };
      }
    ];
  };
}


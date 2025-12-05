# Git configuration
{
  config,
  lib,
  pkgs,
  ...
}: {
  programs.git = {
    enable = true;

    # User info - customize these!
    userName = "dodo";
    userEmail = "dodo@example.com";

    # Better diffs with delta
    delta = {
      enable = true;
      options = {
        navigate = true;
        side-by-side = true;
        line-numbers = true;
        syntax-theme = "Dracula";
      };
    };

    extraConfig = {
      init.defaultBranch = "main";

      push = {
        autoSetupRemote = true;
        default = "current";
      };

      pull = {
        rebase = true;
      };

      merge = {
        conflictstyle = "diff3";
      };

      diff = {
        colorMoved = "default";
      };

      rebase = {
        autoStash = true;
        autoSquash = true;
      };

      core = {
        editor = "nvim";
        pager = "delta";
      };

      # Sign commits with SSH key
      # gpg.format = "ssh";
      # user.signingkey = "~/.ssh/id_ed25519.pub";
      # commit.gpgsign = true;
    };

    aliases = {
      st = "status -sb";
      co = "checkout";
      br = "branch";
      ci = "commit";
      lg = "log --oneline --graph --decorate";
      last = "log -1 HEAD";
      unstage = "reset HEAD --";
      amend = "commit --amend --no-edit";
      undo = "reset --soft HEAD~1";
    };

    ignores = [
      ".DS_Store"
      "*.swp"
      ".direnv"
      "result"
      "result-*"
    ];
  };

  # GitHub CLI
  programs.gh = {
    enable = true;
    settings = {
      git_protocol = "ssh";
      prompt = "enabled";
    };
  };
}


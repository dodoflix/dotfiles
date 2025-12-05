# Justfile - Cross-platform command runner
# Run `just` to see available commands

# Default recipe - show help
default:
    @just --list

# ─────────────────────────────────────────────────────────────────
# NixOS (Linux)
# ─────────────────────────────────────────────────────────────────

# Rebuild NixOS configuration
[linux]
rebuild host=`hostname`:
    sudo nixos-rebuild switch --flake .#{{host}}

# Test NixOS configuration (doesn't persist)
[linux]
test host=`hostname`:
    sudo nixos-rebuild test --flake .#{{host}}

# Build NixOS configuration without switching
[linux]
build host=`hostname`:
    nixos-rebuild build --flake .#{{host}}

# ─────────────────────────────────────────────────────────────────
# nix-darwin (macOS)
# ─────────────────────────────────────────────────────────────────

# Rebuild macOS configuration
[macos]
rebuild host=`hostname | sed 's/\\.local$//'`:
    darwin-rebuild switch --flake .#{{host}}

# Build macOS configuration without switching
[macos]
build host=`hostname | sed 's/\\.local$//'`:
    darwin-rebuild build --flake .#{{host}}

# ─────────────────────────────────────────────────────────────────
# Home Manager (All platforms)
# ─────────────────────────────────────────────────────────────────

# Rebuild Home Manager configuration
home user="dodo" host=`hostname | sed 's/\\.local$//'`:
    home-manager switch --flake .#{{user}}@{{host}}

# Build Home Manager configuration
home-build user="dodo" host=`hostname | sed 's/\\.local$//'`:
    home-manager build --flake .#{{user}}@{{host}}

# Home Manager for generic Linux (non-NixOS)
home-linux user="dodo":
    home-manager switch --flake .#{{user}}@linux

# Home Manager for WSL
home-wsl user="dodo":
    home-manager switch --flake .#{{user}}@wsl

# Home Manager for macOS (standalone, without nix-darwin)
home-macos user="dodo":
    #!/usr/bin/env bash
    if [[ $(uname -m) == "arm64" ]]; then
        home-manager switch --flake .#{{user}}@macos-arm
    else
        home-manager switch --flake .#{{user}}@macos-intel
    fi

# Minimal portable config
home-minimal user="dodo":
    home-manager switch --flake .#{{user}}@minimal

# ─────────────────────────────────────────────────────────────────
# Flake Management
# ─────────────────────────────────────────────────────────────────

# Update all flake inputs
update:
    nix flake update

# Update a specific input
update-input input:
    nix flake lock --update-input {{input}}

# Format all Nix files
fmt:
    nix fmt

# Check flake
check:
    nix flake check

# Show flake info
info:
    nix flake info

# Show flake outputs
show:
    nix flake show

# Enter dev shell
dev:
    nix develop

# ─────────────────────────────────────────────────────────────────
# Maintenance
# ─────────────────────────────────────────────────────────────────

# Run garbage collection
[linux]
gc:
    sudo nix-collect-garbage -d
    nix-collect-garbage -d

[macos]
gc:
    nix-collect-garbage -d

# Optimize nix store
[linux]
optimize:
    sudo nix-store --optimize

[macos]
optimize:
    nix-store --optimize

# List NixOS generations
[linux]
generations:
    sudo nix-env --list-generations --profile /nix/var/nix/profiles/system

# List Darwin generations
[macos]
generations:
    darwin-rebuild --list-generations

# Clean old generations (keep last 5)
[linux]
clean:
    sudo nix-env --delete-generations +5 --profile /nix/var/nix/profiles/system
    nix-env --delete-generations +5
    sudo nix-collect-garbage

[macos]
clean:
    nix-env --delete-generations +5
    nix-collect-garbage

# ─────────────────────────────────────────────────────────────────
# Diff & Debug
# ─────────────────────────────────────────────────────────────────

# Diff between current and new config (NixOS)
[linux]
diff host=`hostname`:
    nvd diff /run/current-system $(nixos-rebuild build --flake .#{{host}} --print-out-paths)

# Show what would change (macOS)
[macos]
diff host=`hostname | sed 's/\\.local$//'`:
    darwin-rebuild build --flake .#{{host}} && nix store diff-closures /run/current-system ./result

# ─────────────────────────────────────────────────────────────────
# Search & Help
# ─────────────────────────────────────────────────────────────────

# Search packages
search query:
    nix search nixpkgs {{query}}

# Open NixOS options search
options:
    #!/usr/bin/env bash
    if command -v xdg-open &> /dev/null; then
        xdg-open "https://search.nixos.org/options"
    elif command -v open &> /dev/null; then
        open "https://search.nixos.org/options"
    fi

# Open Home Manager options search
hm-options:
    #!/usr/bin/env bash
    if command -v xdg-open &> /dev/null; then
        xdg-open "https://nix-community.github.io/home-manager/options.xhtml"
    elif command -v open &> /dev/null; then
        open "https://nix-community.github.io/home-manager/options.xhtml"
    fi

# Open nix-darwin options search
[macos]
darwin-options:
    open "https://daiderd.com/nix-darwin/manual/index.html"

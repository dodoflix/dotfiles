# 🏠 dotfiles

[![NixOS](https://img.shields.io/badge/NixOS-unstable-blue.svg?logo=nixos)](https://nixos.org)
[![macOS](https://img.shields.io/badge/macOS-nix--darwin-black.svg?logo=apple)](https://github.com/LnL7/nix-darwin)
[![Home Manager](https://img.shields.io/badge/Home%20Manager-master-green.svg)](https://github.com/nix-community/home-manager)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)

Cross-platform NixOS, nix-darwin, and Home Manager configurations.

## 🖥️ Supported Platforms

| Platform | System Config | User Config | Status |
|----------|--------------|-------------|--------|
| **NixOS** | `nixosConfigurations` | Home Manager | ✅ Full support |
| **macOS** | `darwinConfigurations` | Home Manager | ✅ Full support |
| **Linux** (Ubuntu, Fedora, Arch, etc.) | Native | Home Manager | ✅ Via `home-manager` |
| **Windows** (WSL2) | Optional NixOS | Home Manager | ✅ Via `home-manager` |

## ✨ Features

- **🎯 Cross-Platform**: Same dotfiles work on Linux, macOS, and Windows (WSL)
- **🔄 Reproducible**: Identical environments across all machines
- **🏗️ Modular**: Mix and match features per host
- **🔐 Secrets Management**: Encrypted secrets with [sops-nix](https://github.com/Mic92/sops-nix)
- **🍺 Homebrew Integration**: Native macOS apps via Homebrew casks
- **🐧 Multi-Distro**: Home Manager works on any Linux distribution

## 📁 Structure

```
.
├── flake.nix               # Flake entry point
├── flake.lock              # Locked dependencies
│
├── hosts/
│   ├── nixos/              # NixOS configurations
│   │   ├── common/         # Shared NixOS modules
│   │   │   ├── global/     # All hosts (nix, locale, networking)
│   │   │   ├── optional/   # Optional features
│   │   │   └── users/      # User account definitions
│   │   ├── desktop/        # Desktop workstation
│   │   ├── laptop/         # Laptop
│   │   ├── server/         # Server
│   │   └── wsl/            # Windows WSL2
│   │
│   └── darwin/             # macOS configurations (nix-darwin)
│       ├── common/         # Shared darwin modules
│       ├── macbook/        # MacBook (Apple Silicon)
│       ├── mac-studio/     # Mac Studio/Mini
│       └── mac-intel/      # Intel Mac
│
├── home/                   # Home Manager configurations
│   └── dodo/
│       ├── default.nix     # Base config (cross-platform)
│       ├── hosts/          # Host-specific home configs
│       │   ├── desktop.nix # NixOS desktop
│       │   ├── laptop.nix  # NixOS laptop
│       │   ├── linux.nix   # Generic Linux (non-NixOS)
│       │   ├── wsl.nix     # Windows WSL2
│       │   ├── macos.nix   # macOS
│       │   └── minimal.nix # Portable minimal config
│       ├── programs/       # Program configurations
│       │   └── gui/        # GUI applications
│       └── shell/          # Shell configuration
│
├── modules/
│   ├── nixos/              # Custom NixOS modules
│   ├── darwin/             # Custom nix-darwin modules
│   └── home-manager/       # Custom HM modules
│
├── overlays/               # Package modifications
├── pkgs/                   # Custom packages
├── lib/                    # Helper functions
└── secrets/                # Encrypted secrets (sops)
```

## 🚀 Quick Start

### Prerequisites

Install Nix with flakes enabled:

```bash
# Recommended: Determinate Systems installer
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
```

### Installation by Platform

#### NixOS

```bash
# Clone repository
git clone https://github.com/dodo/dotfiles.git ~/.dotfiles
cd ~/.dotfiles

# Generate hardware configuration
sudo nixos-generate-config --show-hardware-config > hosts/nixos/<hostname>/hardware-configuration.nix

# Build and switch
sudo nixos-rebuild switch --flake .#<hostname>
```

#### macOS (with nix-darwin)

```bash
# Clone repository
git clone https://github.com/dodo/dotfiles.git ~/.dotfiles
cd ~/.dotfiles

# First time: Install nix-darwin
nix run nix-darwin -- switch --flake .#<hostname>

# Subsequent rebuilds
darwin-rebuild switch --flake .#<hostname>
```

#### Generic Linux (Ubuntu, Fedora, Arch, etc.)

```bash
# Clone repository
git clone https://github.com/dodo/dotfiles.git ~/.dotfiles
cd ~/.dotfiles

# Install Home Manager and apply config
nix run home-manager -- switch --flake .#dodo@linux
```

#### Windows (WSL2)

```bash
# In WSL2 terminal
git clone https://github.com/dodo/dotfiles.git ~/.dotfiles
cd ~/.dotfiles

# Apply Home Manager config
nix run home-manager -- switch --flake .#dodo@wsl
```

## 📖 Usage

### Using `just` (Recommended)

```bash
# Enter dev shell with all tools
nix develop

# Then use just commands:
just rebuild          # Rebuild system (NixOS or macOS)
just home            # Rebuild Home Manager
just update          # Update flake inputs
just gc              # Garbage collection
just fmt             # Format Nix files
```

### Manual Commands

#### NixOS

```bash
sudo nixos-rebuild switch --flake .#<hostname>
sudo nixos-rebuild test --flake .#<hostname>
sudo nixos-rebuild boot --flake .#<hostname>
```

#### macOS

```bash
darwin-rebuild switch --flake .#<hostname>
darwin-rebuild build --flake .#<hostname>
```

#### Home Manager (any platform)

```bash
home-manager switch --flake .#dodo@<host>

# Available configurations:
# - dodo@desktop    (NixOS desktop)
# - dodo@laptop     (NixOS laptop)
# - dodo@linux      (Generic Linux)
# - dodo@wsl        (Windows WSL2)
# - dodo@macos-arm  (macOS Apple Silicon)
# - dodo@macos-intel (macOS Intel)
# - dodo@minimal    (Portable minimal)
```

## 🔐 Secrets Management

Uses [sops-nix](https://github.com/Mic92/sops-nix) for encrypted secrets.

```bash
# Generate age key
age-keygen -o ~/.config/sops/age/keys.txt

# Get public key
age-keygen -y ~/.config/sops/age/keys.txt

# Edit .sops.yaml with your key, then create secrets
sops secrets/secrets.yaml
```

## 🎨 Theming

Catppuccin Mocha is the default theme across all applications:
- Terminal (Kitty, Alacritty)
- Editor (Neovim, VS Code)
- Shell prompt (Starship)
- Tmux

## 🛠️ Adding a New Machine

### NixOS Host

1. Create `hosts/nixos/<hostname>/default.nix`
2. Generate hardware config: `sudo nixos-generate-config --show-hardware-config > hosts/nixos/<hostname>/hardware-configuration.nix`
3. Add to `flake.nix` under `nixosConfigurations`

### macOS Host

1. Create `hosts/darwin/<hostname>/default.nix`
2. Add to `flake.nix` under `darwinConfigurations`

### Home Manager Only

1. Create `home/dodo/hosts/<hostname>.nix`
2. Add to `flake.nix` under `homeConfigurations`

## 📝 Useful Commands

| Command | Description |
|---------|-------------|
| `just rebuild` | Rebuild system configuration |
| `just home` | Rebuild Home Manager |
| `just update` | Update all flake inputs |
| `just gc` | Run garbage collection |
| `just fmt` | Format Nix files |
| `just check` | Check flake validity |
| `nix develop` | Enter development shell |

## 🔗 Resources

- [NixOS Manual](https://nixos.org/manual/nixos/stable/)
- [nix-darwin Manual](https://daiderd.com/nix-darwin/manual/)
- [Home Manager Manual](https://nix-community.github.io/home-manager/)
- [Nix Flakes](https://nixos.wiki/wiki/Flakes)
- [sops-nix](https://github.com/Mic92/sops-nix)

## 📄 License

MIT License - see [LICENSE](./LICENSE)

## 🙏 Acknowledgments

Inspired by:
- [Misterio77/nix-config](https://github.com/Misterio77/nix-config)
- [mitchellh/nixos-config](https://github.com/mitchellh/nixos-config)
- [ryan4yin/nix-config](https://github.com/ryan4yin/nix-config)

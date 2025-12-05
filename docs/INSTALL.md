# Installation Guide

Detailed installation instructions for each platform.

## Prerequisites

### Install Nix

The recommended way to install Nix is using the Determinate Systems installer:

```bash
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
```

This installer:
- Enables flakes by default
- Works on Linux and macOS
- Provides an uninstaller
- Handles SELinux on Fedora/RHEL

### Alternative: Official Installer

```bash
sh <(curl -L https://nixos.org/nix/install) --daemon

# Then enable flakes in ~/.config/nix/nix.conf:
# experimental-features = nix-command flakes
```

---

## NixOS Installation

### Fresh Install

1. Boot from NixOS installation media

2. Partition and mount your drives

3. Clone this repository:
   ```bash
   nix-shell -p git
   git clone https://github.com/dodo/dotfiles.git /mnt/etc/nixos
   ```

4. Generate hardware configuration:
   ```bash
   nixos-generate-config --root /mnt --show-hardware-config > /mnt/etc/nixos/hosts/nixos/<hostname>/hardware-configuration.nix
   ```

5. Install:
   ```bash
   nixos-install --flake /mnt/etc/nixos#<hostname>
   ```

### Existing NixOS System

1. Clone the repository:
   ```bash
   git clone https://github.com/dodo/dotfiles.git ~/.dotfiles
   cd ~/.dotfiles
   ```

2. Copy your hardware configuration:
   ```bash
   cp /etc/nixos/hardware-configuration.nix hosts/nixos/<hostname>/
   ```

3. Rebuild:
   ```bash
   sudo nixos-rebuild switch --flake .#<hostname>
   ```

---

## macOS Installation

### With nix-darwin (Recommended)

nix-darwin provides system-level configuration similar to NixOS.

1. Install Nix (if not already installed):
   ```bash
   curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
   ```

2. Clone the repository:
   ```bash
   git clone https://github.com/dodo/dotfiles.git ~/.dotfiles
   cd ~/.dotfiles
   ```

3. Install nix-darwin and build configuration:
   ```bash
   # First time only - bootstrap nix-darwin
   nix run nix-darwin -- switch --flake .#macbook
   ```

4. Future rebuilds:
   ```bash
   darwin-rebuild switch --flake .#macbook
   ```

### Home Manager Only (Without nix-darwin)

If you prefer not to use nix-darwin for system configuration:

```bash
git clone https://github.com/dodo/dotfiles.git ~/.dotfiles
cd ~/.dotfiles

# Apple Silicon
nix run home-manager -- switch --flake .#dodo@macos-arm

# Intel Mac
nix run home-manager -- switch --flake .#dodo@macos-intel
```

---

## Generic Linux (Ubuntu, Fedora, Arch, etc.)

Home Manager can manage your user environment on any Linux distribution.

1. Install Nix:
   ```bash
   curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
   ```

2. Clone and apply:
   ```bash
   git clone https://github.com/dodo/dotfiles.git ~/.dotfiles
   cd ~/.dotfiles
   nix run home-manager -- switch --flake .#dodo@linux
   ```

3. Add to your shell profile (`.bashrc`, `.zshrc`):
   ```bash
   # Nix
   if [ -e ~/.nix-profile/etc/profile.d/nix.sh ]; then
     . ~/.nix-profile/etc/profile.d/nix.sh
   fi
   ```

---

## Windows (WSL2)

### Option 1: NixOS on WSL2

Use [NixOS-WSL](https://github.com/nix-community/NixOS-WSL) for a full NixOS experience.

1. Download NixOS-WSL from releases
2. Import into WSL:
   ```powershell
   wsl --import NixOS $env:USERPROFILE\NixOS\ nixos-wsl.tar.gz
   ```

3. Enter NixOS and clone config:
   ```bash
   git clone https://github.com/dodo/dotfiles.git ~/.dotfiles
   cd ~/.dotfiles
   sudo nixos-rebuild switch --flake .#wsl
   ```

### Option 2: Home Manager on Any WSL Distro

1. Install your preferred WSL distro (Ubuntu, Debian, etc.)

2. Install Nix in WSL:
   ```bash
   curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
   ```

3. Clone and apply:
   ```bash
   git clone https://github.com/dodo/dotfiles.git ~/.dotfiles
   cd ~/.dotfiles
   nix run home-manager -- switch --flake .#dodo@wsl
   ```

### WSL Tips

- **Git Credentials**: The config uses Windows Git Credential Manager
- **Browser**: URLs open in your Windows browser via `wslview`
- **VS Code**: Use VS Code Remote - WSL extension
- **Performance**: Keep projects in Linux filesystem (`~`), not `/mnt/c`

---

## Minimal/Portable Configuration

For servers or systems where you want minimal setup:

```bash
nix run home-manager -- switch --flake .#dodo@minimal
```

This provides:
- Basic shell configuration
- Essential CLI tools
- Git configuration
- No GUI dependencies

---

## Post-Installation

### 1. Set Up Secrets (Optional)

```bash
# Generate age key
mkdir -p ~/.config/sops/age
age-keygen -o ~/.config/sops/age/keys.txt

# Add your public key to .sops.yaml
# Then decrypt/edit secrets
sops secrets/secrets.yaml
```

### 2. Customize

1. Update `home/dodo/programs/git.nix` with your name/email
2. Modify host configurations as needed
3. Add/remove packages in the relevant files

### 3. Keep Updated

```bash
cd ~/.dotfiles
nix flake update  # Update all inputs
just rebuild      # Rebuild system
just home         # Rebuild home
```

---

## Troubleshooting

### Nix command not found after install

```bash
. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
```

### Permission denied on NixOS rebuild

```bash
sudo nixos-rebuild switch --flake .#<hostname>
```

### Home Manager not found

```bash
nix run home-manager -- switch --flake .#<config>
```

### macOS: darwin-rebuild command not found

After first install with nix-darwin, start a new terminal session or run:
```bash
. /etc/static/bashrc  # or source your shell's rc file
```


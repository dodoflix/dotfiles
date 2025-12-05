{
  description = "dodo's cross-platform NixOS, nix-darwin & Home Manager configuration";

  inputs = {
    # Core dependencies
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-24.05";
    nixpkgs-darwin.url = "github:nixos/nixpkgs/nixpkgs-unstable";

    # Home Manager
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # macOS system configuration
    nix-darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs-darwin";
    };

    # Hardware quirks (Linux)
    nixos-hardware.url = "github:nixos/nixos-hardware";

    # Secrets management
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Declarative disk partitioning (Linux)
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Homebrew for macOS
    nix-homebrew.url = "github:zhaofengli-wip/nix-homebrew";

    # Flake utilities
    flake-utils.url = "github:numtide/flake-utils";

    # Pre-commit hooks
    pre-commit-hooks = {
      url = "github:cachix/pre-commit-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    nixpkgs-stable,
    nixpkgs-darwin,
    home-manager,
    nix-darwin,
    nixos-hardware,
    sops-nix,
    disko,
    nix-homebrew,
    flake-utils,
    pre-commit-hooks,
    ...
  } @ inputs: let
    inherit (self) outputs;

    # Supported systems
    systems = [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ];

    # Helper function to generate attrs for each system
    forAllSystems = nixpkgs.lib.genAttrs systems;

    # Custom lib functions
    lib = import ./lib {inherit (nixpkgs) lib;};

    # Platform detection helpers
    mkPkgs = system:
      import nixpkgs {
        inherit system;
        config.allowUnfree = true;
        overlays = [
          outputs.overlays.additions
          outputs.overlays.modifications
        ];
      };
  in {
    # ─────────────────────────────────────────────────────────────────
    # Packages & Overlays
    # ─────────────────────────────────────────────────────────────────

    packages = forAllSystems (system: import ./pkgs (mkPkgs system));

    formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.alejandra);

    overlays = import ./overlays {inherit inputs;};

    # ─────────────────────────────────────────────────────────────────
    # Modules
    # ─────────────────────────────────────────────────────────────────

    nixosModules = import ./modules/nixos;
    darwinModules = import ./modules/darwin;
    homeManagerModules = import ./modules/home-manager;

    # ─────────────────────────────────────────────────────────────────
    # Development Shells
    # ─────────────────────────────────────────────────────────────────

    devShells = forAllSystems (system: let
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      default = pkgs.mkShell {
        NIX_CONFIG = "extra-experimental-features = nix-command flakes";
        nativeBuildInputs = with pkgs;
          [
            nix
            home-manager.packages.${system}.default
            git
            sops
            age
            ssh-to-age
            alejandra
            nixfmt-rfc-style
            statix
            deadnix
            just
          ]
          ++ lib.optionals pkgs.stdenv.isDarwin [
            # macOS specific tools
          ]
          ++ lib.optionals pkgs.stdenv.isLinux [
            # Linux specific tools
          ];

        shellHook = ''
          echo "🏠 dotfiles development shell"
          echo ""
          echo "Platform: ${system}"
          echo ""
          echo "Commands:"
          echo "  just rebuild    - Rebuild system configuration"
          echo "  just home       - Rebuild Home Manager configuration"
          echo "  just update     - Update flake inputs"
          echo "  just fmt        - Format Nix files"
        '';
      };
    });

    # ─────────────────────────────────────────────────────────────────
    # Pre-commit Checks
    # ─────────────────────────────────────────────────────────────────

    checks = forAllSystems (system: {
      pre-commit-check = pre-commit-hooks.lib.${system}.run {
        src = ./.;
        hooks = {
          alejandra.enable = true;
          statix.enable = true;
          deadnix.enable = true;
        };
      };
    });

    # ─────────────────────────────────────────────────────────────────
    # NixOS Configurations (Linux)
    # ─────────────────────────────────────────────────────────────────

    nixosConfigurations = {
      # Desktop workstation
      desktop = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs outputs;};
        modules = [
          ./hosts/nixos/desktop
          sops-nix.nixosModules.sops
        ];
      };

      # Laptop
      laptop = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs outputs;};
        modules = [
          ./hosts/nixos/laptop
          nixos-hardware.nixosModules.common-cpu-intel
          nixos-hardware.nixosModules.common-pc-laptop
          sops-nix.nixosModules.sops
        ];
      };

      # Server
      server = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs outputs;};
        modules = [
          ./hosts/nixos/server
          disko.nixosModules.disko
          sops-nix.nixosModules.sops
        ];
      };

      # WSL2 (Windows Subsystem for Linux)
      wsl = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs outputs;};
        modules = [
          ./hosts/nixos/wsl
          # nixos-wsl.nixosModules.wsl  # If using NixOS-WSL
        ];
      };
    };

    # ─────────────────────────────────────────────────────────────────
    # nix-darwin Configurations (macOS)
    # ─────────────────────────────────────────────────────────────────

    darwinConfigurations = {
      # MacBook Pro (Apple Silicon)
      macbook = nix-darwin.lib.darwinSystem {
        system = "aarch64-darwin";
        specialArgs = {inherit inputs outputs;};
        modules = [
          ./hosts/darwin/macbook
          home-manager.darwinModules.home-manager
          nix-homebrew.darwinModules.nix-homebrew
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = {inherit inputs outputs;};
              users.dodo = import ./home/dodo;
            };
          }
        ];
      };

      # Mac Mini / Studio (Apple Silicon)
      mac-studio = nix-darwin.lib.darwinSystem {
        system = "aarch64-darwin";
        specialArgs = {inherit inputs outputs;};
        modules = [
          ./hosts/darwin/mac-studio
          home-manager.darwinModules.home-manager
          nix-homebrew.darwinModules.nix-homebrew
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = {inherit inputs outputs;};
              users.dodo = import ./home/dodo;
            };
          }
        ];
      };

      # Intel Mac (if you have one)
      mac-intel = nix-darwin.lib.darwinSystem {
        system = "x86_64-darwin";
        specialArgs = {inherit inputs outputs;};
        modules = [
          ./hosts/darwin/mac-intel
          home-manager.darwinModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = {inherit inputs outputs;};
              users.dodo = import ./home/dodo;
            };
          }
        ];
      };
    };

    # ─────────────────────────────────────────────────────────────────
    # Standalone Home Manager Configurations
    # For non-NixOS Linux, WSL without NixOS, or any system with just Nix
    # ─────────────────────────────────────────────────────────────────

    homeConfigurations = {
      # NixOS desktop
      "dodo@desktop" = home-manager.lib.homeManagerConfiguration {
        pkgs = mkPkgs "x86_64-linux";
        extraSpecialArgs = {inherit inputs outputs;};
        modules = [
          ./home/dodo
          ./home/dodo/hosts/desktop.nix
        ];
      };

      # NixOS laptop
      "dodo@laptop" = home-manager.lib.homeManagerConfiguration {
        pkgs = mkPkgs "x86_64-linux";
        extraSpecialArgs = {inherit inputs outputs;};
        modules = [
          ./home/dodo
          ./home/dodo/hosts/laptop.nix
        ];
      };

      # Generic Linux (Ubuntu, Fedora, Arch, etc.)
      "dodo@linux" = home-manager.lib.homeManagerConfiguration {
        pkgs = mkPkgs "x86_64-linux";
        extraSpecialArgs = {inherit inputs outputs;};
        modules = [
          ./home/dodo
          ./home/dodo/hosts/linux.nix
        ];
      };

      # WSL2 (Windows)
      "dodo@wsl" = home-manager.lib.homeManagerConfiguration {
        pkgs = mkPkgs "x86_64-linux";
        extraSpecialArgs = {inherit inputs outputs;};
        modules = [
          ./home/dodo
          ./home/dodo/hosts/wsl.nix
        ];
      };

      # macOS (Apple Silicon)
      "dodo@macos-arm" = home-manager.lib.homeManagerConfiguration {
        pkgs = mkPkgs "aarch64-darwin";
        extraSpecialArgs = {inherit inputs outputs;};
        modules = [
          ./home/dodo
          ./home/dodo/hosts/macos.nix
        ];
      };

      # macOS (Intel)
      "dodo@macos-intel" = home-manager.lib.homeManagerConfiguration {
        pkgs = mkPkgs "x86_64-darwin";
        extraSpecialArgs = {inherit inputs outputs;};
        modules = [
          ./home/dodo
          ./home/dodo/hosts/macos.nix
        ];
      };

      # Minimal/portable config (works anywhere)
      "dodo@minimal" = home-manager.lib.homeManagerConfiguration {
        pkgs = mkPkgs "x86_64-linux";
        extraSpecialArgs = {inherit inputs outputs;};
        modules = [
          ./home/dodo
          ./home/dodo/hosts/minimal.nix
        ];
      };
    };
  };
}

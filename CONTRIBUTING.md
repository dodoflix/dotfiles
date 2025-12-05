# Contributing

Thank you for your interest in contributing! This is a personal dotfiles repository, but suggestions and improvements are welcome.

## How to Contribute

### Reporting Issues

If you find a bug or have a suggestion:
1. Check if an issue already exists
2. Create a new issue with a clear description
3. Include relevant system information if reporting a bug

### Pull Requests

1. Fork the repository
2. Create a new branch for your feature/fix
3. Make your changes
4. Ensure your code follows the existing style
5. Run `nix fmt` to format Nix files
6. Submit a pull request

## Code Style

- Use `alejandra` for Nix formatting (run `nix fmt`)
- Follow existing patterns in the codebase
- Add comments for complex logic
- Keep modules focused and single-purpose

## Testing Changes

Before submitting:

```bash
# Check syntax and formatting
nix fmt --check

# Try building the configuration
nix build .#nixosConfigurations.<host>.config.system.build.toplevel

# Run the flake check
nix flake check
```

## Questions?

Feel free to open an issue for questions or discussions!


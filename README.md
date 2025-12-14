# mac-init: Automated macOS Dev Environment Setup

This project provides scripts to automate the setup and cleanup of a modern development environment on macOS. It installs essential tools and plugins, configures your shell, and keeps your system tidy by removing unnecessary cloned repositories after setup.


## Applications

- **Homebrew**
- **Oh My Zsh**
  - Pure theme (minimal, fast Zsh prompt)
  - Zsh plugins:
    - zsh-syntax-highlighting
    - zsh-autosuggestions
- **NVM** (Node Version Manager, with latest LTS Node.js)
- **Docker Desktop** (via Homebrew)



## Usage


### Run the Setup Script
```sh
chmod +x setup-dev-env.sh
./setup-dev-env.sh
```
- The script will install all required tools and plugins, update your `.zshrc`, reload your shell, and print a summary.
- At the end, it will automatically clean up unnecessary `.git` directories from cloned setup repositories (Pure theme, zsh-syntax-highlighting, zsh-autosuggestions, NVM) to keep your home directory clean and save disk space.

## Troubleshooting
- If you encounter issues, ensure you are running the scripts with Zsh (`zsh --version`).
- You may need to restart your terminal for all changes to take effect.
- If Homebrew or Docker require additional permissions, follow the on-screen instructions.

## Customization
- You can safely re-run `setup-dev-env.sh` at any time; it will skip already-installed components.

## License
MIT

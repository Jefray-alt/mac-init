#!/bin/zsh
# setup-dev-env.sh
# Non-interactive macOS dev environment setup script
# Installs Homebrew, Oh My Zsh (with Pure, syntax highlighting, autosuggestions), NVM (LTS), Docker
# Skips already-installed components, auto-reloads .zshrc, runs cleanup script at end

set -e

SUMMARY=""

# 1. Homebrew
if ! command -v brew >/dev/null 2>&1; then
  echo "[+] Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  SUMMARY+="Homebrew: Installed\n"
else
  echo "[=] Homebrew already installed."
  SUMMARY+="Homebrew: Skipped\n"
fi

# 2. Oh My Zsh
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "[+] Installing Oh My Zsh..."
  RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
  SUMMARY+="Oh My Zsh: Installed\n"
else
  echo "[=] Oh My Zsh already installed."
  SUMMARY+="Oh My Zsh: Skipped\n"
fi

# 3. Pure theme
PURE_DIR="$HOME/.zsh/pure"
if [ ! -d "$PURE_DIR" ]; then
  echo "[+] Installing Pure theme..."
  mkdir -p "$HOME/.zsh"
  git clone https://github.com/sindresorhus/pure.git "$PURE_DIR"
  SUMMARY+="Pure theme: Installed\n"
else
  echo "[=] Pure theme already installed."
  SUMMARY+="Pure theme: Skipped\n"
fi

# 4. zsh-syntax-highlighting
ZSH_SYNTAX_DIR="$HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting"
if [ ! -d "$ZSH_SYNTAX_DIR" ]; then
  echo "[+] Installing zsh-syntax-highlighting..."
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_SYNTAX_DIR"
  SUMMARY+="zsh-syntax-highlighting: Installed\n"
else
  echo "[=] zsh-syntax-highlighting already installed."
  SUMMARY+="zsh-syntax-highlighting: Skipped\n"
fi

# 5. zsh-autosuggestions
ZSH_AUTOSUGGEST_DIR="$HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions"
if [ ! -d "$ZSH_AUTOSUGGEST_DIR" ]; then
  echo "[+] Installing zsh-autosuggestions..."
  git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_AUTOSUGGEST_DIR"
  SUMMARY+="zsh-autosuggestions: Installed\n"
else
  echo "[=] zsh-autosuggestions already installed."
  SUMMARY+="zsh-autosuggestions: Skipped\n"
fi

# 6. NVM (Node Version Manager)
if [ ! -d "$HOME/.nvm" ]; then
  echo "[+] Installing NVM..."
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
  SUMMARY+="NVM: Installed\n"
else
  echo "[=] NVM already installed."
  SUMMARY+="NVM: Skipped\n"
fi

# 7. Docker
if ! command -v docker >/dev/null 2>&1; then
  echo "[+] Installing Docker..."
  brew install --cask docker
  SUMMARY+="Docker: Installed\n"
else
  echo "[=] Docker already installed."
  SUMMARY+="Docker: Skipped\n"
fi

# 8. Update .zshrc for plugins and Pure theme
ZSHRC="$HOME/.zshrc"
# Pure theme
if ! grep -q 'fpath+=("$HOME/.zsh/pure")' "$ZSHRC"; then
  echo '\nfpath+=("$HOME/.zsh/pure")\nautoload -U promptinit; promptinit\nprompt pure' >> "$ZSHRC"
fi
# Plugins
if ! grep -q 'zsh-syntax-highlighting' "$ZSHRC"; then
  echo 'source $HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh' >> "$ZSHRC"
fi
if ! grep -q 'zsh-autosuggestions' "$ZSHRC"; then
  echo 'source $HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh' >> "$ZSHRC"
fi
# NVM
if ! grep -q 'export NVM_DIR' "$ZSHRC"; then
  echo '\nexport NVM_DIR="$HOME/.nvm"\n[ -s "$NVM_DIR/nvm.sh" ] && \\. "$NVM_DIR/nvm.sh"' >> "$ZSHRC"
fi

# 9. Reload .zshrc
source "$ZSHRC"

# 10. Install latest LTS Node.js
if command -v nvm >/dev/null 2>&1; then
  nvm install --lts
  SUMMARY+="Node.js (LTS): Installed\n"
else
  SUMMARY+="Node.js (LTS): Skipped (NVM not found)\n"
fi

# 11. Print summary
printf "\n===== Setup Summary =====\n$SUMMARY\n"

# 12. Cleanup: Remove .git directories from cloned setup repos
echo "\n[+] Cleaning up unnecessary .git directories..."
CLEANED=""
SKIPPED=""
# Pure theme repo
PURE_DIR="$HOME/.zsh/pure"
if [ -d "$PURE_DIR/.git" ]; then
  echo "[+] Removing .git directory from Pure theme..."
  rm -rf "$PURE_DIR/.git"
  CLEANED+="Pure theme .git: Removed\n"
else
  SKIPPED+="Pure theme .git: Not found\n"
fi
# zsh-syntax-highlighting repo
ZSH_SYNTAX_DIR="$HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting"
if [ -d "$ZSH_SYNTAX_DIR/.git" ]; then
  echo "[+] Removing .git directory from zsh-syntax-highlighting..."
  rm -rf "$ZSH_SYNTAX_DIR/.git"
  CLEANED+="zsh-syntax-highlighting .git: Removed\n"
else
  SKIPPED+="zsh-syntax-highlighting .git: Not found\n"
fi
# zsh-autosuggestions repo
ZSH_AUTOSUGGEST_DIR="$HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions"
if [ -d "$ZSH_AUTOSUGGEST_DIR/.git" ]; then
  echo "[+] Removing .git directory from zsh-autosuggestions..."
  rm -rf "$ZSH_AUTOSUGGEST_DIR/.git"
  CLEANED+="zsh-autosuggestions .git: Removed\n"
else
  SKIPPED+="zsh-autosuggestions .git: Not found\n"
fi
# NVM repo
NVM_DIR="$HOME/.nvm"
if [ -d "$NVM_DIR/.git" ]; then
  echo "[+] Removing .git directory from NVM..."
  rm -rf "$NVM_DIR/.git"
  CLEANED+="NVM .git: Removed\n"
else
  SKIPPED+="NVM .git: Not found\n"
fi
printf "\n===== Cleanup Summary =====\n$CLEANED$SKIPPED\n"

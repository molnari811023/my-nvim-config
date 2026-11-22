#!/usr/bin/env bash
# ==============================================================================
# my-nvim-config — Automated Neovim & Development Environment Restorer
# Designed for Arch Linux
# ==============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_CONFIG="$HOME/.config/nvim"
BASHRC="$HOME/.bashrc"

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}======================================================${NC}"
echo -e "${BLUE}   Neovim Full Setup & Environment Installer (Arch)  ${NC}"
echo -e "${BLUE}======================================================${NC}"

# 1. Install Arch packages
if command -v pacman >/dev/null 2>&1; then
    echo -e "\n${YELLOW}[1/5] Installing core dependencies via pacman...${NC}"
    if [ -f "$SCRIPT_DIR/dependencies/arch-packages.txt" ]; then
        grep -vE '^\s*#|^\s*$' "$SCRIPT_DIR/dependencies/arch-packages.txt" | sudo pacman -S --needed --noconfirm -
    fi
else
    echo -e "\n${RED}[!] pacman not found. Please install dependencies listed in dependencies/arch-packages.txt manually.${NC}"
fi

# 2. Backup existing Neovim config if present
if [ -d "$TARGET_CONFIG" ]; then
    BACKUP_DIR="${TARGET_CONFIG}.backup.$(date +%Y%m%d_%H%M%S)"
    echo -e "\n${YELLOW}[2/5] Backing up existing config to $BACKUP_DIR...${NC}"
    mv "$TARGET_CONFIG" "$BACKUP_DIR"
fi

# 3. Deploy Neovim config
echo -e "\n${YELLOW}[3/5] Deploying Neovim configuration to ~/.config/nvim...${NC}"
mkdir -p "$TARGET_CONFIG"
cp -a "$SCRIPT_DIR/nvim/"* "$TARGET_CONFIG/"
chmod +x "$TARGET_CONFIG/setup_nvim_providers.sh" 2>/dev/null || true

# 4. Update ~/.bashrc with PATH and environment additions
echo -e "\n${YELLOW}[4/5] Updating ~/.bashrc with PATH and provider settings...${NC}"
if [ -f "$BASHRC" ]; then
    if ! grep -q "my-nvim-config" "$BASHRC"; then
        echo -e "\n# >>> my-nvim-config PATH and Environment >>>" >> "$BASHRC"
        cat "$SCRIPT_DIR/bash/bashrc_additions.sh" >> "$BASHRC"
        echo -e "# <<< my-nvim-config PATH and Environment <<<\n" >> "$BASHRC"
        echo -e "${GREEN}✓ ~/.bashrc updated successfully.${NC}"
    else
        echo -e "${GREEN}✓ ~/.bashrc already contains my-nvim-config settings.${NC}"
    fi
fi

# 5. Run Neovim provider setup and sync Lazy plugins
echo -e "\n${YELLOW}[5/5] Configuring Neovim providers and syncing plugins...${NC}"
if [ -f "$TARGET_CONFIG/setup_nvim_providers.sh" ]; then
    bash "$TARGET_CONFIG/setup_nvim_providers.sh" || true
fi

echo -e "\n${YELLOW}[Sync] Running headless Lazy plugin sync...${NC}"
nvim --headless "+Lazy! sync" +qa 2>/dev/null || true

echo -e "\n${GREEN}======================================================${NC}"
echo -e "${GREEN}✓ Neovim environment restored successfully!${NC}"
echo -e "${GREEN}  Run 'source ~/.bashrc' and then 'nvim' to start.${NC}"
echo -e "${GREEN}======================================================${NC}"

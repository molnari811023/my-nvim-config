#!/bin/bash
# ==============================================================================
# Neovim Provider Telepítő és Javító Script (Node.js, Ruby, Perl)
# Felhasználói szintű telepítés (sudo / root jogosultság nélkül)
# ==============================================================================

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}======================================================${NC}"
echo -e "${BLUE}   Neovim Providerek Telepítése és Beállítása        ${NC}"
echo -e "${BLUE}======================================================${NC}"

# 1. Környezeti változók és könyvtárak beállítása
echo -e "\n${YELLOW}[1/4] Környezet és könyvtárak előkészítése...${NC}"

RUBY_USER_DIR="$(ruby -e 'puts Gem.user_dir' 2>/dev/null || echo "$HOME/.local/share/gem/ruby/3.3.0")"
RUBY_BIN_DIR="$RUBY_USER_DIR/bin"

export PATH="$HOME/.local/bin:$RUBY_BIN_DIR:$HOME/.local/share/gem/ruby/3.3.0/bin:$HOME/.local/share/gem/ruby/3.4.0/bin:$HOME/.local/share/perl5/bin:$HOME/.local/share/go/bin:$HOME/.local/share/nvim/mason/bin:$PATH"
export GOPATH="$HOME/.local/share/go"
export PERL5LIB="$HOME/.local/share/perl5/lib/perl5${PERL5LIB:+:$PERL5LIB}"
export PERL_MM_OPT="INSTALL_BASE=$HOME/.local/share/perl5"
export PERL_MB_OPT="--install_base $HOME/.local/share/perl5"
export PERL_CPANM_HOME="$HOME/.local/share/cpanm"
export npm_config_cache="$HOME/.cache/npm"

mkdir -p "$HOME/.local/bin"
mkdir -p "$RUBY_BIN_DIR"
mkdir -p "$HOME/.local/share/perl5/lib/perl5"
mkdir -p "$HOME/.local/share/perl5/bin"
mkdir -p "$HOME/.cache/npm"

# 2. Node.js provider (npm)
echo -e "\n${YELLOW}[2/4] Node.js Provider (neovim-node-host)...${NC}"
if ! command -v npm >/dev/null 2>&1; then
    echo -e "${RED}Hiba: Az 'npm' parancs nem található! Kérlek telepítsd a nodejs és npm csomagokat.${NC}"
    exit 1
fi

# ~/.npmrc beállítása ha szükséges (XDG tiszta home: cache a ~/.cache-be, binárisok a ~/.local-ba)
if [ ! -f "$HOME/.npmrc" ] || ! grep -q "registry.yarnpkg.com" "$HOME/.npmrc"; then
    echo "registry=https://registry.yarnpkg.com/" > "$HOME/.npmrc"
    echo "prefix=$HOME/.local" >> "$HOME/.npmrc"
    echo "cache=$HOME/.cache/npm" >> "$HOME/.npmrc"
    echo "-> ~/.npmrc létrehozva (Yarn registry tükör + user prefix + cache ~/.cache/npm)."
fi

echo "-> 'neovim' npm csomag telepítése/frissítése..."
npm install -g neovim

if [ -f "$HOME/.local/bin/neovim-node-host" ]; then
    echo -e "${GREEN}✓ Node.js host sikeres: $(node "$HOME/.local/bin/neovim-node-host" --version)${NC}"
else
    echo -e "${RED}✗ Hiba: neovim-node-host nem található!${NC}"
    exit 1
fi

# 3. Ruby provider (gem)
echo -e "\n${YELLOW}[3/4] Ruby Provider (neovim-ruby-host)...${NC}"
if ! command -v gem >/dev/null 2>&1; then
    echo -e "${RED}Hiba: A 'gem' parancs nem található! Kérlek telepítsd a ruby csomagot.${NC}"
    exit 1
fi

echo "-> 'neovim' RubyGem telepítése/frissítése (--user-install)..."
gem install --user-install -N neovim

RUBY_HOST="$RUBY_BIN_DIR/neovim-ruby-host"
if [ ! -f "$RUBY_HOST" ]; then
    # Fallback keresés más gem könyvtárakban
    RUBY_HOST="$(find "$HOME/.local/share/gem/ruby" -name neovim-ruby-host 2>/dev/null | head -n 1)"
fi

if [ -n "$RUBY_HOST" ] && [ -f "$RUBY_HOST" ]; then
    echo -e "${GREEN}✓ Ruby host sikeres: $("$RUBY_HOST" --version)${NC}"
else
    echo -e "${RED}✗ Hiba: neovim-ruby-host nem található: $RUBY_BIN_DIR/neovim-ruby-host${NC}"
    exit 1
fi

# 4. Perl provider (cpan Neovim::Ext)
echo -e "\n${YELLOW}[4/4] Perl Provider (Neovim::Ext cpan modul)...${NC}"
if ! command -v perl >/dev/null 2>&1 || ! command -v cpan >/dev/null 2>&1; then
    echo -e "${RED}Hiba: A 'perl' vagy 'cpan' parancs nem található!${NC}"
    exit 1
fi

# CPAN konfiguráció automatikus inicializálása, ha még nem létezik
if [ ! -f "$HOME/.cpan/CPAN/MyConfig.pm" ]; then
    echo "-> CPAN automatikus konfiguráció létrehozása..."
    PERL_MM_USE_DEFAULT=1 perl -MCPAN -e 'CPAN::HandleConfig->load; CPAN::HandleConfig->commit;'
fi

echo "-> 'Neovim::Ext' cpan modul telepítése (user könyvtárba: ~/.local/share/perl5)..."
PERL_MM_USE_DEFAULT=1 cpan -T Neovim::Ext

if perl -MNeovim::Ext -e 1 >/dev/null 2>&1; then
    echo -e "${GREEN}✓ Perl Neovim::Ext modul sikeresen betöltődik!${NC}"
else
    echo -e "${RED}✗ Hiba: Neovim::Ext nem tölthető be!${NC}"
    exit 1
fi

# Ellenőrzés Neovim checkhealth segítségével
echo -e "\n${BLUE}======================================================${NC}"
echo -e "${BLUE}   Neovim checkhealth vim.provider ellenőrzése...     ${NC}"
echo -e "${BLUE}======================================================${NC}"

HEALTH_OUT=$(mktemp)
nvim --clean --headless -c "checkhealth vim.provider" -c "w! $HEALTH_OUT" -c "qa"
cat "$HEALTH_OUT"
rm -f "$HEALTH_OUT"

echo -e "\n${GREEN}Minden Neovim provider konfigurálása sikeresen befejeződött!${NC}"

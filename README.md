# my-nvim-config

> [!NOTE]
> **🇭🇺 Fontos megjegyzés / Important Note:**  
> Ez a Neovim konfiguráció személyes biztonsági mentésként került feltöltésre a saját mindennapi munkafolyamatomhoz, ezért a menük, billentyűkombinációk és leírások jelentős része **magyar nyelvű**.  
> Ha magyar vagy és tetszik, használd egészséggel! Aki pedig nem érti a menüket vagy a konfigot: *sorry*, ez elsősorban saját használatra készült személyes mentésként!
> 
> *(For international visitors: This is a personal backup tailored to my specific workflow, using Hungarian language for custom menus and annotations.)*

Complete, reproducible Neovim configuration and Arch Linux development environment setup.

## Features

- **Modern Neovim 0.10+ / 0.12+ configuration** with Lua, `lazy.nvim`, and pinned plugin commits (`lazy-lock.json`).
- **KDE Plasma & Breeze theme integration** with dynamic dark/light palette awareness.
- **Full LSP, Completion, and Treesitter**: Mason integration, `nvim-cmp`, `LuaSnip`, `conform.nvim` formatters, and linting.
- **Antigravity CLI integration** (`antigravity-cli.nvim`).
- **Development Providers**: Configured Node.js, Python (`pynvim`), Ruby, and Perl providers.
- **One-command automated installer** for fresh Arch Linux systems.

## Quick Installation (Fresh Arch Linux)

Clone the repository and run the automated installer:

```bash
git clone https://github.com/molnari811023/my-nvim-config.git
cd my-nvim-config
chmod +x install.sh
./install.sh
```

After the installation finishes, reload your shell and launch Neovim:

```bash
source ~/.bashrc
nvim
```

## Structure

```text
my-nvim-config/
├── install.sh                  # One-command installer and dependency restorer
├── dependencies/
│   └── arch-packages.txt       # Essential Arch Linux pacman packages
├── bash/
│   └── bashrc_additions.sh     # PATH and provider exports for ~/.bashrc
├── nvim/                       # Complete ~/.config/nvim deployment directory
│   ├── init.lua                # Entry point
│   ├── lazy-lock.json          # Pinned plugin lockfile
│   ├── lua/                    # Modules (plugins, breeze, lsp, core)
│   ├── colors/                 # Custom schemes
│   └── setup_nvim_providers.sh # Provider builder script
└── README.md
```

## Manual Installation Steps

If you prefer to install manually:

1. Install dependencies:
   ```bash
   sudo pacman -S --needed - < dependencies/arch-packages.txt
   ```
2. Copy configuration:
   ```bash
   mkdir -p ~/.config/nvim
   cp -a nvim/* ~/.config/nvim/
   ```
3. Append PATH variables from `bash/bashrc_additions.sh` to your `~/.bashrc`.
4. Run `~/.config/nvim/setup_nvim_providers.sh` and launch `nvim`.

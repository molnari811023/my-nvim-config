# my-nvim-config

Complete, reproducible Neovim configuration and Arch Linux development environment setup with **22-language UI localization**.

![Neovim Dashboard](screenshots/dashboard.png)

## Features

- **Multi-language UI (22 languages)**: Pure-Lua GNU gettext (`.mo`) localization engine (`lua/config/translate.lua`, exposing `get_tr()`) that automatically detects your system locale (`LC_ALL`, `LC_MESSAGES`, `LANG`, `LANGUAGE`) for keymaps, `which-key` groups, Snacks Dashboard actions, and custom commands.
- **Modern Neovim 0.10+ / 0.12+ configuration** with Lua, `lazy.nvim`, and pinned plugin commits (`lazy-lock.json`).
- **KDE Plasma & Breeze theme integration** with dynamic dark/light palette awareness.
- **Full LSP, Completion, and Treesitter**: Mason integration, `nvim-cmp`, `LuaSnip`, `conform.nvim` formatters, and linting.
- **Antigravity CLI integration** (`antigravity-cli.nvim`).
- **Development Providers**: Configured Node.js, Python (`pynvim`), Ruby, and Perl providers.
- **One-command automated installer** for fresh Arch Linux systems.

## Localization (22 Languages)

All custom menus, `which-key` groups, keymap descriptions, Snacks Dashboard items, and notifications are localized via `lua/config/translate.lua` (`_G.get_tr`) using compiled GNU gettext `.mo` catalogs in `nvim/language/`.

The `get_tr()` pure-Lua GNU `.mo` localization engine was ported from [conky-nextgen](https://github.com/molnari811023/conky-nextgen).

- **Supported languages (`22`)**: `en`, `hu`, `de`, `fr`, `es`, `it`, `nl`, `pl`, `pt`, `ru`, `uk`, `cs`, `ro`, `sv`, `da`, `fi`, `hr`, `tr`, `ar`, `ja`, `ko`, `zh_CN`.
- **Automatic detection**: Reads `LC_ALL`, `LC_MESSAGES`, `LANG`, and `LANGUAGE` at startup, falling back to `en.mo` / English `msgid` strings if a locale is unavailable.
- **Test a specific language**:
  ```bash
  LANG=hu_HU.UTF-8 nvim
  LANG=de_DE.UTF-8 nvim
  LANG=ja_JP.UTF-8 nvim
  ```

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
│   ├── init.lua                # Entry point (loads config.translate first)
│   ├── lazy-lock.json          # Pinned plugin lockfile
│   ├── language/               # GNU gettext (.pot, .po, .mo) catalogs (22 languages)
│   ├── lua/                    # Modules (config/translate.lua, plugins, breeze, lsp)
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

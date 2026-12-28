# CachyOS Dotfiles & Dev Setup

Modular, reproducible configuration and provisioning scripts for a **CachyOS / Arch Linux** development environment themed in **Catppuccin Mocha**.

## What's Included

| Category             | Tools & Configs                                                                                |
| :------------------- | :--------------------------------------------------------------------------------------------- |
| **Terminal & Shell** | Ghostty, Zsh (Oh My Zsh if present, syntax highlighting, autosuggestions), Starship            |
| **Multiplexer**      | tmux (`Alt+q` prefix, Wayland clipboard) + custom `tmux-sessionizer`                           |
| **Editors**          | Neovim (LazyVim + custom top pill bar & Catppuccin), Code - OSS (`settings.json` + extensions) |
| **Runtimes & Envs**  | `mise` (Go, Java, Node, Python, Rust), `micromamba` (`dl` ML/DL environment)                   |
| **CLI Utilities**    | `eza`, `bat`, `fzf`, `fd`, `ripgrep`, `zoxide`, `tree`, `lazygit`, `lazydocker`, `go-task`     |
| **Fonts & Assets**   | FiraCode, JetBrainsMono, Meslo, and Fantasque Nerd Fonts + curated wallpapers                  |

## Repository Structure

```text
.
├── assets/
│   └── wallpapers/        # Desktop wallpapers
├── config/                # Dotfiles & app configs (symlinked or consumed by devrun/)
│   ├── bin/               # Executable helper scripts (tmux-sessionizer)
│   ├── code-oss/          # Code - OSS settings.json.tmpl & extensions.txt
│   ├── eza/               # eza Catppuccin Mocha theme
│   ├── ghostty/           # Ghostty terminal config
│   ├── git/               # .gitconfig
│   ├── lazydocker/        # lazydocker theme
│   ├── lazygit/           # lazygit theme
│   ├── mamba/envs/        # Exported micromamba environment specs (dl.yml)
│   ├── mise/              # mise global config.toml
│   ├── nvim/              # LazyVim plugin overrides
│   ├── tmux/              # .tmux.conf
│   ├── zsh/               # .zshrc
│   └── starship.toml      # Starship prompt config
├── devrun/                # Ordered, idempotent setup scripts
│   ├── 01-packages        # Install pacman packages & Nerd Fonts
│   ├── 02-neovim          # Bootstrap LazyVim starter
│   ├── 03-configs         # Symlink configs (with path-preserving backups)
│   ├── 04-themes          # Install bat Catppuccin Mocha theme
│   ├── 05-mise            # Install mise & runtimes from config.toml
│   ├── 06-micromamba      # Install micromamba & recreate envs/*.yml
│   ├── 07-code-extensions # Install code-marketplace (AUR) & extensions
│   ├── 08-shell           # Set Zsh as default login shell
│   └── 09-ssh             # Generate ed25519 SSH key & configure GitHub host
├── LICENSE
├── README.md
└── run                    # Main entrypoint with --dry-run and filtering
```

## Fresh System Setup

### 1. Clone the Repository

```bash
sudo pacman -Sy --needed git
git clone https://github.com/abdul-kasif/CachyOS_Setup.git ~/.dotfiles
cd ~/.dotfiles
```

### 2. Run the Installer

```bash
chmod +x run devrun/*
./run
```

Existing config files are backed up to `~/.config-backup-YYYYMMDD-HHMMSS/` before symlinks are created.

> **Notes:**
>
> - `01-packages` expects `yay` in the system repos (included on CachyOS; install it manually first on vanilla Arch).
> - `config/mamba/envs/dl.yml` specifies `pytorch-gpu` (intended for NVIDIA Linux systems).
> - If you use Rust in Neovim, run `rustup component add rust-analyzer` after `05-mise`.

### 3. Finalize

- **Log out and log back in** so the Zsh login shell change applies system-wide.
- Open **Ghostty** and launch `nvim` once to let LazyVim install its plugins.

## Usage

The `run` script supports dry runs and partial execution by substring-matching script names in `devrun/`:

```bash
./run             # Run all setup scripts in order
./run --dry-run   # Preview scripts without executing them
./run configs     # Re-link dotfiles only
./run mise        # Install/sync mise runtimes
./run micromamba  # Install micromamba & missing envs
./run extensions  # Re-sync Code - OSS extensions
./run ssh         # Run SSH key setup only
```

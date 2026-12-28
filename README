# CachyOS Dotfiles & Dev Setup

Modular, reproducible configuration and provisioning scripts for a **CachyOS / Arch Linux** development environment themed in **Catppuccin Mocha**.

## What's Included

| Category | Tools & Configs |
| :--- | :--- |
| **Terminal & Shell** | Ghostty, Zsh (Oh My Zsh, syntax highlighting, autosuggestions), Starship |
| **Multiplexer** | tmux (`Alt+q` prefix, Wayland clipboard) + custom `tmux-sessionizer` |
| **Editors** | Neovim (LazyVim + custom top pill bar & Catppuccin), Code - OSS (`settings.json` + extensions) |
| **CLI Utilities** | `eza`, `bat`, `fzf`, `fd`, `ripgrep`, `zoxide`, `lazygit`, `lazydocker`, `go-task` |
| **Fonts & Assets** | FiraCode, JetBrainsMono, Meslo, and Fantasque Nerd Fonts + curated wallpapers |

## Repository Structure

```text
.
├── assets/
│   └── wallpapers/        # Desktop wallpapers
├── config/                # Dotfiles & app configs (symlinked into $HOME)
│   ├── bin/               # Executable helper scripts (tmux-sessionizer)
│   ├── code-oss/          # Code - OSS settings.json & extensions.txt
│   ├── eza/               # eza Catppuccin Mocha theme
│   ├── ghostty/           # Ghostty terminal config
│   ├── git/               # .gitconfig
│   ├── lazydocker/        # lazydocker theme
│   ├── lazygit/           # lazygit theme
│   ├── nvim/              # LazyVim plugin overrides
│   ├── tmux/              # .tmux.conf
│   ├── zsh/               # .zshrc
│   └── starship.toml      # Starship prompt config
├── devrun/                # Ordered, idempotent setup scripts
│   ├── 01-packages        # Install pacman packages & Nerd Fonts
│   ├── 02-neovim          # Bootstrap LazyVim starter
│   ├── 03-themes          # Install bat Catppuccin Mocha theme
│   ├── 04-configs         # Symlink configs (with automatic backups)
│   ├── 05-shell           # Set Zsh as default login shell
│   ├── 06-code-extensions # Install code-marketplace (AUR) & extensions
│   └── 07-ssh             # Generate ed25519 SSH key & configure GitHub host
└── run                    # Main entrypoint with --dry-run and filtering
```

## Fresh System Setup

### 1. Clone the Repository

```bash
sudo pacman -Sy --needed git
git clone [https://github.com/](https://github.com/)<your-username>/<your-repo>.git ~/dotfiles
cd ~/dotfiles
```

### 2. Run the Installer

```bash
chmod +x run devrun/*
./run
```

Existing config files are automatically backed up to `~/.config-backup-YYYYMMDD-HHMMSS/` before symlinks are created.

### 3. Finish GitHub SSH Setup

`07-ssh` generates an `ed25519` key and copies the public key to your Wayland clipboard (`wl-copy`).

1. Add the key at **https://github.com/settings/ssh/new**
2. Verify authentication:
   ```bash
   ssh -T git@github.com
   ```
3. Switch this repo's remote to SSH:
   ```bash
   git remote set-url origin git@github.com:<your-username>/<your-repo>.git
   ```

### 4. Finalize

- **Log out and log back in** so the Zsh login shell change applies system-wide.
- Open **Ghostty** and launch `nvim` once to let LazyVim install its plugins.

## Usage

The `run` script supports dry runs and partial execution by matching script names in `devrun/`:

```bash
./run             # Run all setup scripts in order
./run --dry-run   # Preview scripts without executing them
./run configs     # Re-link dotfiles only
./run extensions  # Re-sync Code - OSS extensions
./run ssh         # Run SSH key setup only
```

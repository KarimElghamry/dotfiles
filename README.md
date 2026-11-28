# Dotfiles

<p align="center">
  <b>A polished, minimal development environment</b> — Neovim, Zsh, Tmux, Alacritty, and Vim, tied together with Stow.
</p>

<p align="center">
  <a href="#quick-start"><b>Quick Start</b></a> ·
  <a href="#components"><b>Components</b></a> ·
  <a href="#post-install"><b>Post-Install</b></a> ·
  <a href="#keymaps"><b>Keymaps</b></a>
</p>

---

## Directory Structure

```text
dotfiles/
├── config/.config/   # Neovim (Lua) + Alacritty
├── tmux/             # Tmux configuration
├── vim/              # Classic Vim configuration
├── zsh/              # Zsh, Oh My Zsh, Powerlevel10k
├── scripts/          # Utility scripts (stowed to /usr/local/bin)
├── install.sh        # Automated dependency installation
└── link.sh           # Symlink creation with GNU Stow
```

Dotfiles are deployed with **GNU Stow** — each folder is stowed into its target directory, so nothing is copied; everything stays linked to this repo.

---

## Components

| Component     | Stack                | Highlights                                                                               |
| ------------- | -------------------- | ---------------------------------------------------------------------------------------- |
| **Neovim**    | `lua` · `lazy.nvim`  | LSP (mason, lspconfig), Treesitter, Telescope, blink.cmp, oil.nvim, fugitive, tokyonight |
| **Alacritty** | `toml`               | GPU-accelerated, Tokyo Night palette, FiraMono Nerd Font, maximized startup              |
| **Tmux**      | `tmux.conf`          | Tokyo Night Storm theme, `Ctrl+a` prefix, vi mode, TPM, escape-time 5ms                  |
| **Zsh**       | `oh-my-zsh` · `p10k` | Powerlevel10k prompt, autosuggestions, syntax-highlighting, fzf, vi mode                 |
| **Vim**       | `.vimrc`             | Tokyo Night, vimwiki, cursorline, classic editing                                        |

---

## Quick Start

```bash
# Clone the repository
git clone git@github.com:KarimElghamry/dotfiles.git ~/.dotfiles
cd ~/.dotfiles

# Run the automated installer
./install.sh
```

The installer handles runtimes (Node, Go), editors (Neovim, tmux), shell tooling (zsh, fzf, ripgrep), and finishes by running `link.sh` to symlink everything into place.

---

## Post-Install

- [ ] Restart your shell (or run `exec zsh`)
- [ ] Run `p10k configure` to set up your Powerlevel10k prompt
- [ ] Open Neovim to install plugins via lazy.nvim
- [ ] In tmux, press `Ctrl+a` + `I` to install TPM plugins

---

## Keymaps (Neovim)

| Key                        | Action                                          |
| -------------------------- | ----------------------------------------------- |
| `<leader>y`                | Yank to system clipboard                        |
| `[d` / `]d`                | Jump to next / previous diagnostic              |
| `gd`                       | Go to definition                                |
| `<leader>ff`               | Find files (git-aware)                          |
| `<leader>fg`               | Live grep                                       |
| `<leader>fb`               | List buffers                                    |
| `<leader>fe`               | Open oil.nvim file explorer                     |
| `<leader>gs`               | Open git status (fugitive)                      |
| `<leader>tt` / `<leader>q` | Toggle Trouble diagnostics (workspace / buffer) |
| `<F2>`                     | Exit terminal mode to normal                    |

---

## Shell Aliases

| Alias | Command                                            |
| ----- | -------------------------------------------------- |
| `vim` | `nvim`                                             |
| `ta`  | `tmux attach`                                      |
| `ide` | `vim_ide.sh` — tmux sessionizer (vim + pi + shell) |
| `f`   | `vim $(fzf)`                                       |
| `xsc` | Copy to clipboard via xclip                        |

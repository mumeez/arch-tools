# Arch Tools

My personal Arch Linux configuration files and dotfiles.

## 🚀 Included Configurations

### 📝 Editors
- **Neovim** - LazyVim setup with custom plugins and themes
- **Doom Emacs** - Highly customized Emacs configuration with org-mode, LSP, and more

### 🖥️ Terminal & Shell
- **Kitty** - Fast, feature-rich GPU-accelerated terminal emulator
- **Fish** - Smart and user-friendly command line shell
- **Tmux** - Terminal multiplexer with custom plugins

### 🪟 Window Manager
- **Niri** - Scrollable-tiling Wayland compositor

### 🎨 Themes & Appearance
- **Dank Material Shell** - Custom Material Design shell theme
- **Dracula Theme** - Dark theme across multiple applications

## 📁 Structure

```
configs/
├── nvim/          # Neovim/LazyVim configuration
├── doom.d/        # Doom Emacs configuration
├── kitty/         # Kitty terminal settings
├── fish/          # Fish shell configuration
├── niri/          # Niri window manager config
└── tmux.conf      # Tmux configuration
```

## 🛠️ Installation

### Neovim (LazyVim)
```bash
# Backup existing config
mv ~/.config/nvim ~/.config/nvim.bak

# Clone this repo
git clone https://github.com/mumeez/arch-tools.git ~/arch-tools

# Link nvim config
ln -s ~/arch-tools/configs/nvim ~/.config/nvim

# Install plugins
nvim --headless "+Lazy! sync" +qa
```

### Doom Emacs
```bash
# Install Doom Emacs first
git clone --depth 1 https://github.com/doomemacs/doomemacs ~/.config/emacs
~/.config/emacs/bin/doom install

# Link config
ln -s ~/arch-tools/configs/doom.d ~/.doom.d

# Sync configuration
~/.config/emacs/bin/doom sync
```

### Other Configs
```bash
# Link remaining configs
ln -s ~/arch-tools/configs/kitty ~/.config/kitty
ln -s ~/arch-tools/configs/fish ~/.config/fish
ln -s ~/arch-tools/configs/niri ~/.config/niri
ln -s ~/arch-tools/configs/tmux.conf ~/.tmux.conf
```

## ⚡ Features

### Neovim
- 🎨 Dracula theme with transparency support
- 🔍 Telescope for fuzzy finding
- 🌳 Treesitter for syntax highlighting
- 📦 Lazy.nvim for plugin management
- 🚀 Optimized for performance

### Doom Emacs
- 🎯 Org-mode with Roam for note-taking
- 💻 LSP support for multiple languages
- 📧 Mu4e email setup
- 🌙 Dracula theme
- ⚡ Performance optimizations

### Terminal Setup
- 🐠 Fish shell with custom functions
- 🐱 Kitty terminal with custom theme
- 📱 Tmux with productivity plugins
- 🪟 Niri for tiling window management

## 🎯 Keybindings

### Neovim (LazyVim)
- `<leader>ff` - Find files
- `<leader>fg` - Live grep
- `<leader>fb` - Buffers
- `<leader>fh` - Help tags

### Doom Emacs
- `SPC f f` - Find file
- `SPC p p` - Switch project
- `SPC o r` - Org-roam
- `SPC o a` - Org-agenda

## 🤝 Contributing

Feel free to fork, customize, and submit issues!

## 📄 License

MIT License - feel free to use and modify

---

**Made with ❤️ on Arch Linux**
# dotfiles

The settings I use every day: terminal, tmux, shell, editor and desktop, all in the same theme, **tundra**. The repository also has a script that sets everything up on a new Ubuntu machine.

![Desktop](https://raw.githubusercontent.com/Mateusbrbza/dadwm/main/screenshots/desktop.png)

## What is here

| Folder | What it is | Goes to |
|---|---|---|
| [`dadwm/`](https://github.com/Mateusbrbza/dadwm) | My desktop: window manager, bar, menu, notifications, lock screen and GTK theme (submodule) | `~/.config/dadwm` |
| [`nvim/`](https://github.com/Mateusbrbza/nvim-setup) | Neovim (submodule) | `~/.config/nvim` |
| `alacritty/` | Terminal and its tundra colors | `~/.config/alacritty` |
| `tmux/` | tmux, its plugins and the tundra status bar | `~/.config/tmux` |
| `bash/` | The shell I use, with oh-my-bash | `~/.bashrc` |
| `zsh/` | zsh, the alternative | `~/.zshrc` |
| `claude/` | Claude Code with one profile per account, without any login | `~/.config/claude-profiles.sh` |
| `obsidian/` | Tundra theme for Obsidian | Each vault, with `obsidian/install.sh` |
| `htop/` | htop settings | `~/.config/htop` |
| `wireplumber/` | Bluetooth audio quality | `~/.config/wireplumber` |
| `fontconfig/` | JetBrainsMono Nerd Font as the font of the system | `~/.config/fontconfig` |

## New machine

On Ubuntu 24.04, as your normal user:

```sh
sudo apt install git
git clone https://github.com/Mateusbrbza/dotfiles.git ~/code/dotfiles
~/code/dotfiles/install.sh
```

The files are linked, not copied, so keep the folder where it is: editing `~/.bashrc` edits the repository. Existing files are moved to a backup folder first.

To install only a part, name the steps: `./install.sh links tmux`. `./install.sh --help` lists them.

## Documentation

- [Installation](docs/INSTALL.md): each step, what is left to do by hand, updating and undoing
- [The machine](docs/MACHINE.md): the hardware and system this runs on, and what depends on it
- [tmux](docs/TMUX.md): installation, plugins and keys
- [Alacritty](docs/ALACRITTY.md): installation and settings
- [Shell](docs/SHELL.md): bash, zsh and the aliases
- [Claude Code](docs/CLAUDE_CODE.md): work and personal accounts on the same machine
- [Apps](docs/APPS.md): Obsidian, htop, Bluetooth audio and the default browser
- [Theme](docs/THEME.md): the tundra colors and where each program gets them

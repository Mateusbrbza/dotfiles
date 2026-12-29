# Installation

## With the script

```sh
sudo apt install git
git clone https://github.com/Mateusbrbza/dotfiles.git ~/code/dotfiles
~/code/dotfiles/install.sh
```

It asks for the `sudo` password when needed, and can be run again at any time. `-y` skips the questions. The steps run in this order, and can be chosen by name (`./install.sh fonts links`):

| Step | What it does |
|---|---|
| `packages` | Installs from apt the terminal, tmux, zsh, fzf, ripgrep, fd, xclip, a C compiler, Python venv and Go. Downloads lazygit |
| `fonts` | Downloads the JetBrainsMono Nerd Font and makes it the default font |
| `links` | Links the bash, zsh, Alacritty and tmux settings to this repository |
| `shell` | Clones oh-my-bash and nvm, and installs Node.js 22 |
| `tmux` | Clones tpm and the plugins listed in `tmux.conf` |
| `nvim` | Installs Neovim from snap and links its settings |
| `claude` | Installs Claude Code and the profiles for more than one account |
| `apps` | htop settings, Bluetooth audio quality and Firefox as the default browser |
| `dadwm` | Asks first, then runs [dadwm's own installer](https://github.com/Mateusbrbza/dadwm#installation), which also compiles eww (a few minutes) |

Whatever would be replaced is moved to `~/.dotfiles-backup-DATE`, with the same folders inside.

## By hand, after the script

1. **Session:** log out and pick `dadwm` on the login screen (the gear icon on Ubuntu).
2. **Git identity**, which is not in the repository because this is public:
   ```sh
   git config --global user.name "NAME"
   git config --global user.email "EMAIL"
   ```
3. **SSH key for GitHub:** `ssh-keygen -t ed25519`, then add `~/.ssh/id_ed25519.pub` at [github.com/settings/keys](https://github.com/settings/keys).
4. **Neovim:** open `nvim` once and wait for the plugins and language servers to install, then reopen it.
5. **Settings of that machine only**, such as work aliases and tokens: put them in `~/.bashrc.local` and `~/.zshrc.local`. They are read at the end of each shell, and never go to the repository.
6. **Obsidian:** apply the theme to each vault, as in [APPS.md](APPS.md#obsidian).
7. **Claude Code:** log in to each account, as in [CLAUDE_CODE.md](CLAUDE_CODE.md).
8. **Hardware:** if it is not the same computer, see [what depends on it](MACHINE.md#what-depends-on-this-machine).

Apps I also use, which the script does not install: Firefox, Discord, Slack, Obsidian, Steam, Docker and KeePassXC.

## Without the script

On another distribution, install the equivalent of the `PACKAGES` at the top of [`install.sh`](../install.sh), plus Neovim 0.12 or newer, lazygit and a Nerd Font. Then link what you want:

```sh
cd ~/code/dotfiles
git submodule update --init
mkdir -p ~/.config/{alacritty,tmux}/themes ~/.config/fontconfig
ln -s "$PWD/bash/.bashrc" ~/.bashrc
ln -s "$PWD/zsh/.zshrc" ~/.zshrc
ln -s "$PWD/claude/profiles.sh" ~/.config/claude-profiles.sh
ln -s "$PWD/alacritty/alacritty.toml" ~/.config/alacritty/
ln -s "$PWD/alacritty/themes/tundra.toml" ~/.config/alacritty/themes/
ln -s "$PWD/tmux/tmux.conf" ~/.config/tmux/
ln -s "$PWD/tmux/themes/tundra.conf" ~/.config/tmux/themes/
ln -s "$PWD/fontconfig/fonts.conf" ~/.config/fontconfig/
ln -s "$PWD/nvim" ~/.config/nvim
```

The tmux plugins are in [TMUX.md](TMUX.md), oh-my-bash in [SHELL.md](SHELL.md), and dadwm in [its README](https://github.com/Mateusbrbza/dadwm#installation).

## Updating

```sh
cd ~/code/dotfiles
git pull
git submodule update --init
```

`dadwm` and `nvim` are separate repositories, and this one records a version of each. To move them to their latest version:

```sh
git submodule update --remote
git commit -am "chore: update submodules"
```

After updating dadwm, run `recompile-wm`.

To edit a submodule from inside this folder, first run `git switch main` in it: submodules start on a detached commit.

## Undoing

Delete the link and move the file back from the backup:

```sh
rm ~/.bashrc
mv ~/.dotfiles-backup-DATE/.bashrc ~/
```

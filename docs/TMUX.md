# tmux

## Installing

`./install.sh packages links tmux` does everything. By hand:

```sh
sudo apt install tmux git fzf xclip
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
mkdir -p ~/.config/tmux/themes
ln -s ~/code/dotfiles/tmux/tmux.conf ~/.config/tmux/
ln -s ~/code/dotfiles/tmux/themes/tundra.conf ~/.config/tmux/themes/
```

Open `tmux` and press `Ctrl+A`, then `Shift+I`, to install the plugins.

Needs tmux 3.1 or newer, which is when it started reading `~/.config/tmux`. If there is also a `~/.tmux.conf`, move it away, since tmux looks for its settings there too.

## Settings

- The prefix is `Ctrl+A`, instead of `Ctrl+B`.
- The bar is at the top, with the session and the current folder. Windows count from 1 and are renumbered when one closes.
- The mouse works, and copy mode uses vi keys.
- Closing a session goes to another one instead of leaving tmux.
- bash opens tmux by itself. zsh does not.

## Keys

`prefix` is `Ctrl+A`.

| Keys | Action |
|---|---|
| `Ctrl+H` `J` `K` `L` | Go to the pane on that side, also across Neovim splits |
| `Alt+H` / `Alt+J` | Previous / next window |
| `prefix` `h` `j` `k` `l` | Go to the pane on that side |
| `prefix` `Ctrl+H` `J` `K` | Resize the pane |
| `prefix` `c` / `%` / `"` | New window / split side by side / split top and bottom |
| `prefix` `d` / `s` | Leave the session / choose a session |
| `prefix` `[` | Copy mode |
| `prefix` `y` / `Y` | Copy the command line / the current folder |
| `prefix` `\` | Menu with the main actions |
| `prefix` `Ctrl+S` / `Ctrl+R` | Save / restore the sessions |
| `prefix` `R` | Reload the settings |
| `prefix` `I` / `U` | Install / update the plugins |

`prefix` `Ctrl+L` should resize to the right, but vim-tmux-navigator takes it to clear the screen, since `Ctrl+L` alone changes panes.

## Plugins

| Plugin | What for |
|---|---|
| [tpm](https://github.com/tmux-plugins/tpm) | Installs the others |
| [vim-tmux-navigator](https://github.com/christoomey/vim-tmux-navigator) | The same keys for tmux panes and Neovim splits |
| [tmux-resurrect](https://github.com/tmux-plugins/tmux-resurrect) | Saves and restores the sessions, with the text of each pane |
| [tmux-continuum](https://github.com/tmux-plugins/tmux-continuum) | Saves every 15 minutes, and restores when tmux starts |
| [tmux-sensible](https://github.com/tmux-plugins/tmux-sensible) | Common defaults |
| [tmux-yank](https://github.com/tmux-plugins/tmux-yank) | Copies to the system clipboard (needs `xclip`) |
| [tmux-git-autofetch](https://github.com/thepante/tmux-git-autofetch) | `git fetch` in the background for the open repositories |
| [tmux-menus](https://github.com/jaclu/tmux-menus) | The menu on `prefix` `\` |

To add one, include a `set -g @plugin '...'` line in `tmux.conf`, reload and press `prefix` `I`.

tmux-git-autofetch adds a line to your crontab, which looks for open repositories every minute while tmux is running. It does so when the plugin loads, and the line stays after the plugin is removed: delete it with `crontab -e`.

continuum saves from the right side of the status bar. That is why `status-right` is empty in the theme and not removed: a theme that sets it after the plugins load stops the automatic saving.

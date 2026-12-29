# Shell

bash is the login shell, and the one I use. zsh is also set up, with the same aliases.

## bash

Uses [oh-my-bash](https://github.com/ohmybash/oh-my-bash) with the `clean` theme and the `git`, `bashmarks`, `npm` and `nvm` plugins. Opening a terminal enters tmux: the session that already exists, or a new one.

```sh
git clone https://github.com/ohmybash/oh-my-bash.git ~/.oh-my-bash
ln -s ~/code/dotfiles/bash/.bashrc ~/.bashrc
```

Cloning is enough. oh-my-bash's own installer would replace `.bashrc`.

fzf adds `Ctrl+R` to search the history, `Ctrl+T` to insert a file and `Alt+C` to enter a folder. It is loaded in `.bashrc`, and not by the oh-my-bash plugin, which needs a newer fzf than the one in Ubuntu 24.04.

## zsh

No framework: the `adam1` prompt, completion with a menu, emacs keys and shared history. When entering a folder inside tmux, it runs `git fetch` in the background.

To make it the default, log out after:

```sh
chsh -s "$(which zsh)"
```

## Node.js

Comes from [nvm](https://github.com/nvm-sh/nvm). The script installs version 22: `nvm install VERSION` adds others.

## Aliases

| Alias | What it does |
|---|---|
| `lg` | lazygit |
| `tmuxterm` | New tmux session |
| `recompile-wm` | Rebuilds and restarts dadwm |
| `claude-personal` / `claude-work` | Claude Code with each [account](CLAUDE_CODE.md) |
| `nvim-personal` / `nvim-work` | Neovim with each Claude Code account |

## This machine only

`~/.bashrc.local` and `~/.zshrc.local` are read at the end, if they exist. Work aliases, tokens and anything else that should not be public go there.

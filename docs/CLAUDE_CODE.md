# Claude Code: more than one account

Work and personal accounts side by side, each with its own login, settings and history. They can be open at the same time.

## Setting up

```sh
~/code/dotfiles/install.sh links claude
```

Open a new terminal and log in to each account, once per machine:

```sh
claude-personal
claude-work
```

The browser may already be signed in to the other account: check which one it shows before authorizing. Inside Claude Code, `/status` shows the account in use.

## Using

| Command | What it does |
|---|---|
| `claude-personal` / `claude-work` | Claude Code with that account |
| `nvim-personal` / `nvim-work` | Neovim, with Claude Code inside it using that account |
| `claude-profile NAME COMMAND` | Any other command with that profile |

## Changing the profiles

In `~/.bashrc.local` (or `~/.zshrc.local`), which stays out of the repository:

```sh
CLAUDE_PROFILES=(personal work client)
CLAUDE_DEFAULT_PROFILE=personal
```

The first line creates `claude-client` and `nvim-client`. The second chooses the account of plain `claude`, which otherwise uses `~/.claude`, a separate profile.

## How it works

Claude Code keeps everything in the folder of the `CLAUDE_CONFIG_DIR` variable, and each profile points it to `~/.claude-NAME`. This is the way [its documentation](https://code.claude.com/docs/en/authentication) recommends.

Settings, plugins and skills are also separate. To share skills, for example:

```sh
ln -s ~/.claude-personal/skills ~/.claude-work/skills
```

## What is not here

No login, token, email, settings or history. Those stay in `~/.claude-NAME`, and `.gitignore` blocks them in case one of the folders is copied here by mistake. Never copy `.credentials.json` to another machine: log in again there.

To remove a profile from a machine, use `/logout` in it and then delete its folder.

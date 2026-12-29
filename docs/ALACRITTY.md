# Alacritty

## Installing

`./install.sh packages fonts links` does everything. By hand:

```sh
sudo apt install alacritty
mkdir -p ~/.config/alacritty/themes
ln -s ~/code/dotfiles/alacritty/alacritty.toml ~/.config/alacritty/
ln -s ~/code/dotfiles/alacritty/themes/tundra.toml ~/.config/alacritty/themes/
```

It also needs the [JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads), in `~/.local/share/fonts`. Run `fc-cache` after copying it there. To check: `fc-list | grep "JetBrainsMono Nerd Font Mono"`.

## Settings

| Setting | Value | Why |
|---|---|---|
| `import` | `themes/tundra.toml` | The colors, in their own file |
| `window.padding` | 0 | tmux goes up to the edges |
| `window.resize_increments` | `true` | Floating windows resize by whole characters |
| `font.size` | 11.5 | |
| `font` | JetBrainsMono Nerd Font Mono | The "Mono" version keeps icons one character wide |

Changes apply as soon as the file is saved.

## Versions

- The TOML format needs Alacritty 0.13 or newer. Ubuntu 24.04 has 0.13.
- From 0.14 on, `import` belongs under `[general]`. The current place still works there, with a warning.

`Super + Return` opens it in dadwm. The system monitor and Bluetooth panels of dadwm also run in Alacritty, with their own size and font.

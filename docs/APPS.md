# Apps

`./install.sh apps` sets up everything here except Obsidian, which needs the folder of each vault.

## Obsidian

The Tundra theme, dark mode only. With Obsidian closed:

```sh
~/code/dotfiles/obsidian/install.sh ~/path/to/vault
```

It copies the theme to the vault and turns it on, without changing fonts or other settings. More than one vault can be given. To go back, choose another theme in Settings > Appearance. After changing `theme.css`, run it again.

If the vault is a git repository, the theme shows up as a change in it.

## htop

Two columns of meters, with the I/O tab. The file is copied, and not linked, because htop writes to it when it closes. To save new settings in the repository:

```sh
cp ~/.config/htop/htoprc ~/code/dotfiles/htop/
```

## Bluetooth audio

`51-ldac-quality.lua` sets LDAC, the high quality codec of some headphones, to `mq`. It is the lowest of its three fixed bitrates, and the least likely to stutter. `sq` and `hq` sound better, but need a stronger signal.

To apply a change:

```sh
systemctl --user restart wireplumber
```

This is the format of WirePlumber 0.4, from Ubuntu 24.04. Version 0.5 and later use another one, so the script skips it there.

## Default browser

Firefox, set with `xdg-settings`. To check: `xdg-settings get default-web-browser`.

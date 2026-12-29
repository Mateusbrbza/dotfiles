# The machine

These settings are used on this desktop computer:

| Part | Model |
|---|---|
| Motherboard | Gigabyte A520M DS3H V2 |
| CPU | AMD Ryzen 7 5700G (8 cores, 16 threads) |
| GPU | AMD Radeon RX 5600 XT, 6 GB |
| Memory | 32 GB |
| Disk | 512 GB NVMe SSD |
| Monitor | 2560x1080 ultrawide, HDMI, 60 Hz |
| Keyboard | 2.4 GHz wireless, `us` layout with `br` to switch |
| Network | Gigabit Ethernet, no Wi-Fi |
| Bluetooth | Realtek USB adapter |

| Software | Version |
|---|---|
| System | Ubuntu 24.04 LTS, kernel 6.17 |
| Graphics | Xorg, with the open source `radeonsi` driver |
| Window manager | [dadwm](https://github.com/Mateusbrbza/dadwm) |
| Terminal | Alacritty 0.13 with tmux 3.4 |
| Shell | bash with oh-my-bash |
| Editor | Neovim 0.13 |

## What depends on this machine

| What | Where | On another machine |
|---|---|---|
| CPU temperature in the menu | `cpu_temp` in `~/.config/eww/var.yuck` | It reads the `k10temp-pci-00c3` sensor, from AMD CPUs. Run `sensors` to find yours |
| Keyboard layouts | `setxkbmap` in `dadwm/scripts/run.sh` | Change `us,br` |
| Weather city | `CITY`, `LATITUDE` and `LONGITUDE` in `~/.config/eww/scripts/weather` | Change the three |
| picom backend | `dadwm/picom/picom.conf` | Remove the `backend` line if there are video issues |
| Laptop: battery and brightness | Not in the bar or the menu | This is a desktop computer, so there is nothing for them |
| Font size | `size` in `alacritty/alacritty.toml` | 11.5 suits this monitor (about 82 DPI) |

NVIDIA cards need their own driver before anything else: `sudo ubuntu-drivers install`.

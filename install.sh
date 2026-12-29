#!/bin/bash
# Sets up a new Ubuntu/Debian machine with these dotfiles.
# Usage: ./install.sh [-y] [STEP...]
#
#   -y      does not ask anything
#   STEP    runs only the given steps, in this order: packages fonts links shell tmux nvim claude apps dadwm
#
# It can be run again: what is already done is skipped. Files that would be
# replaced are moved to ~/.dotfiles-backup-DATE first.

set -euo pipefail

STEPS=(packages fonts links shell tmux nvim claude apps dadwm)

PACKAGES=(
  git curl ca-certificates unzip xz-utils fontconfig build-essential
  alacritty tmux zsh fzf ripgrep fd-find xclip htop xdg-utils
  # used by Neovim's language servers and formatters
  python3-venv golang-go
)
FONT_URL=https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz
NVM_VERSION=v0.40.3
NODE_VERSION=22
LAZYGIT_VERSION=0.57.0
LAZYGIT_SHA256_x86_64=ced011ecd1459d069c66128fbf172b7248c8b99d8983fa17d84a247a98146d5e
LAZYGIT_SHA256_aarch64=6bc14dcfafe943363226ed2a2c222d5dda68247acc9bdc382d129dd7fe98f985

repo=$(dirname "$(readlink -f "$0")")
config="$HOME/.config"
backup="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
yes=false

step() { printf '\n\033[1;34m==> %s\033[0m\n' "$*"; }
info() { printf '    %s\n' "$*"; }
warn() { printf '\033[1;33m    %s\033[0m\n' "$*"; }
die() { printf '\033[1;31mError:\033[0m %s\n' "$*" >&2; exit 1; }

confirm() { # the default answer is yes
  $yes && return
  local answer
  read -rp "    $1 [Y/n] " answer || die "no answer; use -y to run without questions"
  [[ ! $answer =~ ^[Nn] ]]
}

# link SOURCE DESTINATION: the source is a path in the repository
link() {
  local src="$repo/$1" dst=$2
  if [ "$(readlink -f "$dst")" = "$(readlink -f "$src")" ]; then
    info "$dst is already linked"
    return
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mkdir -p "$(dirname "$backup/${dst#"$HOME"/}")"
    mv "$dst" "$backup/${dst#"$HOME"/}"
    info "backup: $backup/${dst#"$HOME"/}"
  fi
  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  info "$dst -> $src"
}

# clone URL DESTINATION [REF]
clone() {
  if [ -d "$2" ]; then
    info "$2 already exists"
  else
    info "cloning $1"
    git -c advice.detachedHead=false clone --quiet --depth 1 ${3:+--branch "$3"} "$1" "$2"
  fi
}

submodule() {
  [ -n "$(ls -A "$repo/$1" 2>/dev/null)" ] || git -C "$repo" submodule update --init "$1"
}

install_packages() {
  step "Packages"
  sudo apt-get update
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y "${PACKAGES[@]}"

  # Not in apt, or too old there
  if command -v lazygit >/dev/null; then
    info "lazygit is already installed"
  else
    local arch sum name=LAZYGIT_SHA256_$(uname -m)
    sum=${!name:-}
    if [ -n "$sum" ]; then
      arch=$(uname -m | sed s/aarch64/arm64/)
      curl -fsSL --retry 3 -o "$tmp/lazygit.tar.gz" \
        "https://github.com/jesseduffield/lazygit/releases/download/v$LAZYGIT_VERSION/lazygit_${LAZYGIT_VERSION}_linux_$arch.tar.gz"
      echo "$sum  $tmp/lazygit.tar.gz" | sha256sum --check --quiet
      tar -xzf "$tmp/lazygit.tar.gz" -C "$tmp" lazygit
      sudo install -m 755 "$tmp/lazygit" /usr/local/bin/lazygit
      info "installed lazygit $LAZYGIT_VERSION"
    else
      warn "lazygit: install it by hand on $(uname -m)"
    fi
  fi
}

install_fonts() {
  step "Fonts"
  if [ -n "$(fc-list 'JetBrainsMono Nerd Font Propo')" ]; then
    info "JetBrainsMono Nerd Font is already installed"
  else
    local dir="$HOME/.local/share/fonts/JetBrainsMonoNerdFont"
    info "downloading JetBrainsMono Nerd Font"
    curl -fsSL --retry 3 -o "$tmp/font.tar.xz" "$FONT_URL"
    mkdir -p "$dir"
    tar -xJf "$tmp/font.tar.xz" -C "$dir"
  fi
  link fontconfig/fonts.conf "$config/fontconfig/fonts.conf"
  fc-cache
}

install_links() {
  step "Settings"
  # what is only for this machine goes in ~/.bashrc.local and ~/.zshrc.local
  link bash/.bashrc "$HOME/.bashrc"
  link zsh/.zshrc "$HOME/.zshrc"
  link claude/profiles.sh "$config/claude-profiles.sh"
  link alacritty/alacritty.toml "$config/alacritty/alacritty.toml"
  link alacritty/themes/tundra.toml "$config/alacritty/themes/tundra.toml"
  link tmux/tmux.conf "$config/tmux/tmux.conf"
  link tmux/themes/tundra.conf "$config/tmux/themes/tundra.conf"
  # tmux also looks for its settings there
  [ ! -e "$HOME/.tmux.conf" ] || warn "~/.tmux.conf exists and can conflict with these settings: move it away"
}

install_shell() {
  step "Shell"
  clone https://github.com/ohmybash/oh-my-bash.git "$HOME/.oh-my-bash"
  clone https://github.com/nvm-sh/nvm.git "$HOME/.nvm" "$NVM_VERSION"
  # nvm does not work with "set -eu"
  if bash -c '. "$HOME/.nvm/nvm.sh" --no-use; nvm install "$1" && nvm alias default "$1"' _ "$NODE_VERSION" >"$tmp/nvm.log" 2>&1; then
    info "Node.js $NODE_VERSION"
  else
    cat "$tmp/nvm.log" >&2
    die "could not install Node.js"
  fi
}

# The same as "prefix + I" inside tmux
install_tmux() {
  step "tmux plugins"
  local plugin
  while read -r plugin; do
    clone "https://github.com/$plugin" "$config/tmux/plugins/${plugin#*/}"
  done < <(sed -n "s/^set -g @plugin '\([^']*\)'.*/\1/p" "$repo/tmux/tmux.conf")
}

install_nvim() {
  step "Neovim"
  if command -v nvim >/dev/null; then
    info "already installed: $(nvim --version | head -1)"
  elif command -v snap >/dev/null; then
    sudo snap install nvim --classic # the one in apt is too old for the settings
  else
    warn "install Neovim 0.12 or newer: https://github.com/neovim/neovim/releases"
  fi
  submodule nvim
  link nvim "$config/nvim"
  info "the plugins are installed the first time you open nvim"
}

install_claude() {
  step "Claude Code"
  if command -v claude >/dev/null || [ -x "$HOME/.local/bin/claude" ]; then
    info "already installed"
  else
    curl -fsSL --retry 3 -o "$tmp/claude.sh" https://claude.ai/install.sh
    bash "$tmp/claude.sh"
  fi
  link claude/profiles.sh "$config/claude-profiles.sh"
  info "log in to each account with claude-personal and claude-work"
}

install_apps() {
  step "Apps"
  # copied and not linked, because htop writes to this file when it closes
  if [ -e "$config/htop/htoprc" ]; then
    info "htop already has settings; to use these: cp $repo/htop/htoprc $config/htop/"
  else
    mkdir -p "$config/htop"
    cp "$repo/htop/htoprc" "$config/htop/htoprc"
    info "installed the htop settings"
  fi

  # WirePlumber 0.5 changed the format of its settings
  if dpkg --compare-versions "$(dpkg-query -W -f '${Version}' wireplumber 2>/dev/null || echo 0)" gt 0.5~ ||
    ! command -v wireplumber >/dev/null; then
    warn "Bluetooth audio: the LDAC setting is only for WirePlumber 0.4, skipped"
  else
    link wireplumber/51-ldac-quality.lua "$config/wireplumber/bluetooth.lua.d/51-ldac-quality.lua"
  fi

  local browser=firefox_firefox.desktop # the snap that comes with Ubuntu
  if [ -e "/var/lib/snapd/desktop/applications/$browser" ]; then
    xdg-settings set default-web-browser "$browser" && info "Firefox is the default browser" ||
      warn "could not set the default browser"
  fi
}

install_dadwm() {
  step "dadwm"
  if ! confirm "Install the desktop (dadwm, eww, rofi, picom and the GTK theme)?"; then
    return
  fi
  local dir="$config/dadwm" args=()
  # a clone that is already in place is used as it is
  if [ ! -e "$dir/install.sh" ]; then
    submodule dadwm
    dir="$repo/dadwm"
  fi
  $yes && args=(-y)
  "$dir/install.sh" "${args[@]}"
}

selected=()
for arg in "$@"; do
  case "$arg" in
    -y | --yes) yes=true ;;
    -h | --help) sed -n '2,10s/^# \{0,1\}//p' "$0"; exit ;;
    *)
      [[ " ${STEPS[*]} " == *" $arg "* ]] || die "unknown option or step: $arg (see --help)"
      selected+=("$arg")
      ;;
  esac
done
[ ${#selected[@]} -gt 0 ] || selected=("${STEPS[@]}")

[ "$(id -u)" -ne 0 ] || die "run it as your normal user, without sudo; it asks for the password when needed"
command -v apt-get >/dev/null || die "this script is for Ubuntu/Debian. See docs/INSTALL.md for the manual steps."

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

for name in "${STEPS[@]}"; do
  [[ " ${selected[*]} " != *" $name "* ]] || "install_$name"
done

step "Done"
[ ! -d "$backup" ] || info "your previous files are in $backup"
info "Open a new terminal to use the new settings. What is left to do by hand is in docs/INSTALL.md."

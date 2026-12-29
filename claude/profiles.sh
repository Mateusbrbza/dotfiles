# Claude Code with more than one account. Read by .bashrc and .zshrc.
#
# Each profile is a folder, ~/.claude-NAME, with its own login, settings and
# history. Nothing from those folders belongs in this repository.
#
# To change the profiles on one machine, set these in ~/.bashrc.local or ~/.zshrc.local:
#   CLAUDE_PROFILES=(personal work client)
#   CLAUDE_DEFAULT_PROFILE=personal    # the one that plain "claude" uses

[ -n "${CLAUDE_PROFILES+x}" ] || CLAUDE_PROFILES=(personal work)

# claude-profile NAME [COMMAND...]: runs a command (claude, if none) with that profile
claude-profile() {
  case "${1:-}" in
    "" | *[!A-Za-z0-9_-]*)
      echo "usage: claude-profile NAME [COMMAND...]" >&2
      return 1
      ;;
  esac
  local dir="$HOME/.claude-$1"
  shift
  [ $# -gt 0 ] || set -- claude
  [ -d "$dir" ] || mkdir -m 700 "$dir" || return
  CLAUDE_CONFIG_DIR="$dir" "$@"
}

# claude-NAME and nvim-NAME for each profile
for _profile in "${CLAUDE_PROFILES[@]}"; do
  alias "claude-$_profile=claude-profile $_profile claude"
  alias "nvim-$_profile=claude-profile $_profile nvim"
done
unset _profile

# Not when it is already set, such as in a terminal opened inside a profile
if [ -n "${CLAUDE_DEFAULT_PROFILE:-}" ] && [ -z "${CLAUDE_CONFIG_DIR:-}" ]; then
  export CLAUDE_CONFIG_DIR="$HOME/.claude-$CLAUDE_DEFAULT_PROFILE"
fi

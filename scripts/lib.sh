# Shared by the other scripts. The options of the task arrive as variables:
# ROM, RISING, FOLDER, SYNC, FIX, KSU, SUSFS and UNAME.
set -euo pipefail

TASK=${TASKMER_PROJECT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}
FOLDER=${FOLDER/#\~/$HOME}
SOURCE=$FOLDER/$ROM            # each ROM has sources of its own
DEVICE=device/xiaomi/garnet
KERNEL=kernel/xiaomi/sm7435
SUSFS_PUBLIC=https://gitlab.com/simonpunk/susfs4ksu
SUSFS_FORK=https://github.com/sudo-joaopuser/susfs4ksu.git

say()  { printf '\e[1m%s\e[0m\n' "$*"; }
warn() { printf '\e[33mWARNING: %s\e[0m\n' "$*"; }
fail() { printf '\e[31m%s\e[0m\n' "$*" >&2; exit 1; }

# Some repositories are private. If Git had to ask for the login, it is kept in
# memory only, for two days, so that it asks once.
private_git() {
  git -c credential.helper='cache --timeout=172800' -c credentialCache.ignoreSIGHUP=true "$@"
}

# with_installclean
# Tells if m installclean was chosen. The task asks it right before each build.
with_installclean() { [ "${CLEAN:-}" = "m installclean and build" ]; }

# install_clean
# Runs m installclean if it was chosen. It needs the lunch of the ROM, so each
# build.sh calls it right after that.
install_clean() {
  with_installclean || return 0
  say "m installclean"
  m installclean || fail "m installclean failed"
}

# tree <folder> <url> [branch]
# Clones a tree. One that is already there is left as it is, with your changes.
# To get it again, delete the folder.
tree() {
  local dir=$1 url=$2 branch=${3:-}
  if [ -e "$dir" ]; then
    echo "$dir is already there, left as it is"
    return
  fi
  say "$dir"
  rm -rf "$dir.part"           # what an interrupted download left
  mkdir -p "$(dirname "$dir")"
  private_git clone --progress ${branch:+-b "$branch"} "$url" "$dir.part"
  mv "$dir.part" "$dir"
}

# swap <file> <old text> <new text>
swap() {
  if grep -qF -- "$3" "$1"; then
    echo "  $1: already done"
  elif grep -qF -- "$2" "$1"; then
    OLD=$2 NEW=$3 perl -pi -e 's/\Q$ENV{OLD}\E/$ENV{NEW}/g' "$1"
    echo "  $1: $2 -> $3"
  else
    fail "$1 does not have \"$2\". The tree changed, so this patch has to be updated."
  fi
}

# add <file> <file with the text> <line that tells it is already there>
add() {
  if grep -qF -- "$3" "$1"; then
    echo "  $1: already done"
  else
    { echo; cat "$2"; } >> "$1"
    echo "  $1: added $(basename "$2")"
  fi
}

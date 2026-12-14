#!/usr/bin/env bash
# Finds out now what would only fail hours later.
. "$(dirname "$0")/lib.sh"

if [ ! -x "$TASK/roms/$ROM/build.sh" ]; then
  fail "$ROM is not set up yet. Ready to build: $(cd "$TASK/roms" && ls | tr '\n' ' ')"
fi

if [ "$ROM" != RisingOS ] && [ "$RISING" = all ]; then
  fail "\"all\" is only for RisingOS. Choose another version and run the task again."
fi

if [ "$SUSFS" != No ] && [ "$KSU" != true ]; then
  fail "SUSFS only works with KernelSU-Next. Turn it on, or choose No in SUSFS."
fi

missing=()
for tool in git git-lfs curl patch python3 repo; do
  command -v "$tool" > /dev/null || missing+=("$tool")
done
if [ ${#missing[@]} -gt 0 ]; then
  echo "Missing: ${missing[*]}"
  echo "  sudo apt install git git-lfs curl patch python3"
  echo "  mkdir -p ~/.local/bin && curl -o ~/.local/bin/repo https://storage.googleapis.com/git-repo-downloads/repo && chmod +x ~/.local/bin/repo"
  fail "Install what is missing and run the task again."
fi

mkdir -p "$SOURCE"
echo "ROM:     $ROM"
echo "Sources: $SOURCE"
echo "Root:    KernelSU-Next $KSU, SUSFS $SUSFS"

disk=$(df -BG --output=avail "$SOURCE" | tail -n 1 | tr -dc 0-9)
ram=$(awk '/MemTotal|SwapTotal/ {kb += $2} END {print int(kb / 1048576)}' /proc/meminfo)
echo "Free:    ${disk} GB of disk, ${ram} GB of memory and swap"
if [ "$SYNC" = true ] && [ "$FIX" != true ] && [ ! -d "$SOURCE/.repo" ] && [ "$disk" -lt 300 ]; then
  warn "sources and build need around 300 GB"
fi
if [ "$ram" -lt 32 ]; then
  warn "the build usually needs 32 GB or more, and may be killed half way"
fi
if [ "$FIX" = true ] && { [ ! -f "$SOURCE/build/envsetup.sh" ] || [ ! -d "$SOURCE/$DEVICE" ]; }; then
  fail "There is nothing to fix in $SOURCE yet. Turn off Just fix and build."
fi
if [ "$SYNC" != true ] && [ ! -f "$SOURCE/build/envsetup.sh" ]; then
  fail "There are no sources in $SOURCE. Turn on Sync sources."
fi

# access <repository>
# Makes sure that a private repository can be downloaded, asking for the login
# if it has to.
access() {
  if ! GIT_TERMINAL_PROMPT=0 private_git ls-remote "$1" HEAD > /dev/null 2>&1; then
    say "${1##*/} is private, so GitHub needs your login."
    echo "Use a token as the password: https://github.com/settings/tokens"
    private_git ls-remote "$1" HEAD > /dev/null || fail "GitHub refused the login."
  fi
  echo "Access to ${1##*/}: ok"
}
if [ "$SUSFS" = MyFork ] && [ ! -d "$SOURCE/$KERNEL/susfs4ksu" ]; then
  access "$SUSFS_FORK"
fi
if [ "$ROM" = PixelOS-QPR2 ] && [ "$FIX" != true ] && [ ! -d "$SOURCE/vendor/xiaomi/garnet" ]; then
  . "$TASK/roms/$ROM/trees.sh"
  access "$VENDOR"
fi

say "Everything is ready"

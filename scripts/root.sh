#!/usr/bin/env bash
# KernelSU Next with susfs, in the kernel.
. "$(dirname "$0")/lib.sh"
cd "$SOURCE/$KERNEL"

patch=50_add_susfs_in_gki-android15-6.6.patch
if [ -f .garnet-builder-root ]; then
  echo "Root was already added to this kernel"
  exit 0
fi
if [ -d susfs4ksu ] || [ -f "$patch" ]; then
  fail "A previous try stopped half way. Delete $SOURCE/$KERNEL and run the task again, to start from a clean kernel."
fi

say "KernelSU Next"
curl -LSs "https://raw.githubusercontent.com/pershoot/KernelSU-Next/refs/heads/dev-susfs/kernel/setup.sh" | bash -s dev-susfs
[ -e drivers/kernelsu/Kconfig ] || fail "KernelSU Next was not added"

say "susfs"
private_git clone --depth=1 "$SUSFS" -b gki-android15-6.6
cp susfs4ksu/kernel_patches/fs/* fs/
cp susfs4ksu/kernel_patches/include/linux/* include/linux/
cp "susfs4ksu/kernel_patches/$patch" .
patch -p1 < "$patch" || fail "The susfs patch does not fit this kernel. The .rej files say where."

touch .garnet-builder-root
say "Root added"

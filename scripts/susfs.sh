#!/usr/bin/env bash
# susfs, in the kernel: the public one or MyFork, which is private.
. "$(dirname "$0")/lib.sh"
cd "$SOURCE/$KERNEL"

patch=50_add_susfs_in_gki-android15-6.6.patch
if [ -f .garnet-builder-susfs ]; then
  [ "$(cat .garnet-builder-susfs)" = "$SUSFS" ] || fail "This kernel already has susfs $(cat .garnet-builder-susfs). Delete $SOURCE/$KERNEL to change it."
  echo "susfs ($SUSFS) was already added to this kernel"
  exit 0
fi
if [ -d susfs4ksu ] || [ -f "$patch" ]; then
  fail "A previous try stopped half way. Delete $SOURCE/$KERNEL and run the task again, to start from a clean kernel."
fi

case $SUSFS in
  Public) url=$SUSFS_PUBLIC ;;
  *) url=$SUSFS_FORK ;;
esac
private_git clone --depth=1 "$url" -b gki-android15-6.6 susfs4ksu
cp susfs4ksu/kernel_patches/fs/* fs/
cp susfs4ksu/kernel_patches/include/linux/* include/linux/
cp "susfs4ksu/kernel_patches/$patch" .
patch -p1 < "$patch" || fail "The susfs patch does not fit this kernel. The .rej files say where."
echo "$SUSFS" > .garnet-builder-susfs
say "susfs added ($SUSFS)"

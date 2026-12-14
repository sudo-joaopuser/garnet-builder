#!/usr/bin/env bash
# KernelSU-Next, in the kernel.
. "$(dirname "$0")/lib.sh"
cd "$SOURCE/$KERNEL"

# dev-susfs expects the susfs files in the kernel and does not compile without
# them. dev is the same thing without susfs.
branch=dev-susfs
if [ "$SUSFS" = No ]; then branch=dev; fi

if [ "$(cat .garnet-builder-kernelsu 2> /dev/null)" = "$branch" ]; then
  echo "KernelSU-Next ($branch) was already added to this kernel"
  exit 0
fi
curl -LSs "https://raw.githubusercontent.com/pershoot/KernelSU-Next/refs/heads/dev-susfs/kernel/setup.sh" | bash -s "$branch"
[ -e drivers/kernelsu/Kconfig ] || fail "KernelSU-Next was not added"
echo "$branch" > .garnet-builder-kernelsu
say "KernelSU-Next added ($branch)"

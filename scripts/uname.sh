#!/usr/bin/env bash
# Makes the kernel version look like the stock one, without "-dirty".
. "$(dirname "$0")/lib.sh"
cd "$SOURCE/$KERNEL"

config=arch/arm64/configs/vendor/garnet_GKI.config
[ -f "$config" ] || fail "$config is not in this kernel"

sed -i '/CONFIG_LOCALVERSION/d' "$config"
printf 'CONFIG_LOCALVERSION="-android15-8"\nCONFIG_LOCALVERSION_AUTO=y\n' >> "$config"
grep LOCALVERSION "$config"

sed -i 's/-dirty//' ./scripts/setlocalversion
if grep -q -- "-dirty" scripts/setlocalversion; then
  fail "scripts/setlocalversion still adds -dirty"
fi
say "Kernel uname is clean"

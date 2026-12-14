. "$TASK/roms/RisingOS/versions.sh"
case $VERSION in
  GApps | Core) type=user ;;
  *) type=userdebug ;;
esac
use_version
say "RisingOS $VERSION ($type)"

set +eu  # the scripts of Android do not expect these
. build/envsetup.sh
riseup garnet "$type" || fail "riseup failed"
install_clean
rise b || fail "The build failed"
set -eu

zip=$(ls -t out/target/product/garnet/RisingOS-*.zip 2> /dev/null | head -n 1)
[ -n "$zip" ] || fail "The build ended, but there is no zip in out/target/product/garnet"
say "Ready: $SOURCE/$zip ($(du -h "$zip" | cut -f1))"

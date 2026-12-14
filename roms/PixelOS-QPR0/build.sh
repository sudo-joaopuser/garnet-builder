set +eu  # the scripts of Android do not expect these
. build/envsetup.sh
lunch custom_garnet-cp2a-userdebug || fail "lunch failed"
install_clean
m pixelos || fail "The build failed"
set -eu

zip=$(ls -t out/target/product/garnet/*.zip 2> /dev/null | head -n 1)
[ -n "$zip" ] || fail "The build ended, but there is no zip in out/target/product/garnet"
say "Ready: $SOURCE/$zip ($(du -h "$zip" | cut -f1))"

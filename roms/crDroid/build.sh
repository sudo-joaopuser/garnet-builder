set +eu  # the scripts of Android do not expect these
. build/envsetup.sh
if [ "$CLEAN" = true ]; then
  breakfast garnet || fail "breakfast failed"  # brunch only does it later
  install_clean
fi
brunch garnet || fail "The build failed"
set -eu

zip=$(ls -t out/target/product/garnet/*.zip 2> /dev/null | head -n 1)
[ -n "$zip" ] || fail "The build ended, but there is no zip in out/target/product/garnet"
say "Ready: $SOURCE/$zip ($(du -h "$zip" | cut -f1))"

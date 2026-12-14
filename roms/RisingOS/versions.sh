# The versions of RisingOS. Shared by patches.sh and build.sh.
# With "all", the first build is GApps and the task has a step for each of the
# others, which says the version in RISING.
VERSION=$RISING
if [ "$VERSION" = all ]; then VERSION=GApps; fi

# use_version
# Writes the flags of the version at the end of lineage_garnet.mk, in place of
# the ones from the version before.
use_version() {
  local mk=$SOURCE/$DEVICE/lineage_garnet.mk
  sed -i '/^# GMS (written by garnet-builder)$/,/^# GMS end$/d' "$mk"
  {
    echo "# GMS (written by garnet-builder)"
    cat "$TASK/roms/RisingOS/versions/$VERSION.mk"
    echo "# GMS end"
  } >> "$mk"
}

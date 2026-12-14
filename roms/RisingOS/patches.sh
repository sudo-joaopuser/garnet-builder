# Adds the RisingOS options to the device tree. Running it again does nothing.
. "$TASK/roms/RisingOS/versions.sh"
say "Applying Trees Patches"

add "$DEVICE/lineage_garnet.mk" "$TASK/roms/RisingOS/lineage_garnet.mk.add" "RISING_MAINTAINER"
use_version
echo "  $DEVICE/lineage_garnet.mk: flags of $VERSION"
say "Patches applied"

# Turns the crDroid device tree into an InfinityX one. Running it again does
# nothing.
say "Applying Trees Patches"
cd "$DEVICE"
here=$TASK/roms/infinityX

# The product: file, name and where it inherits from
if [ -f lineage_garnet.mk ]; then
  mv lineage_garnet.mk infinity_garnet.mk
  echo "  lineage_garnet.mk is now infinity_garnet.mk"
fi
swap AndroidProducts.mk lineage_garnet.mk infinity_garnet.mk
swap infinity_garnet.mk "PRODUCT_NAME := lineage_garnet" "PRODUCT_NAME := infinity_garnet"
swap infinity_garnet.mk vendor/lineage/config/common_full_phone.mk vendor/infinity/config/common_full_phone.mk
add infinity_garnet.mk "$here/infinity_garnet.mk.add" "INFINITY_MAINTAINER"

# Names shown in Settings
add rootdir/etc/init.garnet.rc "$here/init.garnet.rc.add" "ro.infinity.soc"

# Reserved size of the partitions
swap BoardConfig.mk vendor/lineage/config/BoardConfigReservedSize.mk vendor/infinity/config/BoardConfigReservedSize.mk

if left=$(grep -rn "vendor/lineage" --include=*.mk --include=*.bp .); then
  warn "still pointing to vendor/lineage, which InfinityX does not have:"
  echo "$left"
fi
say "Patches applied"

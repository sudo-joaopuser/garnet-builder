# Turns the crDroid device tree into a PixelOS one. Running it again does
# nothing.
say "Applying Trees Patches"
cd "$DEVICE"

if [ -f lineage_garnet.mk ]; then
  mv lineage_garnet.mk custom_garnet.mk
  echo "  lineage_garnet.mk is now custom_garnet.mk"
fi
swap AndroidProducts.mk lineage_garnet.mk custom_garnet.mk
swap custom_garnet.mk "PRODUCT_NAME := lineage_garnet" "PRODUCT_NAME := custom_garnet"
swap custom_garnet.mk vendor/lineage/config/common_full_phone.mk vendor/custom/config/common_full_phone.mk
if grep -q "^TARGET_SCREEN_WIDTH := 1080" custom_garnet.mk; then
  echo "  custom_garnet.mk: already done"
else
  sed -i '/vendor\/custom\/config\/common_full_phone.mk/a TARGET_SCREEN_WIDTH := 1080' custom_garnet.mk
  echo "  custom_garnet.mk: added TARGET_SCREEN_WIDTH"
fi
say "Patches applied"

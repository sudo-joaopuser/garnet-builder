#!/usr/bin/env bash
# The trees of garnet. They are the same for every ROM, except for what the ROM
# changes in roms/<ROM>/trees.sh.
. "$(dirname "$0")/lib.sh"
cd "$SOURCE"

VENDOR=https://github.com/crdroidandroid/proprietary_vendor_xiaomi_garnet.git
VENDOR_BRANCH=17.0
DOLBY_BRANCH=17-6.6
if [ -f "$TASK/roms/$ROM/trees.sh" ]; then
  . "$TASK/roms/$ROM/trees.sh"
fi

# Device and vendor: crDroid 17.0 (blobs of kernel 6.6)
tree device/xiaomi/garnet https://github.com/crdroidandroid/android_device_xiaomi_garnet.git 17.0
tree vendor/xiaomi/garnet "$VENDOR" "$VENDOR_BRANCH"

# Hardware
tree hardware/xiaomi https://github.com/LineageOS/android_hardware_xiaomi.git
tree hardware/dolby https://github.com/sudo-joaopuser/android_hardware_dolby.git "$DOLBY_BRANCH"

# MIUI Camera
tree vendor/xiaomi/garnet-miuicamera https://gitlab.com/sudo-joaopuser/proprietary_vendor_xiaomi_garnet-miuicamera.git
tree device/xiaomi/garnet-miuicamera https://github.com/sudo-joaopuser/android_device_xiaomi_garnet-miuicamera.git seventeen-6.6

# Kernel 6.6
tree kernel/xiaomi/sm7435 https://github.com/sudo-joaopuser/android_xiaomi_kernel_garnet 17.0
tree kernel/xiaomi/sm7435-devicetrees https://github.com/crdroidandroid/android_kernel_xiaomi_garnet-devicetrees.git 17.0
tree kernel/xiaomi/sm7435-modules https://github.com/sudo-joaopuser/sm7435-modules-6.6.git 17.0

say "All the trees are in place"

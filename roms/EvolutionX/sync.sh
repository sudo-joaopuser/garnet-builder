# From the README of https://github.com/Evolution-X/manifest (branch cnb, Android 17)
repo init -u https://github.com/Evolution-X/manifest -b cnb --git-lfs
repo sync -c -j"$(nproc --all)" --force-sync --no-clone-bundle --no-tags

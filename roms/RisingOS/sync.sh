# From the README of https://github.com/RisingOS-Revived/android (branch seventeen)
repo init -u https://github.com/RisingOS-Revived/android -b seventeen --git-lfs
repo sync -c --no-clone-bundle --optimized-fetch --prune --force-sync -j"$(nproc --all)"

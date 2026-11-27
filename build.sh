export DISTRIBUTION=AppImage
export EXTRA_PLATFORM_PLUGINS="libqwayland.so"
export QMAKE=/usr/bin/qmake6
export NO_STRIP=1

sudo pacman -Syu --needed \
  base-devel cmake ninja file \
  libxkbcommon libxkbcommon-x11 fuse2 xcb-util-cursor \
  libcups glib2 libproxy \
  qt6-base qt6-tools qt6-wayland qt6-declarative qt6-5compat

rm -rf build
cmake -S . -B build \
    -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DAPP_DISTRIBUTION=$DISTRIBUTION \
    -DQMAKE=$QMAKE
cmake --build build --target appimage --parallel
sudo cmake --install build

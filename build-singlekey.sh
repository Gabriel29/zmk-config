#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

nordic_toolchain=/opt/nordic/ncs/toolchains/fa36dcc52a
nordic_bin="$nordic_toolchain/bin"
zephyr_base="$PWD/.zmk/zephyr"
compiler_prefix="$nordic_toolchain/opt/zephyr-sdk/gnu/arm-zephyr-eabi/bin/arm-zephyr-eabi-"

exec env -u ZEPHYR_SDK_INSTALL_DIR \
  PATH="$nordic_bin:$PATH" \
  CCACHE_DISABLE=1 \
  ZEPHYR_BASE="$zephyr_base" \
  ZEPHYR_TOOLCHAIN_VARIANT=cross-compile \
  CROSS_COMPILE="$compiler_prefix" \
  "$nordic_bin/west" build --no-sysbuild -p always -s .zmk/zmk/app -d build/singlekey \
  -b nrf52840dk_nrf52840 -- \
  -DSHIELD=singlekey \
  "-DBOARD_ROOT=$PWD" \
  "-DZephyr_DIR=$zephyr_base/share/zephyr-package/cmake"

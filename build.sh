#!/bin/sh
set -e

. .venv/bin/activate

CMAKE_ARGS="-DZMK_CONFIG=$HOME/src/zmk-config/config"
WEST_OPTS="build -s zmk/app -b xiao_ble//zmk --pristine"
SNIPPETS="-S zmk-usb-logging"
export ZEPHYR_TOOLCHAIN_VARIANT=zephyr

west ${WEST_OPTS} -d build/dongle ${SNIPPETS} -- \
  "${CMAKE_ARGS}" -DZMK_EXTRA_MODULES=/home/cody/src/zmk-config/prospector-zmk-module \
  -DSHIELD="cygnus_dongle prospector_adapter"

west ${WEST_OPTS} -d build/left -- \
  "${CMAKE_ARGS}" \
  -DSHIELD=cygnus_left

west ${WEST_OPTS} -d build/right -- \
  "${CMAKE_ARGS}" \
  -DSHIELD=cygnus_right

cp build/dongle/zephyr/zmk.uf2 cygnus_dongle.uf2
cp build/left/zephyr/zmk.uf2 cygnus_left.uf2
cp build/right/zephyr/zmk.uf2 cygnus_right.uf2

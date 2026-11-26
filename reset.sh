#!/bin/sh
set -e

. .venv/bin/activate
export ZEPHYR_TOOLCHAIN_VARIANT=zephyr

west build -s zmk/app -d build/reset -b xiao_ble//zmk --pristine -- \
  -DZMK_CONFIG=/home/cody/src/zmk-config/config \
  -DSHIELD="settings_reset"

cp build/reset/zephyr/zmk.uf2 reset.uf2

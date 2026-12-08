# Copyright (c) 2025 Nordic Semiconductor ASA
# SPDX-License-Identifier: Apache-2.0

if(CONFIG_SOC_NRF54LM20A_CPUAPP OR CONFIG_SOC_NRF54LM20B_CPUAPP)
  board_runner_args(jlink "--device=nRF54LM20A_M33" "--speed=4000")
  # PoC: flash over USB. The application restarts into the firmware loader on an MCUmgr reset
  # with boot mode set, and the loader (USB PID 0x910B) takes the new application.
  board_runner_args(nrfutil-mcumgr
    "--usb-vid=0x2fe3"
    "--usb-pid=0x0004"
    "--bl-usb-pid=0x910B"
    "--vcom=0"
    "--baudrate=115200"
    "--mtu=512"
    "--enter-bootloader=mcumgr-reset")
elseif(CONFIG_SOC_NRF54LM20A_CPUFLPR OR CONFIG_SOC_NRF54LM20B_CPUFLPR)
  board_runner_args(jlink "--device=nRF54LM20A_RV32" "--speed=4000")
endif()

if(CONFIG_TFM_FLASH_MERGED_BINARY)
  set_property(TARGET runners_yaml_props_target PROPERTY hex_file tfm_merged.hex)
endif()

include(${ZEPHYR_BASE}/boards/common/nrfutil.board.cmake)
include(${ZEPHYR_BASE}/boards/common/jlink.board.cmake)
include(${ZEPHYR_NRF_MODULE_DIR}/boards/nordic/common/nrfutil-mcumgr.board.cmake)
# USB is the default; `-r nrfutil` uses the DK's J-Link, which the first flash needs
board_set_flasher(nrfutil-mcumgr)

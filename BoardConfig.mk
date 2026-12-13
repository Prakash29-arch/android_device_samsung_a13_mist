#
# SPDX-FileCopyrightText: 2026 Langsdorff
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/samsung/a13

# Inherit from the common tree
include device/samsung/s5e3830-common/BoardConfigCommon.mk

# Sboot only takes a v2 boot image; os_version/patch must stay equal to stock for KeyMint
BOARD_BOOT_HEADER_VERSION := 2
BOARD_KERNEL_BASE := 0x10000000
BOARD_KERNEL_CMDLINE := androidboot.hardware=s5e3830 loop.max_part=7
BOARD_MKBOOTIMG_ARGS := --header_version 2 \
    --kernel_offset 0x00008000 --ramdisk_offset 0x01000000 \
    --tags_offset 0x00000100 --dtb_offset 0x00000000 \
    --board SRPUK09B014 \
    --os_version 14.0.0 --os_patch_level 2026-02



# Kernel
TARGET_KERNEL_CONFIG := a13noavb_defconfig
TARGET_KERNEL_SOURCE := kernel/samsung/a13

# No vendor_boot or vendor_dlkm, first stage init loads every module from the boot ramdisk
BOOT_KERNEL_MODULES := $(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD)


TARGET_OTA_ASSERT_DEVICE := a13,a14
TARGET_RELEASETOOLS_EXTENSIONS := $(DEVICE_PATH)/releasetools

BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# VINTF
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += $(DEVICE_PATH)/configs/vintf/framework_compatibility_matrix.xml

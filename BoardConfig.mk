#
# SPDX-FileCopyrightText: 2026 Langsdorff
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/samsung/a13

# Inherit from the common tree
include device/samsung/s5e3830-common/BoardConfigCommon.mk

# Proprietary vendor configuration
include vendor/samsung/a13/BoardConfigVendor.mk

# Sboot only takes a v2 boot image; os_version/patch must stay equal to stock for KeyMint
BOARD_BOOT_HEADER_VERSION := 2
BOARD_KERNEL_BASE := 0x10000000
BOARD_KERNEL_CMDLINE := androidboot.hardware=s5e3830 loop.max_part=7
BOARD_MKBOOTIMG_ARGS := --header_version 2 \
    --kernel_offset 0x00008000 --ramdisk_offset 0x01000000 \
    --tags_offset 0x00000100 --dtb_offset 0x00000000 \
    --board SRPUK09B014 \
    --os_version 14.0.0 --os_patch_level 2026-02
BOARD_BOOTIMAGE_PARTITION_SIZE := 46137344

# Only built because the ota package needs one, it has no modules since they do not fit with lz4
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 55574528
# sboot verifies the recovery footer like stock, vbmeta flags 3 skip the key check
BOARD_AVB_RECOVERY_ALGORITHM := SHA256_RSA4096
BOARD_AVB_RECOVERY_ROLLBACK_INDEX := 1

BOARD_DTB_CFG := $(DEVICE_PATH)/dts/s5e3830.cfg
BOARD_DTBO_CFG := $(DEVICE_PATH)/dts/a13.cfg

# Kernel
TARGET_KERNEL_CONFIG := a13noavb_defconfig
TARGET_KERNEL_SOURCE := kernel/samsung/a13

# No vendor_boot or vendor_dlkm, first stage init loads every module from the boot ramdisk
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/modules.load))
BOOT_KERNEL_MODULES := $(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD)

# Recovery is a self-contained boot v2 image: nothing is loaded from the boot ramdisk,
# so it needs its own trimmed module set (camera, GPU, audio, modem, Wi-Fi, HID dropped).
# vendor/lineage kernel.mk takes bare module names in RECOVERY_KERNEL_MODULES (same as
# BOOT_KERNEL_MODULES) and the load order in BOARD_RECOVERY_KERNEL_MODULES_LOAD.
BOARD_RECOVERY_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/modules.load.recovery))
RECOVERY_KERNEL_MODULES := $(BOARD_RECOVERY_KERNEL_MODULES_LOAD)

BOARD_SUPER_PARTITION_SIZE := 6308233216
BOARD_GROUP_BASIC_SIZE := 6304038912
BOARD_GROUP_BASIC_PARTITION_LIST := system vendor product odm
TARGET_COPY_OUT_SYSTEM_DLKM := system/system_dlkm
TARGET_COPY_OUT_VENDOR_DLKM := vendor/vendor_dlkm

TARGET_OTA_ASSERT_DEVICE := a13
TARGET_RELEASETOOLS_EXTENSIONS := $(DEVICE_PATH)/releasetools

TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

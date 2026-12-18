#
# SPDX-FileCopyrightText: 2026 Langsdorff
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/samsung/a13

# Inherit from the common tree
include device/samsung/s5e3830-common/BoardConfigCommon.mk

# Boot image
# Sboot only takes a v2 boot image; os_version/patch must stay equal to stock for KeyMint
BOARD_BOOT_HEADER_VERSION := 2
BOARD_KERNEL_BASE := 0x10000000
BOARD_KERNEL_CMDLINE := androidboot.hardware=s5e3830 loop.max_part=7
BOARD_MKBOOTIMG_ARGS := --header_version 2 \
    --kernel_offset 0x00008000 --ramdisk_offset 0x01000000 \
    --tags_offset 0x00000100 --dtb_offset 0x00000000 \
    --board SRPUK09B014 \
    --os_version 14.0.0 --os_patch_level 2026-02

# DTB / DTBO
BOARD_DTB_CFG := $(DEVICE_PATH)/configs/kernel/dts/s5e3830.cfg
BOARD_DTBO_CFG := $(DEVICE_PATH)/configs/kernel/dts/a13.cfg

# Dynamic partitions
BOARD_SUPER_PARTITION_SIZE := 6308233216
BOARD_GROUP_BASIC_SIZE := 6304038912
BOARD_GROUP_BASIC_PARTITION_LIST := \
    system \
    vendor \
    product \
    odm

# Filesystem
TARGET_COPY_OUT_SYSTEM_DLKM := system/system_dlkm
TARGET_COPY_OUT_VENDOR_DLKM := vendor/vendor_dlkm

# Kernel
TARGET_KERNEL_CONFIG := a13noavb_defconfig
TARGET_KERNEL_SOURCE := kernel/samsung/a13

# No vendor_boot or vendor_dlkm, first stage init loads every module from the boot ramdisk
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/configs/kernel/modules/modules.load))
BOOT_KERNEL_MODULES := $(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD)

# Recovery loads the smaller module list from modules.load.recovery, same order as in modules.load
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/configs/kernel/modules/modules.load.recovery))
RECOVERY_KERNEL_MODULES := $(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD)

# Partitions
BOARD_BOOTIMAGE_PARTITION_SIZE := 46137344
# Only built because the ota package needs one, xz fits alongside the kernel
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 55574528
BOARD_RAMDISK_USE_LZ4 := false
BOARD_RAMDISK_USE_XZ := true

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/configs/init/fstab/fstab.s5e3830

# Releasetools
TARGET_OTA_ASSERT_DEVICE := a13,a14
TARGET_RELEASETOOLS_EXTENSIONS := $(DEVICE_PATH)/releasetools

# SELinux
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# Verified boot
# sboot verifies the recovery footer like stock, vbmeta flags 3 skip the key check
BOARD_AVB_RECOVERY_ALGORITHM := SHA256_RSA4096
BOARD_AVB_RECOVERY_ROLLBACK_INDEX := 1

# VINTF
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += $(DEVICE_PATH)/configs/vintf/framework_compatibility_matrix.xml

#
# SPDX-FileCopyrightText: 2026 Langsdorff
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/samsung/a13

# Inherit from the common tree
$(call inherit-product, device/samsung/s5e3830-common/common.mk)
$(call inherit-product, device/samsung/s5e3830-common/products/legacy_boot.mk)
$(call inherit-product, device/samsung/s5e3830-common/products/radio_hal.mk)

PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)

# NFC
PRODUCT_PACKAGES += \
    android.hardware.nfc-service.nxp \
    libpn557_fw

PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)/nfc/nxp

PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/nfc/com.nxp.mifare.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/com.nxp.mifare.xml \
    vendor/samsung/a13/proprietary/vendor/etc/nfc/libnfc-nxp_RF.conf:$(TARGET_COPY_OUT_VENDOR)/libnfc-nxp_RF.conf

# Overlays
PRODUCT_PACKAGES += \
    FrameworkResOverlayA13

# Touch, grip and sensorhub firmware, requested before /vendor is mounted
PRODUCT_COPY_FILES += \
    $(foreach f,abov/a96t396_a13_main.bin sensorhub/shub_nacho_a13.bin tsp_himax/hx83112f_a13.bin tsp_novatek/nt36672_a13_csot.bin tsp_novatek/nt36672_a13_csot_mp.bin tsp_novatek/nt36672_a13_tianma.bin tsp_novatek/nt36672_a13_tianma_mp.bin tsp_ovt/td4375_a13_boe.bin,\
        vendor/samsung/a13/proprietary/vendor/firmware/$(f):$(TARGET_COPY_OUT_RAMDISK)/lib/firmware/$(f) \
        vendor/samsung/a13/proprietary/vendor/firmware/$(f):$(TARGET_COPY_OUT_RECOVERY)/root/lib/firmware/$(f))

# Call the proprietary setup
$(call inherit-product, vendor/samsung/a13/a13-vendor.mk)

# Device identifier
PRODUCT_NAME := lineage_a13
PRODUCT_DEVICE := a13
PRODUCT_SYSTEM_DEVICE := a13

# Galaxy A13 4G (SM-A135F) identity, names as on the stock firmware
PRODUCT_MODEL := SM-A135F
PRODUCT_SYSTEM_MODEL := SM-A135F

PRODUCT_SYSTEM_NAME := a13nsxx
PRODUCT_SYSTEM_EXT_NAME := a13nsxx
PRODUCT_PRODUCT_NAME := a13nsxx
PRODUCT_VENDOR_NAME := a13nsxx
PRODUCT_ODM_NAME := a13nsxx

PRODUCT_BUILD_PROP_OVERRIDES += \
<<<<<<< HEAD
    BuildDesc="a13nsxx-user 17 CP2A.260605.016 A135FXXSEEZB2 release-keys" \
    BuildFingerprint=samsung/a13nsxx/a13:17/CP2A.260605.016/A135FXXSEEZB2:user/release-keys

# MistOS About phone specs (ro.mist.*), set from init because make cannot carry spaces in values
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/init/init.mist_props.rc:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/init/init.mist_props.rc
=======
    BuildDesc="a14nsxx-user 15 AP3A.240905.015.A2 A145FXXSGDZK1 release-keys" \
    BuildFingerprint=samsung/a14nsxx/a14:15/AP3A.240905.015.A2/A145FXXSGDZK1:user/release-keys \
    DeviceProduct=a14nsxx \
    SystemName=a14nsxx
>>>>>>> 1d5400208d2f7ffe9676c64cb5295da4143c64e8

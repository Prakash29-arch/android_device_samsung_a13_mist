
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, device/samsung/a13/device.mk)
$(call inherit-product, device/samsung/s5e3830-common/custom_common.mk)


# Galaxy A13 4G (SM-A135F) identity

PRODUCT_BRAND := samsung
PRODUCT_DEVICE := a13
PRODUCT_MANUFACTURER := samsung
PRODUCT_MODEL := SM-A135F
PRODUCT_NAME := a13nsxx

PRODUCT_SYSTEM_BRAND := samsung
PRODUCT_SYSTEM_DEVICE := a13
PRODUCT_SYSTEM_MANUFACTURER := samsung
PRODUCT_SYSTEM_MODEL := SM-A135F
PRODUCT_SYSTEM_NAME := a13nsxx

PRODUCT_SYSTEM_EXT_NAME := a13nsxx
PRODUCT_PRODUCT_NAME := a13nsxx
PRODUCT_VENDOR_NAME := a13nsxx

PRODUCT_GMS_CLIENTID_BASE := android-samsung-ss

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="a13nsxx-user 17 CP2A.260605.016 A135FXXSEEZB2 release-keys" \
    BuildFingerprint=samsung/a13nsxx/a13:14/UP1A.231005.007/A135FXXSEEZB2:user/release-keys \
    DeviceProduct=a13nsxx
    SystemBrand=samsung \
    SystemDevice=a13 \
    SystemManufacturer=samsung \
    SystemModel="SM-A135F" \
    SystemName=a13nsxx \
    VendorName=a13nsxx \
    ProductName=a13nsxx \
    SystemExtName=a13nsxx


# Disable window blurs by default to avoid SystemUI/BlurChoreographer stalls on a13
PRODUCT_SYSTEM_EXT_PROPERTIES += \
    disable_window_blurs=1

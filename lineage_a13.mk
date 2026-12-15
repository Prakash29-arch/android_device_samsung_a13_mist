#
# SPDX-FileCopyrightText: 2026 Langsdorff
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, device/samsung/a13/device.mk)
$(call inherit-product, device/samsung/s5e3830-common/custom_common.mk)

# lunch / breakfast target stays "a13" (lineage_a13), names below are what the system displays
PRODUCT_NAME := lineage_a13
PRODUCT_DEVICE := a13
PRODUCT_SYSTEM_DEVICE := a13

# Galaxy A13 4G (SM-A135F) identity
PRODUCT_MODEL := SM-A135F
PRODUCT_BRAND := samsung
PRODUCT_MANUFACTURER := samsung

PRODUCT_SYSTEM_NAME := a13nsxx
PRODUCT_SYSTEM_BRAND := samsung
PRODUCT_SYSTEM_MANUFACTURER := samsung
PRODUCT_SYSTEM_MODEL := SM-A135F

PRODUCT_SYSTEM_EXT_NAME := a13nsxx
PRODUCT_PRODUCT_NAME := a13nsxx
PRODUCT_VENDOR_NAME := a13nsxx
PRODUCT_ODM_NAME := a13nsxx

PRODUCT_GMS_CLIENTID_BASE := android-samsung-ss

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="a13nsxx-user 17 CP2A.260605.016 A135FXXSEEZB2 release-keys" \
    BuildFingerprint=samsung/a13nsxx/a13:17/CP2A.260605.016/A135FXXSEEZB2:user/release-keys

# Disable window blurs by default to avoid SystemUI/BlurChoreographer stalls on a13
PRODUCT_SYSTEM_EXT_PROPERTIES += \
    disable_window_blurs=1

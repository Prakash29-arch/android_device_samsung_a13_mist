#
# SPDX-FileCopyrightText: 2026 Langsdorff
# SPDX-License-Identifier: Apache-2.0
#


PRODUCT_NAME := lineage_a13
PRODUCT_DEVICE := a13
PRODUCT_SYSTEM_DEVICE := a13

# The A13 port keeps the A14 identity
PRODUCT_MODEL := SM-A145F
PRODUCT_SYSTEM_NAME := a14nsxx
PRODUCT_SYSTEM_MODEL := SM-A145F

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="a14nsxx-user 15 AP3A.240905.015.A2 A145FXXSEDZF2 release-keys" \
    BuildFingerprint=samsung/a14nsxx/a14:15/AP3A.240905.015.A2/A145FXXSEDZF2:user/release-keys \
    DeviceProduct=a14nsxx \
    SystemName=a14nsxx

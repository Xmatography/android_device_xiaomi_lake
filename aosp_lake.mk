#
# Copyright (C) 2025-2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#
# Generic AOSP target for pure AOSP and AOSP-based ROMs (PixelOS, EvolutionX, DerpFest, etc.).
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from lake device configuration
$(call inherit-product, device/xiaomi/lake/device.mk)

# Inherit common AOSP / Pixel custom ROM config if present
$(call inherit-product-if-exists, vendor/aosp/config/common_full_phone.mk)

# Device identifiers
PRODUCT_DEVICE := lake
PRODUCT_NAME := aosp_lake
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := Redmi 14C
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    DeviceName=lake \
    BuildDesc="lake_id-user 14 SP1A.210812.016 V816.0.4.0.UGTIDXM release-keys" \
    BuildFingerprint=Redmi/lake_id/lake:14/SP1A.210812.016/V816.0.4.0.UGTIDXM:user/release-keys

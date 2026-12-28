#
# Copyright (C) 2025-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#
# Compatible with LineageOS, crDroid, RisingOS, Matrixx, and other Lineage-based AOSP ROMs.
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from lake device configuration
$(call inherit-product, device/xiaomi/lake/device.mk)

# Inherit common LineageOS / crDroid stuff when present
$(call inherit-product-if-exists, vendor/lineage/config/common_full_phone.mk)

# Boot animation resolution
TARGET_BOOT_ANIMATION_RES := 720

# Device identifiers
PRODUCT_DEVICE := lake
PRODUCT_NAME := lineage_lake
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := Redmi 14C
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    DeviceName=lake \
    BuildDesc="lake_id-user 14 SP1A.210812.016 V816.0.4.0.UGTIDXM release-keys" \
    BuildFingerprint=Redmi/lake_id/lake:14/SP1A.210812.016/V816.0.4.0.UGTIDXM:user/release-keys

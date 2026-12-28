#
# Copyright (C) 2025-2026 The Android Open Source Project
# Copyright (C) 2025-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/aosp_lake.mk \
    $(LOCAL_DIR)/lineage_lake.mk

COMMON_LUNCH_CHOICES := \
    aosp_lake-user \
    aosp_lake-userdebug \
    aosp_lake-eng \
    lineage_lake-user \
    lineage_lake-userdebug \
    lineage_lake-eng

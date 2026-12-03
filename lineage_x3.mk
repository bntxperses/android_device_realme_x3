#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit framework configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit device configuration
$(call inherit-product, device/realme/x3/device.mk)
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Lunaris flags
WITH_GMS := true
WITH_BCR := true
USE_REALITY_ENGINE := true
$(call soong_config_set,surfaceflinger,frame_rate_category_high,120)
$(call soong_config_set,surfaceflinger,frame_rate_category_min,60)
TARGET_BOOT_ANIMATION_RES := 1080

# Device identifier
PRODUCT_NAME := lineage_x3
PRODUCT_DEVICE := x3
PRODUCT_BRAND := realme
PRODUCT_MODEL := Realme X3 / SuperZoom
PRODUCT_MANUFACTURER := realme
PRODUCT_GMS_CLIENTID_BASE := android-oppo

# Build info
PRODUCT_BUILD_PROP_OVERRIDES += \
        BuildDesc="qssi-user 12 SKQ1.211113.001 1658765450117 release-keys" \
        BuildFingerprint=realme/RMX2085/RMX2085L1:12/SKQ1.210216.001/Q.202209152050:user/release-keys

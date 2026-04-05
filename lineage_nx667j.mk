#
# Copyright (C) 2021-2022 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from the device configuration.
$(call inherit-product, device/nubia/nx667j/device.mk)

# Inherit from the Lineage configuration.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_BRAND := nubia
PRODUCT_DEVICE := nx667j
PRODUCT_MANUFACTURER := nubia
PRODUCT_MODEL := NX667J
PRODUCT_NAME := lineage_nx667j

PRODUCT_GMS_CLIENTID_BASE := android-zte

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="CN_P875N02-user 11 RKQ1.210503.001 20220216.180439 release-keys" \
    TARGET_DEVICE=P875N02 \
    TARGET_PRODUCT=CN_P875N02

# Set BUILD_FINGERPRINT variable to be picked up by both system and vendor build.prop
BUILD_FINGERPRINT := "nubia/CN_P875N02/P875N02:11/RKQ1.210503.001/20220216.180439:user/release-keys"

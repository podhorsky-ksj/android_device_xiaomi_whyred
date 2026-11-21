#
# Copyright (C) 2018-2019 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/product_launched_with_o_mr1.mk)

# Keep ADB root out of this ROM; kernel BakaSU support is independent.
TARGET_EXCLUDE_ADB_ROOT := true

# Inherit some common Lineage stuff
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit from whyred device
$(call inherit-product, $(LOCAL_PATH)/device.mk)

# Keep system-server dexpreopt artifacts while avoiding the oversized profile
# compilation that exceeds the host dex2oat watchdog on this legacy device.
PRODUCT_SYSTEM_SERVER_COMPILER_FILTER := verify

PRODUCT_BRAND := Xiaomi
PRODUCT_DEVICE := whyred
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_NAME := lineage_whyred
PRODUCT_MODEL := Redmi Note 5

# Feed LineageOS Updater from this device's GitHub Releases.
PRODUCT_SYSTEM_PROPERTIES += \
    lineage.updater.uri=https://api.github.com/repos/podhorsky-ksj/Rom_Releases/releases?per_page=100

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

TARGET_VENDOR_PRODUCT_NAME := whyred

BUILD_FINGERPRINT := xiaomi/whyred/whyred:9/PKQ1.180904.001/V12.0.3.0.PEICNXM:user/release-keys

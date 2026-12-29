#
# Copyright (C) 2022 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from spes/spesn device
$(call inherit-product, device/xiaomi/spes/device.mk)

# AxionOS Flags (define before inheriting vendor/lineage so defaults_common.mk picks them up)
TARGET_DISABLE_EPPE := true
TARGET_DISABLES_LIBPERF := false

# Bypass Charging (input_suspend node already chown/chmod in init.target.rc)
BYPASS_CHARGE_SUPPORTED := true

# High Brightness Mode (HBM) (node already chown/chmod in init.qcom.rc)
HBM_SUPPORTED := true
HBM_NODE := /sys/devices/platform/soc/soc:qcom,dsi-display-primary/hbm

# Doze
TARGET_NEEDS_DOZE_FIX := false
TARGET_DOZE_TAP_PULSE_SUPPORTED := true
TARGET_DOZE_DOUBLE_TAP_PULSE_SUPPORTED := true
TARGET_DOZE_PICKUP_PULSE_SUPPORTED := true
TARGET_DOZE_SIDE_FPS_PULSE_SUPPORTED := true

# AxionOS Debug (disabled by default; uncomment only for bootloop/SELinux debugging)
# PRODUCT_PRODUCT_PROPERTIES += \
#     persist.sys.ax_debug_enabled=1

# AxionOS Device Info (underscores become spaces in UI)
AXION_CAMERA_REAR_INFO := 50,8,2,2
AXION_CAMERA_FRONT_INFO := 13
AXION_MAINTAINER := Sehraan
AXION_PROCESSOR := Snapdragon_680

# Inherit common LineageOS/AxionOS stuff
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)
TARGET_SCREEN_HEIGHT := 2400
TARGET_SCREEN_WIDTH := 1080

# Product Specifics
PRODUCT_NAME := lineage_spes
PRODUCT_DEVICE := spes
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := Redmi Note 11
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# Fingerprint
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="spes_global-user 13 TKQ1.221114.001 V816.0.11.0.TGKMIXM release-keys" \
    BuildFingerprint=Redmi/spes_global/spes:13/TKQ1.221114.001/V816.0.11.0.TGKMIXM:user/release-keys

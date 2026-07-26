#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# AAPT
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# Display
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/display/display_settings.xml:$(TARGET_COPY_OUT_VENDOR)/etc/display_settings.xml \
    $(LOCAL_PATH)/configs/display/device_state_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/devicestate/device_state_configuration.xml \
    $(LOCAL_PATH)/configs/display/display_id_4630947115964872321.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630947115964872321.xml \
    $(LOCAL_PATH)/configs/display/display_id_4630946482288158082.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630946482288158082.xml \
    $(LOCAL_PATH)/configs/display/display_layout_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_layout_configuration.xml

# IDC
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/idc/fts_ts.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/fts_ts.idc \
    $(LOCAL_PATH)/configs/idc/fts_ts_secondary.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/fts_ts_secondary.idc

# Overlay
PRODUCT_PACKAGES += \
    Frameworks-ThorLite-Overlay \
    Settings-ThorLite-Overlay

$(call inherit-product, hardware/ayn/overlay/dualscreen/dualscreen.mk)

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Inherit from the common OEM chipset makefile.
$(call inherit-product, device/ayn/sxr2130p-common/common.mk)

# Inherit from the proprietary files makefile.
$(call inherit-product, vendor/ayn/thorlite/thorlite-vendor.mk)

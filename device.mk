#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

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

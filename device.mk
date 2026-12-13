#
#	This file is part of the OrangeFox Recovery Project
# 	Copyright (C) 2024-2026 The OrangeFox Recovery Project
#
#	OrangeFox is free software: you can redistribute it and/or modify
#	it under the terms of the GNU General Public License as published by
#	the Free Software Foundation, either version 3 of the License, or
#	any later version.
#
#	OrangeFox is distributed in the hope that it will be useful,
#	but WITHOUT ANY WARRANTY; without even the implied warranty of
#	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#	GNU General Public License for more details.
#
# 	This software is released under GPL version 3 or any later version.
#	See <http://www.gnu.org/licenses/>.
#
# 	Please maintain this if you use this script or any part of it
#

# include (not inherit-product) the common settings - works better with device-specific files
-include $(COMMON_PATH)/device-common.mk

TW_DEFAULT_LANGUAGE     := en
TW_USE_TOOLBOX          := true
TW_INCLUDE_NTFS_3G      := true
TW_INCLUDE_REPACKTOOLS  := true
TW_INCLUDE_LIBRESETPROP := true
TW_EXTRA_LANGUAGES      := true
TW_EXCLUDE_APEX         := true
TW_INCLUDE_FASTBOOTD    := true
TW_INCLUDE_ZSTD		:= true

# fastbootd needs a registered HAL service. The common tree ships a HIDL
# implementation library without a service to register it.
PRODUCT_PACKAGES := $(filter-out android.hardware.fastboot@1.1-impl-mock,$(PRODUCT_PACKAGES))
PRODUCT_PACKAGES += android.hardware.fastboot-service.example_recovery

# libmtp matches the default 18D1:D001 as an MTP device. Use the Android
# ADB-only PID for the initial recovery connection and for sideload.
PRODUCT_VENDOR_PROPERTIES += ro.recovery.usb.adb.pid=4EE7

# OEM otacert
PRODUCT_EXTRA_RECOVERY_KEYS += \
    vendor/recovery/security/miui

# Enable updating of APEXes
$(call inherit-product, $(SRC_TARGET_DIR)/product/updatable_apex.mk)

# Enable virtual A/B OTA
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/launch_with_vendor_ramdisk.mk)

# clear this, so that the device-specifc recovery/root/ folder is included automatically by the build system
# requires including, rather than inheriting the common settings
TARGET_RECOVERY_DEVICE_DIRS :=

# copy recovery/root/ from the common directory
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(COMMON_PATH)/twrp/recovery/root/,$(TARGET_COPY_OUT_RECOVERY)/root/)

# copy recovery/root/ from the device directory (if it exists)
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(DEVICE_PATH)/recovery/root/,$(TARGET_COPY_OUT_RECOVERY)/root/)

# some OrangeFox-specific settings
$(call inherit-product, $(DEVICE_PATH)/fox_ziyi.mk)
#
# WLAN related binaries may expect configuration to be elsewhere    
BOARD_RECOVERY_IMAGE_PREPARE += mkdir -p \
    "$(TARGET_RECOVERY_ROOT_OUT)/vendor/firmware/wlan/qca_cld/qca6750" \
    "$(TARGET_RECOVERY_ROOT_OUT)/odm/firmware/wlan/qca_cld/qca6750";
BOARD_ROOT_EXTRA_SYMLINKS += \
    /vendor/etc/wifi/qca6750/WCNSS_qcom_cfg.ini:/vendor/firmware/wlan/qca_cld/qca6750/WCNSS_qcom_cfg.ini \
    /vendor/etc/wifi/qca6750/WCNSS_qcom_cfg.ini:/odm/firmware/wlan/qca_cld/qca6750/WCNSS_qcom_cfg.ini

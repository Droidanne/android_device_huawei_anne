#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)
HW_MKBOOTIMG := $(COMMON_PATH)/tools/mkbootimg

# Preserve the Huawei P20 Lite boot image parameters exactly:
# - kernel only (no ramdisk or second stage)
# - original base, command line and load offsets from BoardConfig
# - legacy boot image header v0
INTERNAL_CUSTOM_BOOTIMAGE_ARGS := \
    --base $(BOARD_KERNEL_BASE) \
    --kernel $(INSTALLED_KERNEL_TARGET) \
    --cmdline "$(BOARD_KERNEL_CMDLINE)" \
    --header_version 0

$(INSTALLED_BOOTIMAGE_TARGET): $(HW_MKBOOTIMG) $(INTERNAL_BOOTIMAGE_FILES) $(BOOTIMAGE_EXTRA_DEPS) $(INSTALLED_KERNEL_TARGET)
	$(call pretty,"Target boot image: $@")
	$(hide) $(HW_MKBOOTIMG) $(INTERNAL_CUSTOM_BOOTIMAGE_ARGS) $(BOARD_MKBOOTIMG_ARGS) --output $@
	$(hide) $(call assert-max-image-size,$@,$(BOARD_BOOTIMAGE_PARTITION_SIZE))

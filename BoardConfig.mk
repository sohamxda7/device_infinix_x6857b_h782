#
# BoardConfig.mk - Infinix Note 50X 5G+ (X6857, X6857B / codename x6857b_h782) - DEVICE part
# OrangeFox recovery device tree - branch fox_14.1 (nebrassy twrp-14 manifest, Android 14 build base)
#
# Platform, arch, vendor_boot layout, safety asserts, SELinux, the recovery-root post-processing, the four partition sizes, the fstab,
# theme, brightness and the input blacklist are in device/infinix/mt6878-common/BoardConfigCommon.mk (values proven equal on both
# analysed phones). This file holds only what is a property of THIS phone.
# Every value below comes from the 50X dump (props.txt, wm.txt, partition_sizes.txt, odm_dlkm_modules.tar), firmware 160SP03. Source line numbers quoted
# in older comments refer to the TWRP tree and may be stale for fox_14.1.
#

DEVICE_PATH := device/infinix/x6857b_h782
COMMON_PATH := device/infinix/mt6878-common

# Both dirs' recovery/root are copied, common first, the device last (build/make core/Makefile:2550-2554, :2752-2753):
# a device file of the same path replaces the common one. tools/make_image.sh checks the common safety files byte for byte.
TARGET_RECOVERY_DEVICE_DIRS := $(COMMON_PATH) $(DEVICE_PATH)

# Layer 2 of the safety design: the guarded device vendorsetup.sh exports FOX_DEVICE_ENV. If the guard skipped it
# (FOX_BUILD_DEVICE not exported before envsetup) OF_SCREEN_H / FOX_TARGET_DEVICES would be missing: stop instead.
ifneq ($(FOX_DEVICE_ENV),x6857b_h782)
$(error FOX_DEVICE_ENV is '$(FOX_DEVICE_ENV)', expected x6857b_h782: export FOX_BUILD_DEVICE=x6857b_h782 BEFORE sourcing build/envsetup.sh (tools/build.sh does this))
endif

# Firmware identity: equals the phone's firmware X6857B-16.3.0.160SP03 (the phone's build properties). The PREPARE step of the common file writes
# them into the built prop.default; tools/build.sh compares them with SPL / ANDROID_RELEASE of device.conf.
OFOX_SPL             := 2026-10-05
OFOX_ANDROID_RELEASE := 16

include $(COMMON_PATH)/BoardConfigCommon.mk

# Partition size (bytes), verified against the device GPT (50X dump). The other four sizes are in the common file.
BOARD_SUPER_PARTITION_SIZE             := 12414455808

# ------------------------------------------------------------------------------
# Recovery / OrangeFox (fox_14.1): screen density (device); fstab, theme, brightness, input blacklist are common.
# ------------------------------------------------------------------------------
TARGET_SCREEN_DENSITY                  := 280

# ---- Touch kernel modules ----
# The 50X touch IC is NOT FocalTech: the input node is omnivision_tcm on spi3 and lsmod shows omnivision_td4160 -> adaptive_ts (dump: input_devices.txt,
# dmesg_touch_lcm.txt, lsmod.txt). The .ko live in odm_dlkm, which TWRP's module loader never searches (kernel_module_loader.cpp searches only /lib/modules,
# /vendor/lib/modules* and /vendor_dlkm/lib/modules), so they are shipped into the recovery fragment's /lib/modules
# (recovery/root/lib/modules/{adaptive-ts.ko,omnivision_td4160.ko}).
#   * TW_LOAD_VENDOR_MODULES is the master gate (partitionmanager.cpp:82 and :499 #ifdef) and a space-separated .ko list (kernel_module_loader.cpp:6).
#     PER DEVICE: listing a module that is not shipped makes the loader chase it through /vendor. TW_LOAD_VENDOR_BOOT_MODULES is common.
# modules.dep = the stock fragment-0 modules.dep of THIS phone's vendor_boot (245 lines) + 2 lines (adaptive-ts.ko: and omnivision_td4160.ko: adaptive-ts.ko).
# adaptive-ts' own deps (tnek, transsion_tranlog, opsMediator, mtk_disp_notify) are loaded by first_stage_init (modules.load.recovery), as on the 50s.
# adaptive-ts.ko = the stock 50X odm_dlkm module (sha 35f2abd0...1547, equal to the 50s stock) with the same one byte changed (see README).
# UNPROVEN: omnivision_td4160.ko has no bootmode string (strings check), but it requests romboot.img / hdl firmware via request_firmware; where that
# firmware is read from in recovery is open (README, touch firmware question).
TW_LOAD_VENDOR_MODULES                 := "adaptive-ts.ko omnivision_td4160.ko"

# Not set here, deliberately: BOARD_RECOVERY_IMAGE_PREPARE (common; a second definition would drop the safety seds)
# and BOARD_SEPOLICY_DIRS (common only: permissive.te lives in the common repo).

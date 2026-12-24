#!/bin/bash
# vendorsetup.sh (DEVICE) - Infinix Note 50X 5G+ (x6857b_h782) - OrangeFox fox_14.1
# ---------------------------------------------------------------------------
# build/envsetup.sh sources every vendorsetup.sh under device/ in the caller's shell. This file holds the values that are
# per device and are read from the ENVIRONMENT (OrangeFox reads FOX_*/OF_* from the environment, wiki dev/building), so it is
# GUARDED by FOX_BUILD_DEVICE (the OrangeFox-standard variable; tools/build.sh exports it). The guard SKIPS silently, so the device
# BoardConfig.mk stops the build with an error when the sentinel FOX_DEVICE_ENV below is missing (layer 2 of the safety design):
# a skipped file can never produce an image with another device's (or no) screen size / zip-assert names.
# Hand build: export FOX_BUILD_DEVICE=x6857b_h782 BEFORE `source build/envsetup.sh` (README). The safety exports/unsets are in
# ../mt6878-common/vendorsetup.sh (no guard, always sourced).
# ---------------------------------------------------------------------------
[ "${FOX_BUILD_DEVICE:-}" = x6857b_h782 ] || return 0

# Device-independent options (nano, app manager, maintainer, time zone, build user/host ...): one file for the whole family.
. "$(dirname "${BASH_SOURCE[0]}")/../mt6878-common/fox_options.sh" || return 1

# Original OrangeFox option. The panel is 720x1600 (wm size). OF_SCREEN_H is in the theme's 1080-wide logical units: 1600*1080/720 = 2400 (the same formula
# gives 2436 on the 50s). INFERRED, to be confirmed by a first-boot screenshot (cosmetic, no write risk). Unset, the 1080x1920 theme is stretched
# vertically and the last rows of the Advanced list sit under the nav bar. Read at orangefox.mk:234,
# data.cpp:807-813. OF_STATUS_H / indents / HIDE_NOTCH stay default.
export OF_SCREEN_H=2400

# Original OrangeFox zip-assert handling. orangefox.mk:310-316 -> -DFOX_TARGET_DEVICES; twrp.cpp:466 sets
# ro.twrp.target.devices; orangefox.cpp:80-140 temporarily sets ro.product.device to the matching name
# ONLY while a zip whose assert names it is installing, then restores it. Stock Android reports
# ro.product.device=Infinix-X6857B; this recovery reports x6857b_h782. Nothing in decrypt (vold/keystore)
# reads ro.product.device.
export FOX_TARGET_DEVICES="Infinix-X6857B,X6857B"

# Sentinel: BoardConfig.mk $(error)s unless this equals the codename.
export FOX_DEVICE_ENV=x6857b_h782

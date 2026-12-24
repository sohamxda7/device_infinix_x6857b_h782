# OrangeFox device tree for the Infinix Note 50X 5G+ (X6857, X6857B)

Unofficial OrangeFox `fox_14.1` recovery for the **Infinix Note 50X 5G+ (X6857 global, X6857B India)**, codename `x6857b_h782`. Use at your own risk.

| | |
|---|---|
| Device | Infinix Note 50X 5G+ |
| Models | X6857 (global, `Infinix-X6857`) and X6857B (India, `Infinix-X6857B`); one image, works on both |
| SoC | MediaTek MT6878 |
| Firmware | 16.3.0.160SP03 (Android 16) |
| Display | 720x1600 |
| Recovery | `vendor_boot` (header v4), Virtual A/B, one image for both slots |
| Common tree | [device_infinix_mt6878_common](https://github.com/sohamxda7/device_infinix_mt6878_common), commit pinned in `device.conf` |

## Layout

```
device/infinix/mt6878-common/      common tree (platform, patches, tools)
device/infinix/x6857b_h782/        this tree
├── BoardConfig.mk                 device config (screen, super size)
├── twrp_x6857b_h782.mk, AndroidProducts.mk, vendorsetup.sh
├── device.conf                    firmware, touch modules, stock base sha, common commit pin
├── MANIFEST                       exact ramdisk file list (build gate)
├── ATTESTATION                    phone-test record
├── PROVENANCE.txt                 origin and sha256 of every file
├── prebuilt/vendor_boot-160SP03.img   stock vendor_boot (X6857B-16.3.0.160SP03), the repack base and rollback image
└── recovery/root/                 touch modules + modules.dep, Trustonic (decryption), firmware
```

## Build

See the [common tree](https://github.com/sohamxda7/device_infinix_mt6878_common#build) with `CODENAME=x6857b_h782`:

```bash
bash device/infinix/mt6878-common/tools/build.sh x6857b_h782
```

Flash to the active slot only, on firmware 16.3.0.160SP03:

```bash
fastboot getvar current-slot        # a or b
fastboot flash vendor_boot_<slot> vendor_boot_ofox_x6857b_h782_160SP03.img
```

Rollback: flash `prebuilt/vendor_boot-160SP03.img` the same way.

## Working

- Boot, touch, display, vibration
- Data decryption (FBE, Trustonic)
- MTP, adb
- Backup / Restore (Data, Boot, Init Boot, Vendor Boot, Super) with digest check; restore Super only on the same firmware
- USB-OTG storage (exFAT; pick `usb_otg 1` in Select Storage)
- Wipe, Install Image (active slot)
- File manager, Terminal, nano, App Manager
- Reboot to System / Recovery / Bootloader, Power + Volume Up entry

## WIP

- Format Data (refused safely; use factory reset in Android)
- Zip install (untested), ADB sideload
- Other-slot writes (slot switch, flash to both slots, OTA/payload zips) are disabled by design; for a GSI use DSU or the stock recovery's fastbootd

File origins and hashes: `PROVENANCE.txt`.

## Credits

[OrangeFox](https://gitlab.com/OrangeFox), [TWRP](https://github.com/TeamWin), [hiddenruins/infinix-x6870-recovery](https://github.com/hiddenruins/infinix-x6870-recovery), AOSP.
License: GPL-3.0-or-later (`LICENSE`). Stock firmware files belong to their owners.

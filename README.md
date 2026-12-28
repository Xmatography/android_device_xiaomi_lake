# AOSP / LineageOS Device Tree for Xiaomi Redmi 14C / POCO C75 / Redmi A3 Pro (`lake` / `pond`)

Universal AOSP-compatible device tree for **Xiaomi Redmi 14C**, **POCO C75**, and **Redmi A3 Pro** (`mt6768`), designed to work with **LineageOS**, **crDroid**, **EvolutionX**, **PixelOS**, and other AOSP-based ROMs.

## Device Specifications

| Feature | Specification |
| :--- | :--- |
| **Codename** | `lake` (NFC) / `pond` (Non-NFC) |
| **SoC** | MediaTek Helio G81 Ultra (`mt6768`) |
| **CPU** | Octa-core (2x Cortex-A75 @ 2.0 GHz + 6x Cortex-A55 @ 1.8 GHz) |
| **GPU** | ARM Mali-G52 MC2 |
| **Display** | 6.88" HD+ IPS LCD, 720×1640, 320 dpi, up to 120Hz |
| **Battery** | 5160 mAh (18W fast charging) |
| **Fingerprint** | Side-mounted capacitive (`ro.hardware.fp.sideCap=true`) |
| **Connectivity** | MediaTek MT6631 Connsys (Gen4m Wi-Fi, BT 5.4, FM, GNSS), NXP SNxxx NFC (`lake` SKUs) |
| **TEE / Keymaster** | Microtrust Beanpod TEE, Keymaster 4.1, Gatekeeper 1.0 |
| **Partition Scheme** | Virtual A/B (compressed), Dynamic Partitions (`super`), EROFS + F2FS userdata |
| **Boot Header** | v4 (GKI `5.10.209-android12-9`, `boot` + `vendor_boot` + separated `dtbo`) |

## Stock Firmware Source

All prebuilts (`kernel`, `dtb.img`, `dtbo.img`, `vendor_ramdisk` modules), init scripts, `fstab.mt6768`, VINTF manifests, audio/media/Wi-Fi/NFC/sensor configs, permissions, and properties were extracted directly from stock firmware:

- **Version:** `V816.0.4.0.UGTIDXM` (HyperOS 1 Indonesia)
- **Android / Vendor:** Android 14 (`SP1A.210812.016`, VNDK 31, First API Level 34)
- **Security Patch:** `2024-11-01`
- **Kernel:** `5.10.209-android12-9-00016-g7c6bbcca33e1-ab12029497`

## Supported Multi-SKU Variants

| Hardware SKU (`ro.boot.product.hardware.sku`) | Device Codename | Model | Market Name | NFC |
| :--- | :--- | :--- | :--- | :--- |
| `c3na` | `pond` | `2409BRN2CA` | Redmi 14C | No |
| `c3ncn` | `pond` | `2409BRN2CC` | Redmi 14C | No |
| `c3nl` | `pond` | `2409BRN2CL` | Redmi 14C | No |
| `c3nn` | `lake` | `2409BRN2CY` | Redmi 14C | Yes (NXP SNxxx) |
| `c3npg` | `lake` | `2410FPCC5G` | POCO C75 | Yes (NXP SNxxx) |
| `c3yn` | `pond` | `2409BRN2CG` | Redmi A3 Pro | No |

## Repository Structure

- `AndroidProducts.mk` — Exposes both `lineage_lake` (LineageOS / crDroid / Lineage-based) and `aosp_lake` (pure AOSP / Pixel-based).
- `BoardConfig.mk` & `device.mk` — Partition layout, GKI 5.10 boot header v4 args, AVB 2.0, EROFS/F2FS, multi-SKU NFC manifest, and HAL packages.
- `prebuilts/` — Stock GKI `kernel`, `dtb.img`, `dtbo.img`, `vendor_ramdisk.modules.load*`, and 157 `vendor_ramdisk` `.ko` modules.
- `rootdir/` — Stock `fstab.mt6768`, `fstab.enableswap`, `ueventd.mt6768.rc`, `init.insmod.sh`, `chipinfo`, `init.recovery.mt6768.rc`, and all `init.*.rc` scripts (defined via Soong `Android.bp`).
- `configs/` — Extracted stock `audio/`, `media/`, `nfc/`, `permissions/`, `permissions_ext/`, `sensors/`, `vintf/`, `wifi/`, `linker.config.json`, and `public.libraries.txt`.
- `overlay/` — Static RRO overlays (`FrameworkOverlayLake`, `SystemUIOverlayLake`, `SettingsOverlayLake`, `CarrierConfigOverlayLake`).
- `sku/` — All 6 stock `build_<sku>.prop` files.
- `sepolicy/` — Vendor & private SELinux policy rules.
- `extract-files.py`, `setup-makefiles.py`, `proprietary-files.txt` — LineageOS/AOSP `extract-utils` scripts for generating `vendor/xiaomi/lake`.

## How to Use / Build

### 1. Clone Device Tree & Required MediaTek/Xiaomi Dependencies

Place this repository at `device/xiaomi/lake`, along with standard LineageOS hardware/sepolicy dependencies (also declared in `lineage.dependencies`):

```bash
git clone https://github.com/Xmatography/android_device_xiaomi_lake device/xiaomi/lake
git clone https://github.com/LineageOS/android_hardware_mediatek hardware/mediatek
git clone https://github.com/LineageOS/android_hardware_xiaomi hardware/xiaomi
git clone https://github.com/LineageOS/android_device_mediatek_sepolicy_vndr device/mediatek/sepolicy_vndr
```

### 2. Extract Proprietary Vendor Blobs

Extract `vendor/xiaomi/lake` from a stock `V816.0.4.0.UGTIDXM` dump (or connected device via ADB):

```bash
cd device/xiaomi/lake
./extract-files.py /path/to/stock_dump
```

### 3. Build for Different AOSP-Based ROMs

#### LineageOS / crDroid / Lineage-based ROMs
```bash
source build/envsetup.sh
lunch lineage_lake-userdebug   # or: brunch lake
m bacon
```

#### Pure AOSP / PixelOS / EvolutionX / Other AOSP-based ROMs
```bash
source build/envsetup.sh
lunch aosp_lake-userdebug
m
```

> **Tip for custom ROMs (crDroid, EvolutionX, RisingOS, etc.):**
> - **crDroid** uses `lineage_lake.mk` directly (`brunch lake`).
> - For ROMs with their own product prefix (e.g., `evolution_lake.mk`, `derp_lake.mk`), copy `lineage_lake.mk` or `aosp_lake.mk`, update `PRODUCT_NAME` and the `vendor/<rom>/config/common_full_phone.mk` inherit line, and add it to `AndroidProducts.mk`.

## Notes

- SELinux is currently set to `androidboot.selinux=permissive` in `BoardConfig.mk` for initial bringup. Switch to enforcing after resolving all `auditd` denials on your target ROM.
- Prebuilt kernel (`TARGET_FORCE_PREBUILT_KERNEL ?= true`) is enabled by default using the stock GKI 5.10.209 kernel from `V816.0.4.0.UGTIDXM`. To compile from kernel source instead, pass `TARGET_FORCE_PREBUILT_KERNEL=false` and place kernel source at `kernel/xiaomi/lake`.

# MistOS (Lineage based, Android 17) device tree for Samsung Galaxy A13 4G (SM-A135F)

Thin device tree on top of [s5e3830-common](https://github.com/clangsdorff/android_device_samsung_s5e3830-common), where the shared local manifest (`local_manifests/s5e3830.xml`) lives. Build with `breakfast a13`.

- Device: Samsung Galaxy A13 4G (SM-A135F), Exynos 850 (s5e3830)
- Kernel: [langsdorffkernel-a13](https://github.com/clangsdorff/langsdorffkernel-a13)

**Credits**
- `exynos1280` ([proprietary_vendor_samsung_m33x](https://github.com/exynos1280/proprietary_vendor_samsung_m33x), Maja Błaszczak) for the 64-bit `libbauthserver` and `libbauthtzcommon` fingerprint blobs (`M336BXXSDGYJ2`)
- LineageOS (`samsungexynos850`) for `android_device_samsung_a21s-common` (radio HAL blob list and `libsec-ril-impl` fixup)

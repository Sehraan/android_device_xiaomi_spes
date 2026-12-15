# Published sources

All port commits use Sehraan Manzoor and the account-linked GitHub no-reply email. Upstream commits retain their original authors. The new branches contain the same compiled source trees as the successful OTA build. Only publication metadata and the local manifest changed after the build.

| Local path | Published branch | Source head before publication notes |
|---|---|---|
| device/xiaomi/spes | [GitHub](https://github.com/Sehraan/android_device_xiaomi_spes/tree/penguin-spes-android17) | 7ccc83e98c52166eb0028601ce40c12ed486b351 |
| device/xiaomi/sm6225-common | [GitHub](https://github.com/Sehraan/android_device_xiaomi_sm6225-common/tree/penguin-spes-android17) | e2f7383533ccce182b895119e6973c231f93d25e |
| device/xiaomi/sepolicy | [GitHub](https://github.com/Sehraan/android_device_xiaomi_sepolicy/tree/penguin-spes-android17) | db6b6c32e5c722899f2164215a6f424c377b1193 |
| hardware/xiaomi | [GitHub](https://github.com/Sehraan/android_hardware_xiaomi/tree/penguin-spes-android17) | 23239d0cfebad4d8e267d8222e7f1b869bf4f752 |
| vendor/xiaomi/spes | [GitHub](https://github.com/Sehraan/proprietary_vendor_xiaomi_spes/tree/penguin-spes-android17) | be0a4c698533376ff1dac67bee8f35f602ed58e2 |
| vendor/xiaomi/sm6225-common | [GitHub](https://github.com/Sehraan/proprietary_vendor_xiaomi_sm6225-common/tree/penguin-spes-android17) | 5f63f33590a958949f88e8847dcd11d7bc83cb6f |
| kernel/xiaomi/sm6225 | [GitHub](https://github.com/Sehraan/android_kernel_xiaomi_sm6225/tree/penguin-spes-android17) | ba5c210547ab3ea5662efd17ace933723b807641 |
| build/make | [GitHub](https://github.com/Sehraan/build_make/tree/penguin-spes-android17) | df5cb89944051f3cf14891d5f5aac559acd74317 |
| build/soong | [GitHub](https://github.com/Sehraan/build_soong/tree/penguin-spes-android17) | b13f68821db5eff6c3dfc3bb4225e6317415fbf8 |

The local manifest is committed as bringup/spes.xml in the device repository. It also includes the two host RBE source forks. The external rbe_auto helper supplies its own client binaries. Those binaries and credentials are excluded from publication.

The OTA remains signed with development test keys and has not been tested on hardware.

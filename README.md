# Device configuration for Huawei P20 Lite (anne, EMUI 9.1)

Thanks a Roger, Alex, Surdu, Giovanni, Sebastiano pour leur aide

Based on @AlexE device tree

![image](https://github.com/Iceows/android_device_huawei_anne/assets/88527662/866199ed-7564-45c7-a780-779d9bd80489)

| Basic              | Spec Sheet                                                     |
| ------------------ | -------------------------------------------------------------- |
| CPU                | Octa-core (4x2.36 GHz Cortex-A53 & 4x1.7 GHz Cortex-A53)       |
| CHIPSET            | Kirin 659 (16 nm)                                              |
| GPU                | Mali-T830 MP2                                                  |
| Memory             | RAM 4 Go/ROM 64 Go                                             |
| Shipped            | Android 8.0 (Oreo), upgradable to Android 9.0 (Pie), EMUI 9.0  |
| Storage            | 32GB 3GB RAM, 32GB 4GB RAM, 64GB 4GB RAM, 128GB 4GB RAM        |
| Battery            | 3000mAh                                                        |
| Dimensions         | 148.6 x 71.2 x 7.4 mm (5.85 x 2.80 x 0.29 in)                  |
| Display            | IPS 5.84 inches, 85.1 cm2 (~80.5% screen-to-body ratio)        |
| Rear Camera        | Dual 16MP + 2MP, f/2.2                                         |
| Front Camera       | Single 	16 MP, f/2.0, 28mm (wide), 1/2.8", 1.12µm             |

----------------

## Android 16 port

The `lineage-23.2` branch is the Android 16 QPR2 bring-up branch for `anne`.

- The stock EMUI 9.1 vendor blobs are retained and compatibility fixups are applied by `extract-files.py`.
- The device uses the Python extract utilities from LineageOS 22+.
- The ROM build consumes the separately built `Image.gz` at `prebuilt/Image.gz`.
- The device-specific boot-image recipe preserves the original Huawei base address, command line, load offsets, and legacy header v0. It does not add a ramdisk or second-stage image.

See `prebuilt/README.md` for the kernel artifact placement.

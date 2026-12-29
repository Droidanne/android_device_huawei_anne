# Prebuilt kernel input

The ROM build consumes the kernel image built by:

- Repository: `lasania32198/android_kernel_huawei_hi6250`
- Branch: `android16-kernel-port`
- Output: `Image.gz`

Copy the `Image.gz` artifact from the kernel build to this directory as:

```
device/huawei/anne/prebuilt/Image.gz
```

The device-specific boot image makefile packages this kernel with the original Huawei base address, command line, offsets, and header version 0. It deliberately does not add a ramdisk or second-stage image.

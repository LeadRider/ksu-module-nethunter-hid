# KernelSU Module: NetHunter HID Fix (LH8n)

KernelSU-Next module for **TECNO POVA 5 Pro 5G (LH8n)** that creates `/dev/hidg*` nodes needed by NetHunter USB Arsenal/HID attacks on kernels built without `CONFIG_DEVTMPFS`.

## What it does
- maps `hid.0` -> `/dev/hidg0` (keyboard)
- maps `hid.1` -> `/dev/hidg1` (mouse)
- sets permissions `666`

## Why
On this kernel (`5.10.252-SuiKernel-master-KSUN+`) DEVTMPFS is disabled, so hid gadget nodes are not auto-created. NetHunter USB Arsenal expects `/dev/hidg0/1`.

## Install
Install ZIP via KernelSU-Next Manager, or place as `/data/adb/modules/nethunter-hid/`.

## Related
- Kernel source: https://github.com/LeadRider/android_kernel_tecno_lh8n_5.10_nethunter

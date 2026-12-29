# KernelSU Module: NetHunter USB HID

KernelSU-Next module for **TECNO POVA 5 Pro 5G (LH8n)** that enables NetHunter USB Arsenal/HID on kernels built without `CONFIG_DEVTMPFS`.

## What it does
- Configures HID directly via USB configfs on boot (no dependency on NetHunter's `usbarsenal` shell script).
- Creates `/dev/hidg0` (keyboard) and `/dev/hidg1` (mouse) with correct major/minor and `666` perms.
- Preserves existing USB config (adb/mtp) when adding HID.

## Why
On this kernel (`5.10.252-SuiKernel-master-KSUN+`) DEVTMPFS is disabled, so hid gadget nodes are not auto-created. NetHunter USB Arsenal expects `/dev/hidg0/1`.

## Install
Install ZIP via KernelSU-Next Manager, or place as `/data/adb/modules/nethunter-hid/`.

## Files
- `module.prop` - KSU module metadata
- `service.sh` - boot-time HID enable + node fix
- `update.json` / `CHANGELOG.md` - update metadata

## Related
- Kernel source: https://github.com/LeadRider/android_kernel_tecno_lh8n_5.10_nethunter

# KernelSU Module: NetHunter HID Fix (LH8n)

KernelSU-Next module for **TECNO POVA 5 Pro 5G (LH8n)** that enables NetHunter USB Arsenal/HID on kernels built without `CONFIG_DEVTMPFS`.

## What it does
- Tries to enable HID via NetHunter `usbarsenal` (`adb,hid`) on boot.
- Falls back to manual configfs HID setup if `usbarsenal` fails (busybox/readlink incompatibility).
- Creates `/dev/hidg0` (keyboard) and `/dev/hidg1` (mouse) with correct major/minor and `666` perms.
- Preserves existing USB config (adb/mtp) when applying manual fallback.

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

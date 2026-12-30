# LeadRider NetHunter HID Fix

![LeadRider NetHunter HID Banner](https://raw.githubusercontent.com/LeadRider/ksu-module-nethunter-hid/main/banner.jpg)

<p align="center">
  <b>NetHunter HID Support Module for TECNO POVA 5 Pro 5G (LH8n)</b>
  <br>
  KernelSU-Next · Android · Kali NetHunter
</p>

<p align="center">
  <img src="https://img.shields.io/badge/KernelSU--Next-Supported-blue?style=for-the-badge" alt="KernelSU-Next">
  <img src="https://img.shields.io/badge/Device-TECNO%20LH8n-purple?style=for-the-badge" alt="TECNO LH8n">
  <img src="https://img.shields.io/badge/NetHunter-HID-red?style=for-the-badge" alt="NetHunter HID">
</p>

---

## Overview

**LeadRider NetHunter HID Fix** is a KernelSU module designed to address HID gadget device-node handling issues on the TECNO POVA 5 Pro 5G (LH8n).

The module is intended for NetHunter HID functionality on kernels where the required device-node handling is not provided by `DEVTMPFS`.

It helps make the HID gadget interface available to compatible HID workflows without requiring modifications to the system partition.

## Features

- NetHunter HID support improvements for TECNO POVA 5 Pro 5G (LH8n)
- `/dev/hidg` device-node handling fix
- Designed for kernels without `DEVTMPFS`
- KernelSU-Next module integration
- Systemless installation
- Automatic module execution during boot
- No need to manually apply the fix after every reboot

## Compatibility

| Component | Support |
|---|---|
| Device | TECNO POVA 5 Pro 5G |
| Device codename | LH8n |
| SoC | MediaTek Dimensity 6080 |
| Architecture | ARM64 / AArch64 |
| Android | Custom Android ROMs |
| Root solution | KernelSU-Next |
| Platform | Kali NetHunter |
| Feature | USB HID Gadget |
| Device nodes | `/dev/hidg*` |

Compatibility depends on the kernel configuration and available USB HID gadget functionality.

**This module does not replace missing kernel HID gadget drivers.** The required kernel-side HID functionality must already be available.

## Requirements

- Root access through KernelSU-Next
- Compatible TECNO POVA 5 Pro LH8n kernel
- USB HID gadget support in the kernel
- Kali NetHunter HID environment or compatible HID tools
- A compatible USB OTG connection and target device

## Installation

1. Download the latest module ZIP from the [Releases](https://github.com/LeadRider/ksu-module-nethunter-hid/releases) page.
2. Open KernelSU-Next Manager.
3. Navigate to the Modules section.
4. Select Install from storage.
5. Choose the downloaded ZIP archive.
6. Reboot your device if requested.

After installation, verify that the module is enabled.

## Verification

Open a root shell and check the HID gadget device nodes:

```sh
ls -l /dev/hidg*
```

Check the loaded HID gadget-related modules:

```sh
lsmod | grep -i hid
```

Inspect the kernel configuration if the required HID functionality is unavailable:

```sh
zcat /proc/config.gz | grep -E 'CONFIG_USB_CONFIGFS|CONFIG_USB_F_HID|CONFIG_USB_GADGET'
```

Note that `/proc/config.gz` may not be available on every kernel.

## Troubleshooting

### `/dev/hidg*` does not exist

Check whether USB gadget and HID functionality are enabled in the kernel.

```sh
ls /sys/class/udc/
```

If no USB Device Controller is available, the problem may be kernel-side rather than module-side.

### HID functionality does not work

Check the USB gadget configuration and confirm that the device is connected in the correct USB mode.

### Module does not load

- Confirm that KernelSU-Next is installed and working.
- Verify that the module is enabled.
- Check the module installation directory.
- Inspect kernel logs for HID or USB gadget errors.

## Project

**LeadRider NetHunter HID Fix**

Repository:
https://github.com/LeadRider/ksu-module-nethunter-hid

Developer:
[LeadRider](https://github.com/LeadRider)

## Related Projects

- [LeadRider LH8n NetHunter Kernel](https://github.com/LeadRider/android_kernel_tecno_lh8n_5.10_nethunter)
- [LeadRider RTL8812AU KernelSU Module](https://github.com/LeadRider/ksu-module-88xxau-rtl8812au)

## License

This project is distributed under the GNU General Public License v2.0.

See the [LICENSE](LICENSE) file for details.

---

<p align="center">
  <b>LeadRider</b>
  <br>
  Custom Android Kernel & NetHunter Development
</p>

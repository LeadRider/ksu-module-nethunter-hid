## 1.3
- Fallback to manual HID gadget setup when `usbarsenal` fails (busybox/readlink incompatibility or syntax errors).
- Always recreate `/dev/hidg0`/`/dev/hidg1` nodes (no DEVTMPFS).
- Keep adb,mtp config links when applying manual fallback.

## 1.2
- Auto-enable HID on boot (runs usbarsenal adb,hid) so HID works immediately.

## 1.1
- Create /dev/hidg0,/dev/hidg1 with correct minor mapping for hid.0/hid.1.
- Workaround for kernels without DEVTMPFS.
- Added homepage/support/updateJson metadata.

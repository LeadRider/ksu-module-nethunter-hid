## 1.0
- Auto-enable HID (adb+hid) on boot for NetHunter USB Arsenal.
- Fallback to manual configfs HID setup when `usbarsenal` fails (busybox/readlink incompatibility).
- Create `/dev/hidg0` (keyboard) and `/dev/hidg1` (mouse) with correct perms (no DEVTMPFS).
- Preserve adb/mtp USB config when applying manual fallback.

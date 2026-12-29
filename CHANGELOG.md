## 1.1
- Set up HID directly via USB configfs instead of invoking NetHunter's `usbarsenal` script, which failed under `/system/bin/sh` (`readlink -e` / bash array syntax) and left errors in `/data/local/tmp/nethunter-hid.log`.
- Log now contains a single `HID ready` status line on success.
- Keeps `/dev/hidg0` (keyboard) and `/dev/hidg1` (mouse) node recreation for kernels without DEVTMPFS.

## 1.0
- Auto-enable HID (adb+hid) on boot for NetHunter USB Arsenal.
- Fallback to manual configfs HID setup when `usbarsenal` fails (busybox/readlink incompatibility).
- Create `/dev/hidg0` (keyboard) and `/dev/hidg1` (mouse) with correct perms (no DEVTMPFS).
- Preserve adb/mtp USB config when applying manual fallback.

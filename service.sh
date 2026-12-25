#!/system/bin/sh
# NetHunter HID fix: create /dev/hidg nodes (no DEVTMPFS kernel)
# Maps hid.0 -> /dev/hidg0 (keyboard), hid.1 -> /dev/hidg1 (mouse)
(
  for i in 1 2 3 4 5 6 7 8 9 10; do
    for idx in 0 1; do
      hf=/config/usb_gadget/g1/functions/hid.$idx
      if [ -e "$hf/dev" ]; then
        majmin=$(cat "$hf/dev" 2>/dev/null)
        maj=${majmin%%:*}; min=${majmin##*:}
        if [ -n "$maj" ] && [ -n "$min" ]; then
          [ -c /dev/hidg$idx ] || rm -f /dev/hidg$idx 2>/dev/null
          [ -c /dev/hidg$idx ] || mknod /dev/hidg$idx c "$maj" "$min" 2>/dev/null
          chmod 666 /dev/hidg$idx 2>/dev/null
        fi
      fi
    done
    for n in /dev/hidg*; do [ -e "$n" ] && chmod 666 "$n" 2>/dev/null; done
    sleep 5
  done
) &

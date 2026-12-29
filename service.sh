#!/system/bin/sh
# NetHunter HID fix: auto-enable HID (keyboard/mouse) on boot for LH8n.
# Needed because kernel has no DEVTMPFS and Android doesn't expose HID by default.
# Manual configfs setup is used instead of NetHunter's usbarsenal script,
# which relies on bash features unavailable in Android /system/bin/sh.

while [ "$(getprop sys.boot_completed)" != "1" ]; do sleep 2; done
sleep 8

G=/config/usb_gadget/g1
CFG=$G/configs/b.1
LOG=/data/local/tmp/nethunter-hid.log

fix_nodes() {
  for idx in 0 1; do
    hf=$G/functions/hid.$idx
    [ -e "$hf/dev" ] || continue
    majmin=$(cat "$hf/dev" 2>/dev/null)
    maj=${majmin%%:*}; min=${majmin##*:}
    [ -n "$maj" ] && [ -n "$min" ] || continue
    rm -f /dev/hidg$idx 2>/dev/null
    mknod /dev/hidg$idx c "$maj" "$min" 2>/dev/null
    chmod 666 /dev/hidg$idx 2>/dev/null
  done
}

# already configured? still fix dev nodes (no DEVTMPFS / wrong nodes possible)
if [ -e "$G/functions/hid.0/dev" ]; then
  fix_nodes
  echo "HID ready: /dev/hidg0 (keyboard), /dev/hidg1 (mouse)" > "$LOG"
  exit 0
fi

# create HID keyboard (hid.0) and mouse (hid.1) functions and bind them
UDC_NAME=$(getprop sys.usb.controller); [ -z "$UDC_NAME" ] && UDC_NAME=musb-hdrc
echo "" > $G/UDC 2>/dev/null
mkdir -p $G/functions/hid.0 2>/dev/null
echo 1 > $G/functions/hid.0/protocol
echo 1 > $G/functions/hid.0/subclass
echo 8 > $G/functions/hid.0/report_length
printf '\x05\x01\x09\x06\xa1\x01\x05\x07\x19\xe0\x29\xe7\x15\x00\x25\x01\x75\x01\x95\x08\x81\x02\x95\x01\x75\x08\x81\x03\x95\x05\x75\x01\x05\x08\x19\x01\x29\x05\x91\x02\x95\x01\x75\x03\x91\x03\x95\x06\x75\x08\x15\x00\x25\x65\x05\x07\x19\x00\x29\x65\x81\x00\xc0' > $G/functions/hid.0/report_desc
mkdir -p $G/functions/hid.1 2>/dev/null
echo 1 > $G/functions/hid.1/protocol
echo 2 > $G/functions/hid.1/subclass
echo 4 > $G/functions/hid.1/report_length
printf '\x05\x01\x09\x02\xa1\x01\x09\x01\xa1\x00\x05\x09\x19\x01\x29\x05\x15\x00\x25\x01\x95\x05\x75\x01\x81\x02\x95\x01\x75\x03\x81\x01\x05\x01\x09\x30\x09\x31\x09\x38\x15\x81\x25\x7f\x75\x08\x95\x03\x81\x06\xc0\xc0' > $G/functions/hid.1/report_desc
[ -e $CFG/f3 ] || ln -s $G/functions/hid.0 $CFG/f3 2>/dev/null
[ -e $CFG/f4 ] || ln -s $G/functions/hid.1 $CFG/f4 2>/dev/null
echo "$UDC_NAME" > $G/UDC 2>/dev/null
sleep 1

# ensure dev nodes (no DEVTMPFS)
fix_nodes
if [ -c /dev/hidg0 ] && [ -c /dev/hidg1 ]; then
  echo "HID ready: /dev/hidg0 (keyboard), /dev/hidg1 (mouse)" > "$LOG"
else
  echo "HID setup failed: missing /dev/hidg0 or /dev/hidg1" > "$LOG"
fi

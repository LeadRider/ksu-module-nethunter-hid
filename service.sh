#!/system/bin/sh
# NetHunter HID fix: auto-enable HID (adb+hid keyboard/mouse) on boot for LH8n.
# Needed because kernel has no DEVTMPFS and Android doesn't expose HID by default.

while [ "$(getprop sys.boot_completed)" != "1" ]; do sleep 2; done
sleep 8

G=/config/usb_gadget/g1
CFG=$G/configs/b.1
ARSENAL=/data/data/com.offsec.nethunter/scripts/usbarsenal
ARSENAL2=/data/local/tmp/usbarsenal
LOG=/data/local/tmp/nethunter-hid.log

# already configured? still fix dev nodes (no DEVTMPFS / wrong nodes possible)
if [ -e "$G/functions/hid.0/dev" ]; then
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
  exit 0
fi

# try usbarsenal (may fail on some busybox/builds)
if [ -f "$ARSENAL" ]; then
  sh "$ARSENAL" -t win -f adb,hid -v 0x0e8d -p 0x201d > "$LOG" 2>&1 || true
elif [ -f "$ARSENAL2" ]; then
  sh "$ARSENAL2" -t win -f adb,hid -v 0x0e8d -p 0x201d > "$LOG" 2>&1 || true
fi

# fallback: manual setup if HID still missing
if [ ! -e "$G/functions/hid.0/dev" ]; then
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
fi

# ensure dev nodes (no DEVTMPFS)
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

#!/bin/sh
#
# Build recovery.img + dtb.img for the first boot of a vendor u-boot that has
# no autoscr/source (Amlogic S7, e.g. Tanix TX5), without UART.
#
# The vendor u-boot reaches its "update" path when the reset button is held at
# power on (every second press, see README-s905y5.tanix_tx5.txt). It then runs
#   recovery_from_sdcard: fatload mmc 0 0x3000000 recovery.img
#                         fatload mmc 0 0x1000000 dtb.img
#                         bootm 0x3000000
# with no signature check. recovery.img is an Android boot image (header v2)
# with the mainline kernel and dtb, and the root of the SD card as cmdline.
#
# Limits:
#   - recovery.img is read to 0x3000000 and the secure monitor starts at
#     0x5000000: recovery.img must be smaller than 32 MiB, so the kernel is
#     gzip compressed (bootm unpacks it to the kernel address of the header).
#   - the vendor bootargs (init=/init rootfstype=ramfs ...) come first; the
#     cmdline here overrides them (for init= and rootfstype= the last wins).
#
# Usage: mk-recovery-img.sh <Image> <dtb> <board-config> [root] [out-dir]
# Needs mkbootimg (AOSP, "mkbootimg" or "mkbootimg.py") and gzip.
#
# by Piotr Oniszczuk <piotr.oniszczuk@gmail.com> of MiniMyth2 project

set -e

IMAGE=$1
DTB=$2
BOARD_CFG=$3
ROOT=${4:-/dev/mmcblk0p2}
OUT=${5:-.}

[ -r "$IMAGE" ] && [ -r "$DTB" ] && [ -r "$BOARD_CFG" ] || {
	echo "usage: $0 <Image> <dtb> <board-config> [root] [out-dir]" >&2
	exit 1
}

MKBOOTIMG=$(command -v mkbootimg || command -v mkbootimg.py || true)
[ -n "$MKBOOTIMG" ] || { echo "mkbootimg not found" >&2; exit 1; }

# Same addresses as the board config / the working SD boot
KERNEL_ADDR=$(sed -n 's/^os_addr=//p' "$BOARD_CFG")
DTB_ADDR=$(sed -n 's/^dtb_addr=//p' "$BOARD_CFG")
RD_ADDR=$(sed -n 's/^rd_addr=//p' "$BOARD_CFG")
KERNEL_ADDR=${KERNEL_ADDR:-0x0a000000}
DTB_ADDR=${DTB_ADDR:-0x09f00000}
RD_ADDR=${RD_ADDR:-0x13000000}

# bootargs0..15 of the board config, ${root} replaced
args=$(sed -n 's/^bootargs[0-9]*=//p' "$BOARD_CFG" | tr '\n' ' ' | sed "s|\${root}|$ROOT|g")
cmdline="init=/sbin/init rootfstype=ext4 $args"

tmp=$(mktemp -d)
gzip -9 -n -c "$IMAGE" > "$tmp/Image.gz"

"$MKBOOTIMG" --header_version 2 \
	--kernel "$tmp/Image.gz" --dtb "$DTB" \
	--base 0x0 --pagesize 2048 \
	--kernel_offset "$KERNEL_ADDR" --dtb_offset "$DTB_ADDR" \
	--ramdisk_offset "$RD_ADDR" --tags_offset 0x09e00000 \
	--cmdline "$cmdline" \
	-o "$OUT/recovery.img"
cp "$DTB" "$OUT/dtb.img"
rm -rf "$tmp"

size=$(wc -c < "$OUT/recovery.img")
if [ "$size" -ge $((0x2000000)) ]; then
	echo "recovery.img is $size bytes: must be < 32 MiB (secure monitor at 0x5000000)" >&2
	rm -f "$OUT/recovery.img"
	exit 1
fi

echo "recovery.img: $size bytes, cmdline: $cmdline"

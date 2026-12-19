#!/bin/sh
#
# Install the MiniMyth2 multiboot logic into the environment of a vendor
# u-boot that has no autoscr/source command (Amlogic S7, e.g. Tanix TX5).
#
# Run it from Linux on the box (first boot from the SD card through
# recovery.img, see README-s905y5.tanix_tx5.txt). It is the Linux side
# counterpart of aml_autoscript: it honours persist_env from boot.config.
#
#   persist_env=yes     write the mm2_* boot logic and make it the bootcmd:
#                       next boots go SD -> USB -> original vendor boot
#                       without the reset button
#   persist_env=button  write nothing but upgrade_key_flag=1, so the next
#                       press of the reset button boots the SD card again
#                       (the vendor u-boot cycles recovery -> SD -> fastboot
#                       on each press otherwise)
#   persist_env=no      (default) do nothing
#
# Usage: vendor-noscript-install.sh [boot.config] [bootscript.src] [vendor-noscript.env.src]
# Needs fw_printenv/fw_setenv (u-boot-tools).
#
# by Piotr Oniszczuk <piotr.oniszczuk@gmail.com> of MiniMyth2 project

set -e

BOOT_CFG=${1:-/boot/boot.config}
BOOTSCRIPT_SRC=${2:-$(dirname "$0")/bootscript.src}
ENV_SRC=${3:-$(dirname "$0")/vendor-noscript.env.src}
FW_CFG=/tmp/fw_env.config.$$
SCRIPT=/tmp/vendor-noscript.env.$$

die() { echo "vendor-noscript-install: $*" >&2; rm -f "$FW_CFG" "$SCRIPT"; exit 1; }

persist=no
if [ -r "$BOOT_CFG" ]; then
	v=$(sed -n 's/^persist_env=//p' "$BOOT_CFG" | tail -n 1)
	[ -n "$v" ] && persist=$v
fi
case "$persist" in
	yes|1) persist=yes ;;
	button) ;;
	*) echo "vendor-noscript-install: persist_env=$persist, nothing to do"; exit 0 ;;
esac

command -v fw_printenv >/dev/null || die "fw_printenv not found"
command -v fw_setenv >/dev/null || die "fw_setenv not found"

# The vendor environment lives in the GPT partition named "env" of the eMMC,
# 64 KiB, single copy (u-boot: "Environment size: .../65532 bytes").
envdev=
for u in /sys/class/block/mmcblk*p*/uevent; do
	[ -r "$u" ] || continue
	if grep -qx 'PARTNAME=env' "$u"; then
		envdev=/dev/$(sed -n 's/^DEVNAME=//p' "$u")
		break
	fi
done
[ -n "$envdev" ] || die "no eMMC partition named env"
echo "$envdev 0x0 0x10000" > "$FW_CFG"

# Refuse to write anything unless this really is a valid vendor S7 environment:
# a bad CRC makes fw_printenv fall back to its built-in default environment.
out=$(fw_printenv -c "$FW_CFG" soc bootloader_version 2>&1) || die "fw_printenv failed: $out"
echo "$out" | grep -q 'Bad CRC' && die "bad CRC on $envdev, not a u-boot environment"
echo "$out" | grep -qx 'soc=s7' || die "not an S7 vendor environment ($out)"
fw_printenv -c "$FW_CFG" storeboot >/dev/null 2>&1 || die "no storeboot in the vendor environment"

if [ "$persist" = button ]; then
	fw_setenv -c "$FW_CFG" upgrade_key_flag 1
	echo "vendor-noscript-install: upgrade_key_flag=1, next reset button press boots the SD card"
	rm -f "$FW_CFG"
	exit 0
fi

[ -r "$BOOTSCRIPT_SRC" ] || die "$BOOTSCRIPT_SRC not found"
[ -r "$ENV_SRC" ] || die "$ENV_SRC not found"

# Helper functions verbatim from bootscript.src (values between the quotes)
sed -n "s/^setenv \(cmd_var_expand\|cmd_array_append\)[[:space:]]*'\(.*\)'\$/\1 \2/p" \
	"$BOOTSCRIPT_SRC" > "$SCRIPT"
[ "$(wc -l < "$SCRIPT")" -eq 2 ] || die "helpers not found in $BOOTSCRIPT_SRC"

grep -v '^#' "$ENV_SRC" | grep -v '^[[:space:]]*$' >> "$SCRIPT"

# Keep the original vendor boot as the last resort, once: the bootcmd of
# the box as found (e.g. "run sdboot; run bootcmd_android" on the TX5),
# "run storeboot" if there is none
if ! fw_printenv -c "$FW_CFG" cmd_boot_org >/dev/null 2>&1; then
	org=$(fw_printenv -c "$FW_CFG" -n bootcmd 2>/dev/null || true)
	[ -n "$org" ] && [ "$org" != "run mm2_bootcmd" ] || org="run storeboot"
	echo "cmd_boot_org $org" >> "$SCRIPT"
fi
echo "bootcmd run mm2_bootcmd" >> "$SCRIPT"
# Nothing to cycle any more: leave the reset button on Android recovery
echo "upgrade_key_flag 0" >> "$SCRIPT"

cur=$(fw_printenv -c "$FW_CFG" -n bootcmd 2>/dev/null || true)
if [ "$cur" = "run mm2_bootcmd" ]; then
	same=1
	while read -r name value; do
		case "$name" in
			cmd_var_expand|cmd_array_append|mm2_*) ;;
			*) continue ;;
		esac
		[ "$(fw_printenv -c "$FW_CFG" -n "$name" 2>/dev/null)" = "$value" ] || { same=0; break; }
	done < "$SCRIPT"
	if [ "$same" = 1 ]; then
		echo "vendor-noscript-install: already installed"
		rm -f "$FW_CFG" "$SCRIPT"
		exit 0
	fi
fi

echo "vendor-noscript-install: writing the boot logic to $envdev (old bootcmd: $cur)"
fw_setenv -c "$FW_CFG" -s "$SCRIPT"
fw_printenv -c "$FW_CFG" bootcmd cmd_boot_org
rm -f "$FW_CFG" "$SCRIPT"
echo "vendor-noscript-install: done, next boot: SD -> USB -> vendor"

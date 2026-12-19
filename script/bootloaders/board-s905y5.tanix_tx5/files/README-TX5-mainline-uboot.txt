Tanix TX5 (Amlogic S905Y5 / S7): mainline U-Boot chainloaded from the
vendor U-Boot, with network boot
=========================================================================

Mainline U-Boot 2026.10 + patches 0140-0150 (tanix-tx5_defconfig)
UART, SD card, eMMC, ethernet (internal 10/100 PHY): dhcp, tftp, pxe, wget.
No USB, no SPI, no display.

Contents
  1. Why the vendor U-Boot needs a new boot procedure
  2. From factory state (Android) to mainline U-Boot with network boot
  3. Back to factory state
  4. Minimal SD card contents
  5. Using the procedure on another box with a 2023.x vendor U-Boot
  6. Other notes


1. Why the vendor U-Boot needs a new boot procedure
---------------------------------------------------
The first stage stays the vendor's: BL2/BL31/BL32 and the vendor U-Boot
(2023.01, prompt s7_bh201) in the eMMC boot area are never touched. The
mainline U-Boot is a file on the SD card, started by the vendor U-Boot.
Older vendor U-Boots (e.g. S905W2, 2019) could do that from a boot script
(aml_autoscript -> bootscript, "go" or "bootm"). The S7 one can not:

 a) No autoscr, no source, no go. No script on the card can be run, so
    the boot logic has to live in the vendor environment itself (mm2_*
    variables, written from Linux with fw_setenv), and the only way to
    start a binary is bootm. Mainline U-Boot is therefore wrapped as a
    U-Boot "standalone application" (mkimage -T standalone, load/entry
    0x01000000 = its link address).

 b) fatload refuses reserved memory. The vendor U-Boot checks every load
    against its reserved memory map: 0x10000000 is reserved ("Reading
    file would overwrite reserved memory"). 0x02000000 and 0x03000000 are
    free and are used.

 c) bootm runs an [rsvmem] fixup on the VENDOR device tree at ${fdtaddr}
    before starting anything, standalone images included, and gives up
    if it fails. Its default 0x01000000 is exactly where mainline U-Boot
    gets copied ("fdt addr error"); the mainline dtb has no
    /reserved-memory/linux,secmon; the vendor dtb has no room for the
    fixup (FDT_ERR_NOSPACE). So: imgread dtb _aml_dtb 0x2000000,
    fdt resize 65536, fdtaddr=dtb_mem_addr=0x2000000.

 d) A standalone image is only started with autostart=yes. With autostart
    unset (as older vendors and bootscript.src expect) bootm only loads
    it and returns to the prompt.

 e) bootm jumps with the vendor MMU, page tables and caches still on.
    Mainline U-Boot only builds its own page tables when it finds the MMU
    off, so it kept running on the vendor tables, which map the vendor's
    own code read-only: synchronous abort after relocation. Fixed by
    CONFIG_MESON_CHAINLOADED (patch 0149): MMU and D-cache off, whole
    D-cache cleaned on entry.

 f) At boot (bootdelay=0) mmcinfo reports "no card present": the SD slot
    is not selected/initialised yet. "mmc dev 0 && mmc rescan" (as the
    vendor sdboot does) works.

 g) The reset button "recovery from SD card" path can not chainload: it
    loads dtb.img to 0x01000000 and bootm overwrites it with U-Boot (c).
    It is still used for the very first Linux boot (recovery.img with the
    kernel), see 2.

On the mainline side the S7 needed (besides the SoC/clock/pwrc/serial/mmc/
eth support of 0140-0148):
 - the whole DRAM mapped: the secure monitor returns SMC results through
   memory at 0x050ff000, inside its own reserved zone (0140);
 - "amlogic,tx-phase" for the eMMC (0145);
 - internal PHY set up from the MAC glue, PRG_ETH0 bit 3 in RMII (0146);
 - threshold DMA mode (snps,force_thresh_dma_mode): the MAC FIFOs are
   1 KiB, store and forward drops every frame over 1 KiB, TFTP timed
   out (0150).


2. From factory state (Android) to mainline U-Boot with network boot
--------------------------------------------------------------------
Needed:
 - u-boot.uimg: build mainline U-Boot with 0140-0150,
     make tanix-tx5_defconfig && make CROSS_COMPILE=aarch64-linux-gnu-
     ./mk-uboot-uimg.sh u-boot.bin <sd-fat>
 - kernel Image, amlogic-s7-s905y5-tanix-tx5.dtb, MiniMyth2 rootfs
 - fw_printenv / fw_setenv in the rootfs (static aarch64 build in
   tx5-chainload/fw-tools, or u-boot-tools of the distribution)
 - UART (3.3 V, 921600 8N1) is not required, but makes every step visible

Step 1 - SD card
   p1 FAT32 (boot files, see 4), p2 ext4 (rootfs, /dev/mmcblk0p2),
   optional p3 swap.
   boot.config:  board=s905y5.tanix_tx5  and  persist_env=yes
   Copy the files of section 4 (boot + installation sets).

Step 2 - first Linux boot image (button path, nothing written yet)
   ./mk-recovery-img.sh Image amlogic-s7-s905y5-tanix-tx5.dtb \
       board-s905y5.tanix_tx5.config /dev/mmcblk0p2 <sd-fat>
   creates recovery.img (kernel gzip'ed, < 32 MiB) and dtb.img.

Step 3 - boot Linux from the card with the reset button
   Insert the card, hold the reset button (GPIOD_2), power on.
   Each press at power on advances upgrade_key_flag:
     0 -> Android recovery, 1 -> update path (SD recovery.img),
     2 -> fastboot.
   A factory box shows Android recovery on the first press: choose
   "Reboot system now", hold the button again: the second press boots
   recovery.img = Linux from the SD card.

Step 4 - install the boot logic into the vendor environment (in Linux)
   cd /boot && ./vendor-noscript-install.sh
   It finds the eMMC partition named "env" (64 KiB), checks the CRC,
   soc=s7 and storeboot, then writes the mm2_* variables from
   vendor-noscript.env.src (plus cmd_var_expand / cmd_array_append from
   bootscript.src), saves the original bootcmd as cmd_boot_org, sets
   bootcmd=run mm2_bootcmd and upgrade_key_flag=0. Expected output:
     writing the boot logic to /dev/mmcblk1p2 (old bootcmd: run sdboot;
     run bootcmd_android) ... done, next boot: SD -> USB -> vendor
   Running it again only writes when something differs.

Step 5 - reboot without the button
   vendor U-Boot -> mm2_bootcmd:
     mm2_boot_sd: mmc dev 0 && mmc rescan, boot.config found on mmc 0:1
     mm2_try: imports boot.config, board-config, boot.config
     mm2_chainload: imgread dtb, fdt resize, fatload u-boot.uimg to
       0x3000000, autostart=yes, bootm  -> mainline U-Boot
   mainline U-Boot bootcmd:
     dhcp ${scriptaddr} /PXEclient/pxelinux.cfg/amlogic-s7-s905y5-tanix-tx5.scr
       and source it (network boot), otherwise
     distro_bootcmd: boot.scr on mmc 0:1 -> bootscript -> Linux from SD
       (mmc 1 = eMMC, then pxe and dhcp follow if nothing is found)

Step 6 - network boot server
   DHCP server with next-server (siaddr) = TFTP server.
   TFTP: /PXEclient/pxelinux.cfg/amlogic-s7-s905y5-tanix-tx5.scr, a U-Boot
   script image (mkimage -C none -A arm64 -T script -d tx5.src tx5.scr).
   Usable load addresses in the script: kernel_addr_r=0x0a000000 (128 MiB
   window), fdt_addr_r=0x09400000, ramdisk_addr_r=0x16000000,
   kernel_comp_addr_r=0x12000000 (64 MiB, for Image.gz).
   Without the script the box falls back to the SD card on its own.

Checks (UART): vendor log shows "mm2: booting from mmc 0:1" and
"mm2: chainloading mainline u-boot [u-boot.uimg]", then
"U-Boot 2026.10 ... tanix-tx5". In Linux: cat /proc/cmdline has no
androidboot.* arguments.


3. Back to factory state
------------------------
Nothing but the eMMC "env" partition is ever written: bootloader, boot
area, Android partitions and keys stay untouched.

 a) Immediate, nothing to change: power off and remove the SD card.
    mm2_boot_sd finds no card, USB has none, cmd_boot_org boots Android.

 b) Keep Linux on SD but skip mainline U-Boot: chainload=no in boot.config
    (the vendor then boots Linux itself, mm2_linux), or remove/rename
    u-boot.uimg. A broken u-boot.uimg is handled the same way (put the
    card into a PC).

 c) Remove the boot logic, from Linux (any boot of MiniMyth2):
      echo "/dev/mmcblk1p2 0x0 0x10000" > /tmp/fw.cfg
      fw_setenv -c /tmp/fw.cfg bootcmd 'run sdboot; run bootcmd_android'
    (the original TX5 bootcmd; cmd_boot_org holds what the installer
    found). The mm2_* variables may stay, they are unused then, or clear
    them: fw_setenv -c /tmp/fw.cfg mm2_bootcmd  (etc., no value = delete).

 d) The same from the vendor prompt (UART, press a key right at
    "Hit any key to stop autoboot", bootdelay is 0):
      setenv bootcmd 'run sdboot; run bootcmd_android'
      saveenv
    Last resort, vendor defaults for the whole environment:
      env default -a; saveenv
    (the vendor U-Boot rebuilds the board specific variables, e.g.
    outputmode, on the next boot)

 e) If the box does not start at all (not expected: no boot code is
    written by this procedure): Amlogic USB burning mode (reset button +
    USB-A to USB-A cable, upgrade_key path "usb_burning") and the vendor
    firmware image with the Amlogic USB Burning Tool / aml-flash-tool.


4. Minimal SD card contents
---------------------------
FAT partition 1, needed at every boot:
  u-boot.uimg       mainline U-Boot as standalone image (mk-uboot-uimg.sh),
                    started by the vendor bootm
  boot.config       main config. The vendor mm2_try only goes on (to the
                    chainload) when this file exists: required even for
                    pure network boot. board=, chainload=, persist_env=
  board-config/board-s905y5.tanix_tx5.config
                    dtb_img, os/dtb/rd addresses, bootargs0..15
  boot.scr          found by the mainline distro boot, loads and sources
                    bootscript
  bootscript        the multiboot logic (mkimage of bootscript.src):
                    configs, dtb + overlays, initramfs, kernel, booti
  Image             kernel, uncompressed; > 32 MiB is fine
  dtbs/amlogic/amlogic-s7-s905y5-tanix-tx5.dtb
                    kernel device tree (path from dtb_img)
  initramfs.img     optional

Needed only for the installation (step 2-4), may stay:
  recovery.img, dtb.img       first Linux boot through the reset button
  bootscript.src, vendor-noscript.env.src, vendor-noscript-install.sh
  fw_printenv, fw_setenv      if the rootfs has none

Partition 2: ext4 root file system (root=/dev/mmcblk0p2), partition 3:
optional swap.
Not used by the boot chain: uEnv.txt, tx5-env.txt, uImage (MiniMyth2 or
earlier experiments may still use their own files, e.g. minimyth.conf).

Pure network boot: u-boot.uimg + boot.config are enough on the card (the
board config is optional), plus the TFTP script on the server.


5. Using the procedure on another box with a 2023.x vendor U-Boot
-----------------------------------------------------------------
The same mechanism applies to Amlogic boxes whose vendor U-Boot is of the
2023 generation (S7, S7D, S6, newer S4 builds). Check / adapt:

 - Mainline U-Boot for that SoC and board, linked at 0x01000000
   (CONFIG_TEXT_BASE, = mkimage -a/-e) with CONFIG_MESON_CHAINLOADED=y;
   console baud rate of the vendor (921600 on S7).
 - Vendor commands: printenv, help. If autoscr/source or go exist, the
   older bootscript chainload (aml_autoscript) is simpler. Needed here:
   bootm, imgread, fdt, fatload, mmc.
 - Free load addresses: try fatload at 0x2000000 / 0x3000000 / others;
   "would overwrite reserved memory" means reserved. Adapt mm2_cfg_addr,
   uboot_fdt_addr, uboot_tmp_addr in vendor-noscript.env.src.
 - Device tree partition and default fdtaddr: printenv fdtaddr
   dtb_mem_addr; imgread dtb <partition> must load the vendor dtb.
   Test the whole sequence of section 1 by hand at the prompt first:
     imgread dtb _aml_dtb 0x2000000; fdt addr 0x2000000; fdt resize 65536
     setenv fdtaddr 0x2000000; setenv dtb_mem_addr 0x2000000
     fatload mmc 0:1 0x3000000 u-boot.uimg
     setenv autostart yes; bootm 0x3000000
 - Original bootcmd, preboot and the reset button logic (upgrade_key,
   recovery_from_sdcard, sdboot) differ per firmware: printenv them, find
   the first Linux boot path (recovery.img name and addresses).
 - Environment: partition name "env", size (fw_env.config), single copy;
   the installer refuses unless soc=s7 and storeboot exist: adapt the
   soc check for another SoC.
 - SD card device: mmc 0 on S7, check mmc list / mmcinfo.
 - Mainline side per SoC: secure monitor zone and SMC shared memory
   mapped, UART divider, MMC TX phase, ethernet glue / FIFO size.


6. Other notes
--------------
 - The mainline environment lives in RAM only (ENV_IS_NOWHERE): it never
   writes the eMMC. Settings go to boot.config / board configs / the
   network script.
 - Updating mainline U-Boot = replacing u-boot.uimg on the card, no
   flashing. Keep the previous file to go back.
 - The vendor U-Boot saves its environment on every boot (outputmode,
   hdmichecksum, forUpgrade_*); the mm2_* variables survive that.
 - MAC address: generated by mainline U-Boot from the SoC serial number
   (locally administered, e.g. 66:1f:2c:f4:a3:b0), stable per box, passed
   to Linux through the ethernet0 alias. Android and vendor-only boots
   use another MAC: base DHCP reservations / PXE per-MAC files on the
   mainline one.
 - Without a network cable the mainline dhcp attempts wait for PHY
   autonegotiation (a few seconds each) before the SD card boot.
 - eMMC runs at 52 MHz high speed (no HS200/HS400 tuning in U-Boot), SD at
   50 MHz high speed. Linux re-initialises both.
 - USB is not supported by the mainline U-Boot: mm2_boot_usb boots a USB
   disk with the vendor U-Boot directly, without chainloading.
 - The box goes to Android recovery when the reset button is held at
   power on (upgrade_key_flag=0 after the installation); the SD card boot
   does not need the button any more.
 - Vendor messages "Error: add reboot_mode in bootargs failed!",
   "failed to set boot params", the AVB and csrs lines before
   "Booting kernel from Legacy Image" are harmless.
 - Kernel memory: 0x05000000-0x072fffff (secure monitor / TEE) is passed
   to Linux as reserved; OP-TEE and the video firmware TA keep working.
 - Patches: 0140 SoC (mach-meson), 0141 clock IDs, 0142 clock driver,
   0143 power domains, 0144 UART, 0145 MMC tx-phase, 0146 ethernet glue,
   0147 device trees, 0148 board + defconfig, 0149 chainload MMU off,
   0150 eqos threshold DMA mode.

Chainloading mainline U-Boot on the Tanix TX5 (Amlogic S905Y5 / S7)
====================================================================

The vendor U-Boot (2023.01, prompt s7_bh201) stays the first stage. It has
no autoscr/source, so it can not run bootscript; it can run bootm. The
mainline U-Boot (patches 0140-0148, tanix-tx5_defconfig) is wrapped as a
U-Boot "standalone application" and started with bootm; it then boots the
system on its own through boot.scr -> bootscript (full multiboot logic:
boot.config, board configs, overlays, cmd_pre_boot ...).

Mainline U-Boot for the TX5: UART (921600, as vendor), SD card (mmc 0),
eMMC (mmc 1), ethernet (internal 10/100 PHY, dhcp/tftp/wget/pxe). No USB,
no SPI. The environment lives in RAM only: the eMMC env partition stays
the vendor's and is never written by the mainline U-Boot.

Memory used:
   0x01000000  mainline U-Boot (link address = bootm load/entry address)
   0x05000000 - 0x072fffff  secure monitor, never touched
   0x0a000000  kernel_addr_r (128 MiB window: Image > 32 MiB is fine)
   0x03000000  u-boot.uimg as loaded by the vendor U-Boot (uboot_tmp_addr;
               0x10000000 is reserved memory for the vendor fatload)
   0x12000000  kernel_comp_addr_r (64 MiB, for Image.gz)
   0x20000000  loadaddr
The board config keeps os_addr=0x0a000000 dtb_addr=0x09f00000
rd_addr=0x13000000: all valid with the mainline U-Boot as well.


Build
-----
   make tanix-tx5_defconfig
   make CROSS_COMPILE=aarch64-linux-gnu-
   ./mk-uboot-uimg.sh u-boot.bin /path/to/sd-fat        # u-boot.uimg
   ./mk-uboot-uimg.sh -r u-boot.bin /path/to/sd-fat     # + recovery.img

The SD card layout of README-s905y5.tanix_tx5.txt stays as it is (boot.scr,
bootscript, boot.config, board-config/, Image, dtbs/ on the FAT partition,
root on partition 2). Mainline U-Boot's distro boot finds boot.scr on
mmc 0:1; boot.scr sees fdtcontroladdr and uses source; bootscript sees no
bootloader_version and does not chainload again, it boots Linux directly.


Stage 1: tests, nothing written to the eMMC
-------------------------------------------
Test A - with UART (recommended for the first run), at the vendor prompt:
   imgread dtb _aml_dtb 0x2000000
   fdt addr 0x2000000; fdt resize 65536
   setenv fdtaddr 0x2000000; setenv dtb_mem_addr 0x2000000
   fatload mmc 0:1 0x3000000 u-boot.uimg
   setenv autostart yes; bootm 0x3000000
Vendor bootm quirks: it runs an [rsvmem] fixup on the VENDOR device tree at
${fdtaddr} (default 0x1000000, overwritten by u-boot itself: "fdt addr
error"; the mainline dtb has no /reserved-memory/linux,secmon; without the
resize: FDT_ERR_NOSPACE), and it starts a standalone image only with
autostart=yes (unset = load only, back to the prompt).
Expect the "U-Boot 2026.10 ... tanix-tx5" banner at 921600. Check:
   mmc list; mmc dev 0; mmc info; mmc dev 1; mmc info; mmc part
   dhcp; ping <server>               (link LED, internal PHY)
   clk dump; dm tree
   run distro_bootcmd                (boots Linux via boot.scr/bootscript)
In Linux check: dmesg | grep -i -e mmc -e eth; the kernel console stays at
921600.

Test B - without UART, through the reset button path:
NOTE: most likely does NOT work on this vendor u-boot: recovery_from_sdcard
loads dtb.img to 0x1000000, bootm then copies u-boot over it and fails with
"[rsvmem] fdt addr error" (see test A). Use test A or stage 2.
recovery_from_sdcard loads recovery.img to 0x3000000 and runs bootm on it,
which also accepts the standalone image. Put recovery.img made with
mk-uboot-uimg.sh -r on the card (instead of the Linux recovery.img), hold
reset at power on (second press after Android recovery, see
README-s905y5.tanix_tx5.txt). The mainline U-Boot comes up and boots
MiniMyth2 from the SD card through boot.scr. Success = MiniMyth2 boots and
cat /proc/cmdline shows only the bootscript arguments: none of the vendor
ones (androidboot.*, init=/init rootfstype=ramfs ...) that the vendor bootm
of the Linux recovery.img puts in front. Ethernet works = the mainline
U-Boot got as far as dhcp. Rename recovery.img back afterwards. A failure leaves the box as it was:
power off, remove the card, Android boots.


Stage 2: target model (vendor environment, no button)
-----------------------------------------------------
vendor-noscript.env.src (this directory) is the existing one plus:
   mm2_defaults  chainload=yes, uboot_uimg=u-boot.uimg,
                 uboot_tmp_addr=0x3000000 (boot.config may override)
   mm2_chainload if chainload != no and the device is the SD card and
                 u-boot.uimg is there: bootm it. If bootm returns, Linux is
                 booted directly as before.
   mm2_try       runs mm2_chainload after the configs, before mm2_linux.

Install exactly as before: replace vendor-noscript.env.src on the card,
boot MiniMyth2 once (recovery.img with Linux, or already installed bootcmd),
vendor-noscript-install.sh with persist_env=yes rewrites the mm2_* variables
(it compares them and writes only if they differ).

Resulting boot order on every power on:
   SD card:  u-boot.uimg present -> mainline U-Boot -> boot.scr ->
             bootscript -> Linux (full model, net boot script first)
             u-boot.uimg missing or chainload=no -> vendor boots Linux
             directly (mm2_linux), as today
   USB:      vendor boots Linux directly (no chainload, mainline has no USB)
   else:     run cmd_boot_org (Android)

Recovery from a broken mainline U-Boot: power off, take the SD card out
(Android boots), rename u-boot.uimg or set chainload=no in boot.config.
Nothing on the eMMC has to be touched. Undo everything as before:
   fw_setenv bootcmd 'run storeboot'

Notes
- The mainline bootcmd first tries
  dhcp /PXEclient/pxelinux.cfg/amlogic-s7-s905y5-tanix-tx5.scr (network
  boot), then distro_bootcmd (mmc 0, mmc 1, pxe, dhcp). Without a cable
  the dhcp attempt costs a few seconds.
- MAC address: generated from the SoC serial (secure monitor), stable
  across boots, passed to Linux through the ethernet0 alias.
- eMMC runs at 52 MHz SDR, TX phase 180 deg (amlogic,tx-phase from the dts).

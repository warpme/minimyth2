# MiniMyth2

[![Donate](https://img.shields.io/badge/Donate-PayPal-green.svg)](https://www.paypal.com/donate/?hosted_button_id=XWV5VJH6L3DF6)

Note: Last years I funded my semi-lab with 15+ various TVboxes by my private money and decided to stop investing my
private money - effectively just (and seems only) - to increase sells of tv box vendors.

If you want me to work on various issues or add new hardware support - pls consider donation to help me get required 
hardware to work on. Please note that this will also increase my satisfaction from - currently free of charge - work on minimyth2/miniarch.

Thank You in advance !

[Quick Start](https://github.com/warpme/minimyth2/wiki/Deploying-MiniMyth2#overview)

## What it is

MiniMyth2 is baseline for following artefacts:
![alt text](https://github.com/warpme/minimyth2/blob/master/miniX_projects_overview.jpg?raw=true)

## MiniMyth2 Appliance
MiniMyth2 artefact is dedicated firmware designed to turnaround small-factor ARMv7, ARMv8, i386 and x86_64 small-factor
computers into MythTV appliance offering fully functional MythTV frontend.

For platforms supporting PXE boot - MiniMyth2 offers disk-less, zero-effort provisioned, network booted MythTV frontend appliance.

From the software perspective, MiniMyth2 is MythTV frontend with minimal required run-time
(Linux kernel, GNU libraries, video/audio/IR remote drivers) allowing to run MythTV frontend with full speed & features
on recent hardware from Intel/AMD/Amlogic/Rockchip/Allwinner/Raspbery.

Conceptually, MiniMyth2 potential differentiator is full state-less design.
Practically it means MiniMyth2 offers fully functional MythTV fronted without ANY
hardware & user specific data needed at deployment. MiniMyth2 hardware specific config is automatically generated from HW
autodetection while user specific config is set with MythTV defaults. This allows real zero-config deployment.
After deployment - in normal usage - MiniMyth2 stays fully state-less. No runtime/user data is stored on local storage (for best
runtime speed - MiniMyth2 uses RAM disks. NFS is not used - as slow network links like FastEthernet or WiFi - are too slow
for good user experience).
In this context - MiniMyth2 is exactly like live USB / SD card distro with capability of automatic
customizations at every boot time. Boot customization data is stored in single config file and MiniMyth2 can automatically
download it at boot from central location (or read it from SD card / USB stick when central server not offers config file).

From distro perspective - when compared to other media-player-like distributions (i.e. CoreELEC, LibreELEC, etc) - MiniMyth2
is single universal rootfs image prepared for all supported boards.

## MiniMyth2 GAR build system
From development perspective - comparing MiniMyth2 GAR with other rootfs build systems - MiniMyth2 is closest to buildroot - with
difference MiniMyth2 uses canadian cross cross-compilation. In MiniMyth2 issuing make build command automates:
- downloading sources
- building build environment for building cross-toolchain
- building cross-toolchain
- building target binaries with cross-toolchain
- preparing bootable image
- uploading created bootable image to i.e. PXE server or NFS server or starts flashing SD card

In this context - MiniMyth2 GAR is closest to LFS build working in fully automated way.

MiniMyth2 GAR build system offers multi-board capability - so theoretically - it can build in one build session an single SD card
image for all SoC - if u-boot allow that. Practically - due some SoC boot procedure conflicts/bootloader SoC specific overlaps -
only subset of SoC are working well with such universal card SD image currently.



## MiniMyth2 Appliance Project Goals
Major goals of MiniMyth2 artefact are:

- Make MythTV frontend zero-effort setup/deployment.
Setup of MythTV frontend might be as simple as burning SD card or enabling PXE boot in frontend’s BIOS/EFI.

- Make graphics/sound/IR remote detection/configuration fully automatic.
No any drivers install nor configuration is required for any from 1500+ of graphic supported. The same for audio and IR remotes.

- Make easy adoption of recent FOSS achievements as base for creating zero-effort provisioned out-of-box ready to use
dedicated MythTV appliance.
Project is exploiting developments in GNU/Linux area like:
  - common single mainline Linux kernel support for Amlogic/Rockchip/Allwinner/Raspbery SoCs
  - Mesa3D support for ARM 3D IP
  - stateless/stateful V4L2 Video decode (Amlogic VDEC, Rockchip HANTRO/RKVDEC, Allwinner CEDRUS and Bradcom RPIVID)
  - in-kernel IR remote decode for covering wide variety of supported IR remotes




## More Info
- MiniMyth2 [Changelog](https://raw.githubusercontent.com/warpme/minimyth2/master/html/minimyth/document-changelog.txt)
- Current version [Release Notes](https://raw.githubusercontent.com/warpme/minimyth2/master/html/minimyth/document-release-notes.txt)
- List of supported [Graphics HW](https://raw.githubusercontent.com/warpme/minimyth2/master/html/minimyth/document-supported-gfx-hardware.txt) (on x86_64 platforms)
- List of supported [IR receivers](https://raw.githubusercontent.com/warpme/minimyth2/master/html/minimyth/document-supported-IR-remotes.txt)



## More details: Wiki
MiniMyth2 [Wiki](https://github.com/warpme/minimyth2/wiki)



## Current Status

### General Functionality
This is general functionality avaliable on current code (Mainline Linux kernel)

| Net boot  SoC    | Tested on        | WiFi Chip & Support                    | eMMC boot | SPI boot  | Net boot  | CEC Support | LED display | Sleep/Resume                   | Remarks                       |
-------------------|------------------|----------------------------------------|-----------|-----------|-----------|-------------|-------------|--------------------------------|-------------------------------|
Allwinner H6       | EachLink H6 Mini | works  (rtl8723bs@SDIO)                | works     | n/a       | not tested| works       | works       | well supported                 | well supported                |
Allwinner H6       | TanixTX6         | works  (ap6330@SDIO)                   | works     | n/a       | not tested| works       | works       | works                          | well supported                |
Allwinner H6       | TanixTX6-Mini    | works  (xr819@SDIO)                    | not tested| n/a       | not tested| works       | n/a         | not works                      | well supported                |
Allwinner H6       | Beelink GS1      | not works (fn-link6222@PCI-e no PCI-e) | works     | n/a       | not works | works       | n/a         | not works (firmware issue)     | some things are still missing |
Allwinner H6       | OrangePi-3 LTS   | not works (aw859a)                     | works     | works     | works     | works       | n/a         | not works (firmware issue)     | some things are still missing |
Allwinner H313     | X96-Q(DDR3)      | works  (xr819@SDIO)                    | works     | n/a       | works     | works       | n/a         | not works (firmware issue)     | some things are still missing |
Allwinner H313     | X96-Q(LPDDR3)    | works  (xr819@SDIO)                    | works     | n/a       | works     | works       | n/a         | not works (firmware issue)     | some things are still missing |
Allwinner H313     | TanixTX1         | not works (9082@SDIO)                  | works     | n/a       | n/a       | works       | n/a         | not works (firmware issue)     | some things are still missing |
Allwinner H616     | TanixTX6s-axp313 | works  (ap6330@SDIO)                   | not tested| n/a       | not tested| works       | works       | not works (firmware issue)     | some things are still missing |
Allwinner H616     | TanixTX6s        | works  (xr819@SDIO)                    | works     | n/a       | works     | works       | works       | not works (firmware issue)     | some things are still missing |
Allwinner H616     | Pendoo-X12Pro    | works  (sp6330@SDIO)                   | works     | n/a       | works     | works       | works       | not works (firmware issue)     | some things are still missing |
Allwinner H616     | OrangePi-Zero2   | works  (aw859a@SDIO)                   | not tested| not works | works     | works       | n/a         | not works (firmware issue)     | some things are still missing |
Allwinner H618     | OrangePi-Zero3   | works  (uwe5622a@SDIO)                 | not tested| works     | works     | works       | n/a         | not works (firmware issue)     | some things are still missing |
Allwinner H618     | Vontar H618      | works  (ap6334@SDIO)                   | works     | n/a       | works     | works       | works       | not works (firmware issue)     | some things are still missing |
Allwinner H618     | OrangePi-Zero2w  | works  (uwe5622a@SDIO)                 | not tested| works     | works     | works       | n/a         | not works (firmware issue)     | some things are still missing |
Allwinner H618     | Transpeed-8k618t | works  (hk2735@SDIO)                   | works     | n/a       | works     | works       | FD650 works | not works (firmware issue)     | some things are still missing |
Allwinner A523     | Cubie A5E        | works  (aic8800@SDIO)                  | not tested| n/a       | works     | works       | n/a         | not works (firmware issue)     | some things are still missing |
Allwinner H728     | X96Pro+          | wip    (aic8800D40@SDIO)               | wip       | n/a       | works     | works       |AiP1628 works| not works (firmware issue)     | some things are still missing |
Allwinner T527     | OrangePi-4A      | works  (ap6256@SDIO)                   | not tested| works     | works     | works       | n/a         | not works (firmware issue)     | some things are still missing |
Allwinner A733     | Cubie A7A        | works  (aic8800@SDIO)                  | not tested| not tested| wip       | works       | n/a         | not works (firmware issue)     | some things are still missing |
Rockchip 3328      | Beelink A1       | works  (rtl8821@USB)                   | not works | n/a       | not works | works       |AiP1618 works| currently power off/on         | well supported                |
Rockchip 3399      | RockPI 4-b       | works  (ap6256@SDIO)                   | works     | not works | works     | works       | n/a         | currently power off/on         | well supported                |
Rockchip 3399      | RockPI 4-se      | works  (ap6255@SDIO)                   | works     | not tested| works     | works       | n/a         | currently power off/on         | well supported                |
Rockchip 3399      | OrangePi-4 LTS   | works  (uwe5622@SDIO)                  | works     | not tested| not works | works       | n/a         | not works                      | good prospects                |
Rockchip 3528      | Rock-2A          | wip                                    | not tested| not tested| works     | works       | n/a         | not works                      | missing VOP3 so no HDMI       |
Rockchip 3528      | Vontar R3        | works  (aic8800@SDIO)                  | works     | n/a       | works     | works       | FD650 works | not works                      | missing VOP3 so no HDMI       |
Rockchip 3566      | X96-X6           | works  (am7256@SDIO)                   | works     | n/a       | not tested| works       |AiP1628 works| not works                      | good prospects                |
Rockchip 3566      | Quartz64 Model B | works  (cm256sm@SDIO)                  | not tested| works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3566      | URVE Pi          | works  (rtl8821@SDIO)                  | works     | n/a       | not tested| not works   | n/a         | not works                      | good prospects                |
Rockchip 3566      | OrangePi-3B      | works  (uwe5622@SDIO)                  | not tested| n/a       | not tested| works       | n/a         | not works                      | good prospects                |
Rockchip 3566      | Zero-3w (wifi6)  | works  (aic8800@SDIO)                  | works     | n/a       | n/a       | works       | n/a         | not works                      | good prospects                |
Rockchip 3566      | Zero-3w (wifi5)  | works  (ap6212@SDIO)                   | works     | n/a       | n/a       | works       | n/a         | not works                      | good prospects                |
Rockchip 3566      | Zero-3e          | n/a                                    | n/a       | works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3566      | Rock3-C          | works  (ap6256@SDIO)                   | works     | works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3568      | Rock3-A          | works  (iwl7265@PCI-e)                 | works     | works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3568      | Rock3-B          | works  (iwl7265@PCI-e)                 | works     | works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3588s     | Rock5A           | n/a                                    | works     | works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3588s     | Rock5C           | works  (aic8800@USB)                   | works     | works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3576      | NanoPi-M5        | works  (rtl8822cs@SDIO)                | not tested| n/a       | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3576      | NanoPi-R76S      | works  (rtl8822cs@SDIO)                | works     | n/a       | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3576      | Rock4D           | works  (aic8800@SDIO)                  | UFS,works | works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3588s     | NanoPi-M6        | n/a                                    | works     | works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3588s     | NanoPi-R6S       | n/a                                    | works     | works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3588s     | OrangePi 5       | n/a                                    | works     | works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3588s     | OrangePi 5 Pro   | works  (ap6256@SDIO)                   | works     | works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3588s2    | Khadas Edge2     | works  (ap6275p@PCI-e)                 | works     | works     | n/a       | works       | n/a         | not works                      | good prospects                |
Rockchip 3588      | Rock5B           | n/a                                    | works     | works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3588      | Rock5T           | works  (rtl8852@PCI-e)                 | works     | works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3588      | Orange5 Plus     | n.a                                    | works     | works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3588      | NanoPC-T6        | n.a                                    | works     | works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3588      | NanoPC-T6-LTS    | n.a                                    | works     | works     | works     | works       | n/a         | not works                      | good prospects                |
Rockchip 3588      | Rock5 ITX        | n/a                                    | works     | works     | works     | works       | n/a         | not works                      | good prospects                |
Qualcomm QCS6490   | Dragon Q6A       | works  (aic8800@USB)                   | works     | works     | works     | n/a         | n/a         | not works                      | good prospects                |
Qualcomm SC8280    | Dragon Q8B       | n/a                                    | not tested| works     | works     | works       | n/a         | not works                      | good prospects                |
Amlogic s905w(gxl) | TanixTX3-Mini    | not works (sv6051@SDIO no driver aval) | not tested| n/a       | works     | works       | FD650 works | not works (firmware issue)     | support stalled               |
Amlogic s912(gxm)  | Beelink GT1      | works v.unreliably (qca9377@SDIO)      | works     | n/a       | works     | works       | n/a         | not works (firmware issue)     | support stalled               |
Amlogic s905x3(sm1)| X96-Air          | works  (rtl8189@SDIO)                  | works     | n/a       | works     | works       | TMI1628     | not works (firmware issue)     | support stalled               |
Amlogic s905x3(sm1)| Tanix-TX5plus    | works  (rtl8822CS@SDIO)                | works     | n/a       | works     | works       | FD650 works | not works (firmware issue)     | support stalled               |
Amlogic s905d3(sm1)| Khadas VIM3l     | works  (ap6398s@SDIO)                  | works     | n/a       | works     | works       | n/a         | not works (firmware issue)     | support stalled               |
Amlogic s905y2(g12a| Radxa-Zero       | works  (ap6256@SDIO)                   | works     | n/a       | n/a       | works       | n/a         | not works (firmware issue)     | support stalled               |
Amlogic a311d(g12b)| Khadas VIM3      | works  (rtl4359@SDIO)                  | works     | n/a       | works     | works       | n/a         | not works (firmware issue)     | support stalled               |
Amlogic s905w2(s4) | TV98             | not works (cdtech 47W3155)             | not tested| n/a       | works     | works       | FD650 works | not works (firmware issue)     | support in-progress           |
Amlogic s905w2(s4) | Tanix W2         | not works (cdtech 47W3155)             | not tested| n/a       | works     | works       | FD650 works | not works (firmware issue)     | support in-progress           |
Amlogic s905y4(s4) | Khadas VIM1S     | works  (ap6256@SDIO)                   | works     | n/a       | works     | works       | n/a         | not works (firmware issue)     | support in-progress           |
Amlogic s905x4(sc2)| X96 MaxPlusUltra | not works  (FN-Link K255B-SR@SDIO)     | not tested| n/a       | works     | works       |AiP1628 works| not works (firmware issue)     | support in-progress           |
Amlogic s905x4(sc2)| RBox HK1         | wip (HK6334Q)                          | not tested| n/a       | works     | works       | FD6551 works| not works (firmware issue)     | support in-progress           |
Amlogic a311d2(t7) | Khadas VIM4      | wip (AP6275@SDIO)                      | not tested| n/a       | works     | works       | n/a         | not works (firmware issue)     | support stalled               |
Amlogic s905y5(s7) | Tanix TX5        | not works (cdtech 47W3155)             | not tested| n/a       | not works | works       | FD650 works | not works (firmware issue)     | support in-progress           |
Broadcom 2837      | Rpi3-b           | works  (brcm43430@SDIO)                | n/a       | n/a       | not tested| works       | n/a         | no plans                       | all basics works nicelly      |
Broadcom 2711      | Rpi4-b           | works  (brcm4345@SDIO)                 | n/a       | works     | works     | works       | n/a         | no plans                       | all basics works nicelly      |
Broadcom 2712      | Rpi5-b           | works  (brcm4345@SDIO)                 | n/a       | works     | works     | works       | n/a         | no plans                       | all basics works nicelly      |
Intel i5           | i5 NUC           | n/a                                    | n/a       | n/a       | works     | n/a         | n/a         | works (s3ram)                  | perfect support               |
Intel Z8500        | Beelink MII-V    | works  (ac3165@PCI-e)                  | not tested| n/a       | works     | n/a         | n/a         | works (s1idle)                 | perfect support               |
Intel N3450        | Beelink BT4      | works  (ac3165@PCI-e)                  | not tested| n/a       | works     | n/a         | n/a         | not works (bios issue)         | perfect support, bootsplah nok|
Intel N3450        | Beelink T34      | works  (ac3165@PCI-e)                  | not tested| n/a       | works     | n/a         | n/a         | works (s3ram)                  | perfect support, bootsplah nok|
AMD E1-2100        | AMD Kabini       | n/a                                    | n/a       | n/a       | works     | n/a         | n/a         | works (s3ram)                  | perfect support               |
Intel D2550        | ION2             | n/a                                    | n/a       | n/a       | works     | n/a         | n/a         | works (s3ram)                  | perfect support               |

### Hardware Video Decode support
This is video related functionality avaliable on current code (Linux kernel + Mesa + MythTV)

SoC              | Tested on                                    | Supported Decoder/ Hw.decode API      | Currently supported video decode HW.accel  | Supported drawing     | Supported video render (MythTV)| Supported video render (KODI)  | Remarks |
-----------------|----------------------------------------------|---------------------------------------|--------------------------------------------|-----------------------|--------------------------------|--------------------------------|---------|
Allwinner H6     | EachLink H6 Mini, TanixTX6, Beelink GS1, OPi3| cedrus/v4l2_request                   | MPEG2, H.264, HEVC, VP8, VP9, VC1          | X11, EGLFS, Wayland   | EGL_DMABUF, Direct-to-plane    | EGL_DMABUF, Direct-to-plane    |
Allwinner H313   | X96-Q (DDR3), X96-Q (LPDDR3)                 | cedrus/v4l2_request                   | MPEG2, H.264, HEVC, VP8, VP9, VC1          | X11, EGLFS, Wayland   | EGL_DMABUF, DRM_DMABU1(6)      | EGL_DMABUF, DRM_DMABU1(6)      |
Allwinner H616   | TanixTX6s, OrangePI-Zero2                    | cedrus/v4l2_request                   | MPEG2, H.264, HEVC, VP8, VP9, VC1          | X11, EGLFS, Wayland   | EGL_DMABUF, DRM_DMABU1(6)      | EGL_DMABUF, DRM_DMABU1(6)      |
Allwinner H618   | Vontar H618, OrangePI-Zero3, OrangePI-Zero2W | cedrus/v4l2_request                   | MPEG2, H.264, HEVC, VP8, VP9, VC1          | X11, EGLFS, Wayland   | EGL_DMABUF, DRM_DMABU1(6)      | EGL_DMABUF, DRM_DMABU1(6)      |
Allwinner A523   | Cubie A5E                                    | cedrus/v4l2_request                   | MPEG2, H.264, HEVC, VP8, VP9, VC1          | X11, EGLFS, Wayland   | EGL_DMABUF, DRM_DMABU1(6)      | EGL_DMABUF, DRM_DMABU1(6)      |
Allwinner H728   | X96Pro+                                      | cedrus/v4l2_request                   | MPEG2, H.264, HEVC, VP8, VP9, VC1          | X11, EGLFS, Wayland   | EGL_DMABUF, DRM_DMABU1(6)      | EGL_DMABUF, DRM_DMABU1(6)      |
Allwinner T527   | OrangePi-4A                                  | cedrus/v4l2_request                   | MPEG2, H.264, HEVC, VP8, VP9, VC1          | X11, EGLFS, Wayland   | EGL_DMABUF, DRM_DMABU1(6)      | EGL_DMABUF, DRM_DMABU1(6)      |
Allwinner A733   | Cubie A7A                                    | cedrus/v4l2_request                   | MPEG2, H.264, HEVC, VP8, VP9, VC1          | X11, EGLFS, Wayland   | EGL_DMABUF, DRM_DMABU1(6)      | EGL_DMABUF, DRM_DMABU1(6)      |
Rockchip 3328    | Beelink A1                                   | rkvdec/v4l2_request                   | MPEG2, H.264, HEVC, VP8, VP9               | X11, EGLFS, Wayland   | EGL_DMABUF, Direct-to-plane    | EGL_DMABUF, Direct-to-plane    |
Rockchip 3399    | RockPi4, RockPi4SE, OrangePi4-LTS            | rkvdec/v4l2_request                   | MPEG2, H.264, HEVC, VP8, VP9               | X11, EGLFS, (1)       | EGL_DMABUF, Direct-to-plane    | EGL_DMABUF, Direct-to-plane    |
Rockchip 3528    | Rock-2A, Vontar R3                           | hantro,rkvdec2/v4l2_request           | MPEG2, H.264, HEVC, VP8, VP9               | X11, EGLFS, Wayland   | EGL_DMABUF, Direct-to-plane    | EGL_DMABUF, Direct-to-plane    |
Rockchip 3566    | X96-x6, Quartz64B, UrvePi, OrangePi3B, Rock3C| hantro,rkvdec2/v4l2_request           | MPEG2, H.264, HEVC, VP8, VP9               | X11, EGLFS(9), Wayland| EGL_DMABUF, Direct-to-plane(10)| EGL_DMABUF, Direct-to-plane(10)|
Rockchip 3568    | Rock3-A, Rock3-B                             | hantro,rkvdec2/v4l2_request           | MPEG2, H.264, HEVC, VP8, VP9               | X11, EGLFS(9), Wayland| EGL_DMABUF, Direct-to-plane(10)| EGL_DMABUF, Direct-to-plane(10)|
Rockchip 3576    | Nanopi-M5                                    | rkvdec2/v4l2_request                  | H.264, HEVC, VP9, AV1                      | X11, EGLFS(9), Wayland| EGL_DMABUF, Direct-to-plane(10)| EGL_DMABUF, Direct-to-plane(10)|
Rockchip 3588    | Rock5A, Rock5B, OrangePi5, OrangePi5Plus     | hantro,rkvdec2/v4l2_request           | MPEG2, H.264, HEVC, VP8, VP9, AV1          | X11, EGLFS(9), Wayland| EGL_DMABUF, Direct-to-plane(10)| EGL_DMABUF, Direct-to-plane(10)|
Amlogic s905     | TanixTX3-Mini                                | amvdec/v4l2_request                   | MPEG2, H.264, HEVC, VP9, VC1               | X11, Wayland (2)      | EGL_DMABUF, (15)               | (18),Direct-to-plane           |
Amlogic s912     | Beelink GT1                                  | amvdec/v4l2_request                   | MPEG2, H.264, HEVC, VP9, VC1               | X11, EGLFS, Wayland   | EGL_DMABUF, (15)               | EGL_DMABUF, Direct-to-plane    |
Amlogic g12a     | Radxa-Zero                                   | amvdec/v4l2_request                   | MPEG2, H.264, HEVC, VP9, VC1               | X11, EGLFS, Wayland   | EGL_DMABUF, (15)               | EGL_DMABUF, Direct-to-plane    |
Amlogic g12b     | Khadas VIM3                                  | amvdec/v4l2_request                   | MPEG2, H.264, HEVC, VP9, VC1               | X11, EGLFS, Wayland   | EGL_DMABUF, (15)               | EGL_DMABUF, Direct-to-plane    |
Amlogic sm1      | Khadas VIM3L                                 | amvdec/v4l2_request                   | MPEG2, H.264, HEVC, VP9, VC1               | X11, EGLFS, Wayland   | EGL_DMABUF, (15)               | EGL_DMABUF, Direct-to-plane    |
Amlogic s4       | Khadas VIM1S                                 | amvdec/v4l2_request                   | MPEG2, H.264, HEVC, VP9, VC1, AV1          | X11, EGLFS (14)       | EGL_DMABUF, (15)               | EGL_DMABUF, Direct-to-plane    |
Amlogic sc2      | X96 MaxPlusUltra                             | amvdec/v4l2_request                   | MPEG2, H.264, HEVC, VP9, VC1, AV1          | X11, EGLFS (14)       | EGL_DMABUF, (15)               | EGL_DMABUF, Direct-to-plane    |
Amlogic t7       | Khadas VIM4                                  | amvdec/v4l2_request                   | MPEG2, H.264, HEVC, VP9, VC1, AV1          | X11, EGLFS (14)       | EGL_DMABUF, (15)               | EGL_DMABUF, Direct-to-plane    |
Amlogic s7       | Tanix TX5                                    | amvdec/v4l2_request                   | MPEG2, H.264, HEVC, VP9, VC1, AV1          | X11, EGLFS (14)       | EGL_DMABUF, (15)               | EGL_DMABUF, Direct-to-plane    |
Broadcom 2837    | Rpi3-b                                       | rpi_dec/v4l2_m2m                      | H.264                                      | X11, EGLFS, Wayland   | EGL_DMABUF, Direct-to-plane    | EGL_DMABUF, Direct-to-plane    |
Broadcom 2711    | Rpi4-b                                       | rpi_dec/v4l2_m2m, rpivid/v4l2_request | H.264, HEVC                                | X11, EGLFS, Wayland   | EGL_DMABUF, Direct-to-plane    | EGL_DMABUF, Direct-to-plane    |
Broadcom 2712    | Rpi5-b                                       | rpivid/v4l2_request                   | HEVC                                       | X11, EGLFS, Wayland   | EGL_DMABUF, Direct-to-plane    | EGL_DMABUF, Direct-to-plane    |
Intel i5         | i5 NUC                                       | VAAPI                                 | MPEG2, H.264, VC1                          | X11, EGLFS, Wayland   | EGL_DMABUF (3)                 | EGL_DMABUF (3)                 |
Intel Z8500      | Beelink BT4                                  | VAAPI                                 | MPEG2, H.264, VC1, HVEC, VP8               | X11, EGLFS (4)        | EGL_DMABUF (3)                 | EGL_DMABUF (3)                 |
Intel N3450      | Beelink MII-V                                | VAAPI                                 | MPEG2, H.264, VC1, HVEC, VP8, VP9          | X11, EGLFS, Wayland   | EGL_DMABUF (3)                 | EGL_DMABUF (3)                 |
AMD E1-2100      | AMD Kabini                                   | VAAPI                                 | MPEG2, H.264, VC1                          | X11, EGLFS, Wayland   | EGL_DMABUF (3)                 | EGL_DMABUF (3)                 |
Intel D2550      | ION2                                         | VDPAU,VAAPI                           | MPEG2, MPEG4, H.264, VC1                   | X11, (5)              | By GFx internally              | By GFx internally              |

- (1) - Wayland gives black screen on this HW
- (2) - EGLFS not works due z-position issue in messon-drm driver on this HW
- (3) - DRM Planes fails with KMS Atomic Commit on this HW
- (4) - mythfrontend segfaults in Wayland on this HW
- (5) - EGLFS and Wayland not working on this HW as legacy Nvidia drivers are not providing EGL nor DRM
- (6) - hw.video decode with rendering to DRM planes has very dark picture on this HW
- (9) - hw.video decode with rendering to DRM planes has no OSD (probably Z-order issue)
- (10) - rendering to DRM Planes gives not visible OSD
- (15) - playback is with black screen; OSD works ok
- (18) - video rednering shows ghost of GUI

## Playback HW video decode tests on supported hardware.

- [Allwinner h6](https://raw.githubusercontent.com/warpme/minimyth2/refs/heads/master/html/minimyth/video-tests/h6/OrangePi-3-LTS_test-video-decoder-results.txt)
- [Allwinner h618](https://raw.githubusercontent.com/warpme/minimyth2/refs/heads/master/html/minimyth/video-tests/h618/OrangePi-Zero3_test-video-decoder-results.txt)
- [Allwinner a523](https://raw.githubusercontent.com/warpme/minimyth2/refs/heads/master/html/minimyth/video-tests/a523/OrangePi-4A_test-video-decoder-results.txt)
- [Allwinner a733](https://raw.githubusercontent.com/warpme/minimyth2/refs/heads/master/html/minimyth/video-tests/a733/Radxa-Cubie-A7A_test-video-decoder-results.txt)

- [Rockchip rk3399](https://raw.githubusercontent.com/warpme/minimyth2/refs/heads/master/html/minimyth/video-tests/rk3399/Radxa-ROCK-Pi-4SE_test-video-decoder-results.txt)
- [Rockchip rk3528](https://raw.githubusercontent.com/warpme/minimyth2/refs/heads/master/html/minimyth/video-tests/rk3528/Vontar-R3_test-video-decoder-results.txt)
- [Rockchip rk3576](https://raw.githubusercontent.com/warpme/minimyth2/refs/heads/master/html/minimyth/video-tests/rk3576/Radxa-ROCK-4D_test-video-decoder-results.txt)
- [Rockchip rk3588](https://raw.githubusercontent.com/warpme/minimyth2/refs/heads/master/html/minimyth/video-tests/rk3588/Radxa-ROCK-5C_test-video-decoder-results.txt)

- [Amlogic s905w (gxl)](https://raw.githubusercontent.com/warpme/minimyth2/refs/heads/master/html/minimyth/video-tests/s905w/Oranth-Tanix-TX3-Mini_test-video-decoder-results.txt) 
- [Amlogic s912 (gxm)](https://raw.githubusercontent.com/warpme/minimyth2/refs/heads/master/html/minimyth/video-tests/s912/Beelink-GT1_test-video-decoder-results.txt)
- [Amlogic a311 (g12b)](https://raw.githubusercontent.com/warpme/minimyth2/refs/heads/master/html/minimyth/video-tests/g12b/Khadas-VIM3_test-video-decoder-results.txt)
- [Amlogic s905x3 (sm1)](https://raw.githubusercontent.com/warpme/minimyth2/refs/heads/master/html/minimyth/video-tests/s905x3/Khadas-VIM3L_test-video-decoder-results.txt)
- [Amlogic s905x4 (sc2)](https://raw.githubusercontent.com/warpme/minimyth2/refs/heads/master/html/minimyth/video-tests/s905x4/RBox-HK1_test-video-decoder-results.txt)
- [Amlogic S905y4 (s4)](https://raw.githubusercontent.com/warpme/minimyth2/refs/heads/master/html/minimyth/video-tests/s905y4/Khadas-VIM1S_test-video-decoder-results.txt)
- [Amlogic s905y5 (s7)](https://raw.githubusercontent.com/warpme/minimyth2/refs/heads/master/html/minimyth/video-tests/s905y5/Tanix-TX5_test-video-decoder-results.txt)
- [Amlogic a311d2 (t7)](https://raw.githubusercontent.com/warpme/minimyth2/refs/heads/master/html/minimyth/video-tests/a311d2/Khadas-VIM4_test-video-decoder-results.txt)

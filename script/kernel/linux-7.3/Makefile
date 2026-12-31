
ifeq (1,1)
#--Use this for https://www.kernel.org/ mainline official x.y.z kernel --------
MASTER_SITES        = https://cdn.kernel.org/pub/linux/kernel/v7.x/
DISTFILES           = $(DISTNAME).tar.xz $(CONFIGFILE)
WORKSRC             = $(WORKDIR)/linux-$(LINUX_VERSION)
#----------------------------------------------------------
endif

ifeq (0,1)
#--Use this for SCM given commit kernel -------------------
MASTER_SITES        = https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/snapshot/
GITHASH             = 
DISTFILES           = $(GITHASH).tar.gz $(CONFIGFILE)
WORKSRC             = $(WORKDIR)/$(GITHASH)
#----------------------------------------------------------
endif

ifeq (0,1)
#--Use this for github x.y.z kernel -----------------------
MASTER_SITES       += https://github.com/torvalds/linux/archive/
DISTFILES           = v$(LINUX_VERSION).tar.gz $(CONFIGFILE)
WORKSRC             = $(WORKDIR)/linux-$(LINUX_VERSION)
#----------------------------------------------------------
endif

ifeq (0,1)
#--Use this for github given commit kernel -------------------
MASTER_SITES       += https://github.com/torvalds/linux/archive/
DISTFILES           = $(GITHASH).zip $(CONFIGFILE)
WORKSRC             = $(WORKDIR)/linux-$(GITHASH)
#----------------------------------------------------------
endif

GARNAME = linux
GARVERSION = $(LINUX_MAJOR_VERSION).$(LINUX_MINOR_VERSION)$(if $(LINUX_TEENY_VERSION),$(if $(filter-out 0,$(LINUX_TEENY_VERSION)),.$(LINUX_TEENY_VERSION)))$(LINUX_EXTRA_VERSION)
CATEGORIES = kernel-$(LINUX_MAJOR_VERSION).$(LINUX_MINOR_VERSION)

CONFIGFILE = linux-$(LINUX_MAJOR_VERSION).$(LINUX_MINOR_VERSION)-$(GARCH_FAMILY)-$(GARCH).config

PATCHFILES  = linux-7.3.patch.gar
PATCHFILES += linux-7.3-perl.patch.gar
PATCHFILES += linux-7.3-defaults.patch

ifeq (1,1)

PATCHFILES += 0106-net-brcm80211-brcmfmac-pcie-stop-loading-txcap_blob-fw.patch
PATCHFILES += 0107-OF-add-DT-Overlay-using-configfs-interface.patch
PATCHFILES += 0108-drivers-led-add-openvfd-ga43fc8a4a4.patch
PATCHFILES += 0109-block-add-led-showing-block-activity.patch

ifeq (1,1)
# Misc panfrost patches
PATCHFILES += 0110-drivers-net-wireless-brcmfmac-add-ap6330-firmware.patch
endif

PATCHFILES += 0111-fs-ovelays-move-xino-msg-to-debug.patch

ifeq (1,1)
# Switch GPU DVFS governors default as 'performance'
PATCHFILES += 0125-drm-lima-dvfs-switch-gov-to-performance.patch
PATCHFILES += 0126-drm-panfrost-dvfs-switch-gov-to-performance.patch
endif



# patches numbering:
# 1000-1999: amlogic
#   1000-1199: gxl/gxm .c code (drivers, etc)
#     1200-1299: dtsi
#     1300-1399: dts
#   1400-1499: g12/sm1 .c code (drivers, etc)
#     1500-1549: dtsi
#     1550-1599: dts
#   1600-1799: s4/sc2/t7/s6/s7 .c code (drivers, etc)
#     1800-1899: dtsi
#     1900-1999: dts

# 2000-2999: alwinner
#   2000-2199: h6 .c code (drivers, etc)
#     2200-2299: dtsi
#     2300-2399: dts
#   2400-2499: h616 .c code (drivers, etc)
#     2500-2599: dtsi
#     2600-2699: dts
#   2700-2799: a523/h733 .c code (drivers, etc)
#     2800-2899: dtsi
#     2900-2999: dts

# 3000-3999: rockchip
#   3000-3199: rk33xx .c code (drivers, etc)
#     3200-3299: dtsi
#     3300-3399: dts
#   3400-3599: rk35xx .c code (drivers, etc)
#     3600-3699: dtsi
#     3700-3799: dts

# 4000-4999: broadcomm
#   4000-4199: rpi4 .c code (drivers, etc)
#     4200-4299: dtsi
#     4300-4399: dts
#   4400-4499: rpi5 .c code (drivers, etc)
#     4500-4599: dtsi
#     4600-4699: dts

# 5000-5999: qualcomm
#   5000-5199: rpi4 .c code (drivers, etc)
#     5200-5299: dtsi
#     5300-5399: dts

ifeq (1,1)
#-- Amlogic patches -----------------------------------------
# gxl/gxm drivers additions
PATCHFILES += 1001-drm-panfrost-reset-the-Amlogic-GXM-GPU-on-runtime-resume.patch
PATCHFILES += 1005-arm64-dts-amlogic-meson-gxl-add-video-deinterlacer-n.patch
PATCHFILES += 1006-arm64-dts-amlogic-meson-gxm-add-video-deinterlacer-c.patch
# board dts additions
PATCHFILES += 1300-arm64-dts-meson-gxm-add-beelink-gt1.patch
PATCHFILES += 1301-arm64-dts-meson-gxl-disable-cvbs-on-meson-gx-p23x-q20x-boards.patch
PATCHFILES += 1302-arm64-dtsi-meson-add-support-for-GX-PM-and-Virtual-rtc.patch
PATCHFILES += 1303-arm64-dtsi-meson-gx-increase-dma-pool-to-384MB.patch
PATCHFILES += 1304-arm64-meson-add-Amlogic-Meson-GX-PM-Suspend.patch

PATCHFILES += 1400-media-cec-platform-meson-ao-cec-g12a-fix-debu.patch
PATCHFILES += 1406-media-v4l2-ctrls-add-VC-1-profile-and-level-controls.patch
PATCHFILES += 1407-media-uapi-add-VC-1-stateless-decoder-pixel-format-a.patch
PATCHFILES += 1408-media-uapi-add-MPEG-4-Part-2-and-H.263-stateless-dec.patch
# LE aml stateless amvdec
ifeq (1,1)
PATCHFILES += 1430-media-videobuf2-dma-contig-fix-cache-maintenance-of-.patch
PATCHFILES += 1431-media-uapi-add-the-Amlogic-AM21B-and-AM21C-compresse.patch
PATCHFILES += 1432-media-amlogic-add-the-video-decoder-core.patch
PATCHFILES += 1433-media-amlogic-amvdec-add-MPEG-2-decoding.patch
PATCHFILES += 1434-media-amlogic-amvdec-add-H.264-decoding.patch
PATCHFILES += 1435-media-amlogic-amvdec-add-HEVC-decoding.patch
PATCHFILES += 1436-media-amlogic-amvdec-add-VP9-decoding.patch
PATCHFILES += 1437-media-amlogic-amvdec-export-HEVC-basic-layout-compre.patch
PATCHFILES += 1438-media-amlogic-amvdec-allow-4K-HEVC-on-GXBB.patch
PATCHFILES += 1439-media-amlogic-amvdec-add-S4-support.patch
PATCHFILES += 1440-media-amlogic-amvdec-add-VC-1-decoding.patch
PATCHFILES += 1441-media-amlogic-amvdec-add-AV1-decoding-on-S4.patch
PATCHFILES += 1442-media-amlogic-amvdec-add-VC-1-decoding-on-S4.patch
PATCHFILES += 1443-media-amlogic-amvdec-add-VC-1-Simple-and-Main-profiles.patch
PATCHFILES += 1444-media-amlogic-amvdec-s4-cached-input-copy.patch
PATCHFILES += 1445-media-amlogic-amvdec-s4-hevc-vmalloc-output.patch
PATCHFILES += 1446-media-amlogic-amvdec-default-hevc-am21c.patch
PATCHFILES += 1447-media-amlogic-amvdec-s4-vp9-vmalloc-output.patch
PATCHFILES += 1448-media-amlogic-amvdec-h264-recover-from-damaged-pictures.patch
PATCHFILES += 1449-media-amlogic-amvdec-s4-av1-vmalloc-output.patch
PATCHFILES += 1450-media-amlogic-amvdec-h264-keep-the-reference-list-on-a-missing-reference.patch
endif
# open tee support
PATCHFILES += 1450-tee-optee-use-the-reserved-shared-memory-pool-on-Aml.patch
PATCHFILES += 1451-tee-optee-send-the-Amlogic-boot-complete-notificatio.patch
PATCHFILES += 1452-tee-optee-ignore-unimplemented-device-enumeration-co.patch
# DI support
PATCHFILES += 1458-dt-bindings-clock-g12a-clkc-add-VPU-clkb-clock-IDs.patch
PATCHFILES += 1459-clk-meson-g12a-add-the-VPU-clkb-clock.patch
PATCHFILES += 1460-media-amlogic-add-a-video-deinterlacer-driver.patch
# g12/sm1 dtsi additions
PATCHFILES += 1500-arm64-dtsi-meson-g12-increase-dma-pool-to-384MB.patch.patch
PATCHFILES += 1501-arm64-dtsi-amlogic-g12-add-video-deinterlacer-nodes.patch
PATCHFILES += 1502-arm64-dtsi-amlogic-sm1-add-video-deinterlacer-nodes.patch
# g12/sm1 board dts additions
PATCHFILES += 1550-arm64-dts-meson-sm1-add-support-for-TX5-plus.patch
PATCHFILES += 1551-arm64-dts-meson-sm1-disable-cvbs-on-meson-sm1-ac2xx-boards.patch
PATCHFILES += 1552-arm64-dts-meson-sm1-disable-cap_highspeed-on-sdcard.patch
PATCHFILES += 1553-arm64-dts-meson-sm1-x96air-add-vfd-const-mac.patch
PATCHFILES += 1554-arm64-dts-amlogic-meson-sm1-khadas-vim3l-dec-sd-clk-add-improvements.patch
PATCHFILES += 1555-arm64-dts-meson-gxl-tx3mini-add-vfd-const-mac.patch
# s4 drivers additions
PATCHFILES += 1600-soc-amlogic-meson-gx-socinfo-add-s905x4w2y4.patch
PATCHFILES += 1601-dt-bindings-clock-meson-Add-audio-power-domain-for-S4-soc-v6.patch
PATCHFILES += 1602-dt-bindings-Asoc-axg-audio-Add-S4-audio-tocodec-v6.patch
PATCHFILES += 1603-ASoC-meson-g12a-toacodec-Add-S4-tocodec-driver-v6.patch
PATCHFILES += 1604-clk-meson-axg_audio-add-S4-support-v6.patch
PATCHFILES += 1605-ASoC-meson-add-s4-tohdmitx-control.patch
PATCHFILES += 1606-soc-amlogic-meson-clk-measure-Add-support-for.patch
PATCHFILES += 1607-drm-meson-add-s4-drm-driver-LEv9.10.2026.patch
PATCHFILES += 1608-phy-amlogic-meson-g12a-usb2-add-support-for-M.patch
PATCHFILES += 1609-net-wireless-broadcom-add-sdio-ID-43342.patch
PATCHFILES += 1610-gpu-panfrost-add-meson-s4-support.patch
PATCHFILES += 1611-thermal-amlogic-add-meson-s4-variant.patch
PATCHFILES += 1612-clk-meson-s4-peripherals-keep-the-video-clocks-runni.patch
PATCHFILES += 1613-drm-meson-venc-enable-the-S4-VPU-interrupt-clock.patch
PATCHFILES += 1614-clk-meson-s4-pll-make-the-HDMI-PLL-read-only.patch
PATCHFILES += 1615-drm-meson-rdma-use-the-S4-auto-trigger-source-regist.patch
PATCHFILES += 1616-firmware-meson_sm-add-the-secure-PLL-and-CPU-clock-s.patch
PATCHFILES += 1617-dt-bindings-clock-amlogic-s4-pll-clkc-add-the-CPU-cl.patch
PATCHFILES += 1618-clk-meson-s4-pll-add-the-CPU-clocks.patch
PATCHFILES += 1619-firmware-meson_sm-add-the-DVFS-table-index-service.patch
PATCHFILES += 1620-cpufreq-add-a-driver-for-binned-Amlogic-CPUs.patch
PATCHFILES += 1622-mmc-meson-gx-mmc-add-delay-during-poweroff.patch
PATCHFILES += 1621-mmc-meson-gx-enable-the-bus-pipeline-clock-on-T7.patch
PATCHFILES += 1623-mmc-meson-gx-add-the-S4-interface-3-tuning.patch
PATCHFILES += 1624-drm-meson-vclk-wait-for-both-S4-PLL-lock-bits-for-CV.patch
PATCHFILES += 1625-clk-meson-s4-peripherals-allow-setting-the-CEC-32k-c.patch
PATCHFILES += 1626-media-platform-meson-ao-cec-g12a-add-support-for-the.patch
PATCHFILES += 1627-drm-meson-meson_viu-fix-green-playback-with-vendor-uboot.patch
PATCHFILES += 1628-drm-meson-s4-fix-wrong-VD1-AFBC-decoder-registers.patch
# sc2 drivers additions
PATCHFILES += 1630-clk-meson-add-clock-driver-for-SC2.patch
PATCHFILES += 1631-pinctrl-meson-add-pinctrl-driver-for-SC2.patch
PATCHFILES += 1632-reset-meson-add-support-for-SC2.patch
PATCHFILES += 1633-irqchip-meson-gpio-add-support-for-SC2.patch
PATCHFILES += 1634-pmdomain-amlogic-meson-secure-pwrc-add-support-for-sc2.patch
PATCHFILES += 1635-dt-bindings-gpio-add-SC2.patch
PATCHFILES += 1636-dt-bindings-reset-add-SC2.patch
PATCHFILES += 1637-dt-bindings-pwm-add-SC2.patch
PATCHFILES += 1638-media-amlogic-amvdec-don-t-touch-a-powered-down-HEVC.patch
PATCHFILES += 1639-media-amlogic-amvdec-support-the-HEVC-front-end-cloc.patch
PATCHFILES += 1640-media-amlogic-amvdec-don-t-disable-the-HEVC-front-en.patch
PATCHFILES += 1641-media-amlogic-amvdec-add-SC2-support.patch
PATCHFILES += 1642-thermal-amlogic-Support-reading-trim_info-on-SC2.patch
PATCHFILES += 1643-media-meson-di-add-Amlogic-SC2-support.patch
# t7 drivers additions
PATCHFILES += 1650-usb-host-xhci-plat-Add-support-for-Amlogic-T7-SoC.patch
PATCHFILES += 1651-PCI-dwc-meson-Protect-PCIe-DMA-memory-on-T7.patch
PATCHFILES += 1652-clk-meson-t7-keep-the-HDMI-PLL-on.patch
PATCHFILES += 1653-pmdomain-amlogic-t7-keep-the-VPU-power-domains-on.patch
PATCHFILES += 1654-drm-meson-add-T7-VPU-support-v2.patch
PATCHFILES += 1655-drm-meson-add-the-T7-HDMI-2.1-transmitter-bridge.patch
PATCHFILES += 1656-ASoC-meson-g12a-tohdmitx-add-T7-with-the-master-cloc.patch
PATCHFILES += 1657-pwm-meson-Add-optional-bus-clock-for-S4-.patch
PATCHFILES += 1658-cpufreq-amlogic-add-T7-support.patch
PATCHFILES += 1659-dt-bindings-clock-add-the-Amlogic-T7-CPU-clock-contr.patch
PATCHFILES += 1660-clk-meson-add-the-T7-CPU-clock-controller.patch
PATCHFILES += 1661-clk-meson-t7-don-t-mark-sys_ampipe_nand-as-critical.patch
PATCHFILES += 1662-clk-meson-t7-keep-the-Ethernet-pipeline-clock-on.patch
PATCHFILES += 1663-clk-meson-t7-keep-the-MMC-APB-clock-on.patch
PATCHFILES += 1664-mmc-meson-gx-use-the-interface-3-tuning-on-T7.patch
PATCHFILES += 1665-pmdomain-amlogic-t7-keep-the-USB-SDIO-and-eMMC-domai.patch
PATCHFILES += 1666-tee-optee-use-the-reserved-shared-memory-pool-on-t7.patch
PATCHFILES += 1667-media-meson-ao-cec-g12a-add-T7-support.patch
PATCHFILES += 1668-clk-amlogic-t7-peripherals-add-VDEC-HEVC-clocks.patch
PATCHFILES += 1669-dt-bindings-clock-t7-add-VDEC-HEVC-clocks.patch
PATCHFILES += 1670-media-amvdec-add-T7-platform.patch
PATCHFILES += 1671-media-amvdec-t7-use-DOS-internal-canvas-LUT.patch
PATCHFILES += 1672-media-amvdec-t7-shadow-frames-with-byte-swap.patch
PATCHFILES += 1673-media-amvdec-t7-byte-swap-MPEG-2-output.patch
PATCHFILES += 1674-amvdec-av1-t7-program-parser-front-end-from-host.patch
PATCHFILES += 1675-amvdec-av1-t7-rpm-word-order.patch
PATCHFILES += 1676-clk-meson-t7-peripherals-add-VPU-and-VPU-CLKB-clocks.patch
PATCHFILES += 1677-media-meson-di-add-Amlogic-T7-support.patch
PATCHFILES += 1678-clk-meson-t7-peripherals-add-VAPB-clocks.patch
PATCHFILES += 1679-media-amvdec-t7-byte-swap-VC-1-output.patch
PATCHFILES += 1680-media-amvdec-T7-offer-the-VC-1-Advanced-profile-only.patch
# s6 drivers additions
PATCHFILES += 1700-clk-amlogic-add-s6-clock-controllers.patch
PATCHFILES += 1701-clk-amlogic-clk-measure-add-support-for-more-SoCs.patch
PATCHFILES += 1702-reset-amlogic-add-support-for-S6-S7-S7D.patch
PATCHFILES += 1703-pwm-amlogic-add-support-for-S7-S7D-S6.patch
PATCHFILES += 1704-drm-meson-add-Amlogic-S6-VPU-compatible.patch
PATCHFILES += 1705-drm-meson-vclk-add-Amlogic-S6-HDMI-PLL-and-analog-cl.patch
PATCHFILES += 1706-drm-meson-encoder_hdmi-convert-YCbCr-to-RGB-in-the-V.patch
PATCHFILES += 1707-drm-meson-hdmitx21-add-Amlogic-S6-PHY-support.patch
PATCHFILES += 1708-media-meson-amvdec-add-Amlogic-S6-support.patch
PATCHFILES += 1709-thermal-amlogic-add-Amlogic-S6-support.patch
PATCHFILES += 1710-cpufreq-amlogic-add-Amlogic-S6-support.patch
PATCHFILES += 1711-phy-amlogic-add-Amlogic-S6-USB2-USB3-PHY-driver.patch
PATCHFILES += 1712-usb-xhci-plat-add-Amlogic-S6-CRG-xHCI-support.patch
PATCHFILES += 1713-tee-optee-use-the-reserved-shared-memory-pool-on-s6.patch
PATCHFILES += 1714-media-meson-di-add-Amlogic-S6-support.patch
PATCHFILES += 1716-media-amvdec-S6-offer-the-VC-1-Advanced-profile-only.patch
# s7 drivers additions
PATCHFILES += 1730-dt-bindings-clock-add-Amlogic-S7-PLL-clock-controlle.patch
PATCHFILES += 1731-dt-bindings-clock-add-Amlogic-S7-peripherals-clock-c.patch
PATCHFILES += 1732-clk-meson-add-Amlogic-S7-PLL-clock-controller-driver.patch
PATCHFILES += 1733-clk-meson-add-Amlogic-S7-peripherals-clock-controlle.patch
PATCHFILES += 1736-net-mdio-mux-meson-g12a-add-support-for-Amlogic-S7.patch
PATCHFILES += 1738-mmc-meson-gx-add-amlogic-tx-phase-property.patch
PATCHFILES += 1739-drm-meson-add-Amlogic-S7-VPU-and-HDMI-support.patch
PATCHFILES += 1740-media-amvdec-add-Amlogic-S7-support.patch
PATCHFILES += 1741-tee-optee-use-the-reserved-shared-memory-pool-on-s7.patch
PATCHFILES += 1741-clk-scmi-support-the-clock-critical-property.patch
PATCHFILES += 1742-thermal-amlogic-add-S7-support.patch
PATCHFILES += 1743-phy-amlogic-s6-usb-add-S7-USB2-PHY-support.patch
PATCHFILES += 1744-phy-amlogic-s6-usb-do-not-claim-the-shared-trim-regi.patch
PATCHFILES += 1745-usb-xhci-plat-add-Amlogic-S7-support.patch
PATCHFILES += 1746-media-amvdec-s7-do-not-swap-the-AV1-RPM-block.patch
PATCHFILES += 1747-net-stmmac-dwmac-meson8b-add-support-for-Amlogic-S7.patch
PATCHFILES += 1748-media-meson-di-add-Amlogic-S7-support.patch
PATCHFILES += 1750-media-amvdec-S7-offer-the-VC-1-Advanced-profile-only.patch
PATCHFILES += 1751-mmc-meson-gx-enable-resampling-for-SD-high-speed-on-.patch
# di for gxkl/gxm
PATCHFILES += 1780-dt-bindings-clock-gxbb-clkc-add-VPU-CLKB-clock-IDs.patch
PATCHFILES += 1781-clk-meson-gxbb-add-VPU-CLKB-clocks.patch
PATCHFILES += 1782-media-meson-di-poll-either-stage-and-make-the-post-i.patch
PATCHFILES += 1783-media-meson-di-keep-the-VPU-interrupt-clock-running.patch
PATCHFILES += 1784-media-meson-di-add-Amlogic-GXL-and-GXM-support.patch
# s4 dtsi additions
PATCHFILES += 1800-arm64-dtsi-meson-s4-Add-USB2-support.patch
PATCHFILES += 1801-arm64-dtsi-amlogic-Add-Amlogic-S4-Audio-v6.patch
PATCHFILES += 1802-arm64-dtsi-amlogic-add-Amlogic-S4-hdmi-audio.patch
PATCHFILES += 1803-arm64-dtsi-amlogic-s4-add-drm-support-v2.patch
PATCHFILES += 1804-arm64-dtsi-amlogic-s4-add-gpu-support.patch
PATCHFILES += 1806-arm64-dtsi-amlogic-s4-add-cpu_dvfs_temp_sensor-support.patch
PATCHFILES += 1807-arm64-dtsi-amlogic-s4-pwm-emmc-fixes.patch
PATCHFILES += 1808-arm64-dtsi-amlogic-s4-add-video-decoder.patch
PATCHFILES += 1809-arm64-dtsi-amlogic-meson-s4-add-AO-CEC-B-node.patch
PATCHFILES += 1810-arm64-dtsi-amlogic-meson-s4-add-HDMI-TX-CEC-pinctrl-g.patch
PATCHFILES += 1811-arm64-dtsi-amlogic-s4-add-video-deinterlacer-nodes.patch
# sc2 dtsi additions
PATCHFILES += 1830-arm64-dtsi-amlogic-sc2-add-initial-dtsi.patch
PATCHFILES += 1831-arm64-dtsi-amlogic-meson-sc2-add-video-deinterlacer-nodes.patch
# t7 dtsi additions
PATCHFILES += 1850-arm64-dtsi-amlogic-t7-add-eth-usb-hdmi-audio-ths-dvfs.patch
PATCHFILES += 1851-arm64-dtsi-amlogic-t7-add-vdec-nodes.patch
PATCHFILES += 1852-arm64-dtsi-meson-t7-add-gpu-dfs.patch
PATCHFILES += 1853-arm64-dtsi-amlogic-t7-add-video-deinterlacer-node.patch
PATCHFILES += 1854-arm64-dtsi-amlogic-t7-add-VPU-and-VAPB-clocks-to-the-VPU-node.patch
# s6 dtsi additions
PATCHFILES += 1870-arm64-dtsi-amlogic-s6-add-clocks-reset-pinmux-and-per.patch
PATCHFILES += 1871-arm64-dtsi-amlogic-s6-add-VPU-and-HDMI-TX.patch
PATCHFILES += 1872-arm64-dtsi-amlogic-s6-add-video-decoder-node.patch
PATCHFILES += 1873-arm64-dtsi-amlogic-s6-move-canvas-LUT-to-the-DMC-wind.patch
PATCHFILES += 1874-arm64-dtsi-amlogic-s6-add-HDMI-CEC-AO-CEC-B.patch
PATCHFILES += 1875-arm64-dtsi-amlogic-s6-add-audio-blocks-and-HDMI-audio.patch
PATCHFILES += 1876-arm64-dtsi-amlogic-s6-add-temperature-sensors-thermal.patch
PATCHFILES += 1877-arm64-dtsi-amlogic-s6-use-the-binned-CPU-OPP-driver.patch
PATCHFILES += 1878-arm64-dtsi-amlogic-s6-add-USB-support.patch
PATCHFILES += 1879-arm64-dts-amlogic-s6-add-the-hdmitx-sys-clock-to-the.patch
PATCHFILES += 1880-arm64-dtsi-amlogic-s6-add-video-deinterlacer-nodes.patch
# s7 dtsi additions
PATCHFILES += 1885-arm64-dts-amlogic-s7-add-clock-controllers.patch
PATCHFILES += 1886-arm64-dts-amlogic-s7-add-MMC-controllers.patch
PATCHFILES += 1887-arm64-dts-amlogic-s7-add-ethernet.patch
PATCHFILES += 1888-arm64-dts-amlogic-s7-add-VPU-and-HDMI-transmitter.patch
PATCHFILES += 1889-arm64-dts-amlogic-s7-add-audio-controllers.patch
PATCHFILES += 1890-arm64-dts-amlogic-s7-add-Mali-GPU.patch
PATCHFILES += 1891-arm64-dts-amlogic-s7-add-video-decoder.patch
PATCHFILES += 1892-arm64-dts-amlogic-s7-add-HDMI-CEC-controller.patch
PATCHFILES += 1893-arm64-dts-amlogic-s7-add-SCMI-clocks-and-CPU-OPP-tab.patch
PATCHFILES += 1894-arm64-dtsi-amlogic-s7-add-optee-node.patch
PATCHFILES += 1894-arm64-dts-amlogic-s7-add-temperature-sensor-and-ther.patch
PATCHFILES += 1895-arm64-dts-amlogic-s7-add-USB-controllers-and-PHYs.patch
PATCHFILES += 1896-arm64-dts-amlogic-s7-add-IR-receiver.patch
PATCHFILES += 1898-arm64-dts-amlogic-s7-use-the-S7-ethernet-glue-compat.patch
PATCHFILES += 1899-arm64-dts-amlogic-s7-add-video-deinterlacer-node.patch
# s4 board dts additions
PATCHFILES += 1900-arm64-dts-amlogic-meson-s4-s805x2-aq222-add-audio.patch
PATCHFILES += 1901-arm64-dts-amlogic-meson-s4-s805x2-aq222-add-drm.patch
PATCHFILES += 1902-arm64-dts-amlogic-meson-s4-add-AP201-Ref-Board.patch
PATCHFILES += 1904-arm64-dts-amlogic-meson-s4-add-khadas-vim1s-board.patch
PATCHFILES += 1906-arm64-dts-amlogic-meson-s4-khadas-1s-add-cpu-dfvs.patch
PATCHFILES += 1908-arm64-dts-amlogic-meson-s4-s905y4-khadas-vim1s-enabl.patch
PATCHFILES += 1909-arm64-dts-amlogic-add-dts-for-tv98-tvbox.patch
PATCHFILES += 1910-arm64-dts-amlogic-add-dts-for-tanix_w2-tvbox.patch
# sc2 board dts additions
PATCHFILES += 1950-arm64-dts-amlogic-meson-sc2-add-s905x4-ah212-board.patch
PATCHFILES += 1951-arm64-dts-amlogic-add-dts-for-x96-max-ultra-plus-tvbox.patch
PATCHFILES += 1952-arm64-dts-meson-sc2-add-rbox-hk1-tvbox.patch
# t7 board dts additions
PATCHFILES += 1970-arm64-dts-t7-vim4-improvements.patch
PATCHFILES += 1971-arm42-dts-vim4-enable-vdec.patch
# s6 board additions
PATCHFILES += 1980-arm64-dts-amlogic-add-s905x5-bl201-board.patch
# s7 board additions
PATCHFILES += 1991-arm64-dts-amlogic-add-Tanix-TX5.patch
endif
#------------------------------------------------------------

ifeq (1,1)
#-- Allwinner H6 patches -----------------------------------------
# h6 drivers additions
PATCHFILES += 2000-rtc-sun6i-Allow-RTC-wakeup-after-shutdown.patch
PATCHFILES += 2001-firmware-arm_scpi-Support-unidirectional-mailbox-cha.patch
PATCHFILES += 2002-drv-clk-gate-add-regmap-gate-support.patch
PATCHFILES += 2003-drv-mfd-ac200-add-support.patch
PATCHFILES += 2004-drv-mfd-ac200-add-ephy-syscon.patch
PATCHFILES += 2005-drivers-h616-wip-add-usb-emac2-support.patch
PATCHFILES += 2008-pwm-Add-Allwinner-s-D1-T113-S3-R329-SoCs-PWM-support.patch
PATCHFILES += 2009-pwm-sun20i-modify-for-h616-support.patch
PATCHFILES += 2010-pwm-sun20i-Add-support-for-bypass.patch
PATCHFILES += 2011-net-wireless-add-xr819-support-07072021.patch
# drm 
PATCHFILES += 2014-clk-sunxi-ng-de2-Fix-Display-Engine-3.3-definitions.patch
PATCHFILES += 2015-clk-sunxi-ng-de2-Export-register-regmap-for-DE33.patch
PATCHFILES += 2016-drm-sun4i-Add-support-for-DE33-CSC.patch
PATCHFILES += 2017-drm-sun4i-vi_layer-Limit-formats-for-DE33.patch
PATCHFILES += 2018-drm-sun4i-Add-planes-driver.patch
PATCHFILES += 2019-drm-sun4i-switch-DE33-to-new-bindings.patch
# other fixes
PATCHFILES += 2025-asoc-sun4i-i2s-WiP-multi-channel.patch
PATCHFILES += 2030-drm-dw-hdmi-cec-sleep-100ms-on-error.patch
PATCHFILES += 2031-mmc-sunxi-fix-unusuable-eMMC-on-some-H6-boards-by-di.patch
PATCHFILES += 2032-bluetooth-btrtl-add-hci-ver-rtl8822cs.patch
PATCHFILES += 2033-h6-add-sun50i-di-deinterlace-WiP.patch
PATCHFILES += 2034-Revert-drm-sun4i-dw-hdmi-Fix-ddc-en-GPIO-consumer-co.patch
PATCHFILES += 2050-media-cedrus-Don-t-CPU-map-source-buffers.patch
ifeq (1,1)
PATCHFILES += 2052-media-cedrus-Add-VC-1-decoding-support.patch
PATCHFILES += 2053-media-cedrus-vc1-program-EPHS-before-consuming-the-b.patch
PATCHFILES += 2054-media-cedrus-vc1-fix-the-MVMODE-hardware-code-mappin.patch
PATCHFILES += 2055-media-cedrus-vc1-Advertise-whole-source-buffer-to-th.patch
PATCHFILES += 2056-media-cedrus-vc1-Skip-the-picture-header-24-bits-at-.patch
PATCHFILES += 2057-media-cedrus-vc1-Fix-interlaced-field-IC-backup-luma.patch
PATCHFILES += 2058-media-cedrus-vc1-increase-MV-buffer-size-to-112KB.patch
PATCHFILES += 2059-media-cedrus-vc1-single-contiguous-aux-buffer-alloca.patch
PATCHFILES += 2060-media-cedrus-vc1-BITS_LEN-from-slice-bit_size-raw_co.patch
PATCHFILES += 2061-media-cedrus-vc1-INTENCOMP-I-frame-self-ref-ts-0-fix.patch
PATCHFILES += 2062-media-cedrus-vc1-reject-Main-profile-intensity-compe.patch
PATCHFILES += 2063-media-cedrus-vc1-fix-field-intensity-compensation-sl.patch
PATCHFILES += 2064-media-cedrus-vc1-take-the-reference-state-from-the-p.patch
PATCHFILES += 2065-media-cedrus-vc1-start-the-bit-reader-after-the-Adva.patch
endif
# h6 dtsi additions
PATCHFILES += 2300-arm64-dtsi-allwinner-h6-Protect-SCP-clock.patch
PATCHFILES += 2301-arm64-dtsi-allwinner-h6-Add-SCPI-protocol.patch
PATCHFILES += 2302-arm64-dtsi-allwinner-h6-dtsi-add-sound-node.patch
PATCHFILES += 2304-arm64-dtsi-allwinner-h6-add-ac200-nodes.patch
# h6 board dts additions
PATCHFILES += 2305-arm64-dts-allwinner-gs1-fixes.patch
PATCHFILES += 2306-arm64-dts-allwinner-tanix-tx6-additions.patch
PATCHFILES += 2307-arm64-dts-allwinner-add-Eeachlink-H6-Mini.patch
PATCHFILES += 2308-arm64-dts-allwinner-opi3-fixes.patch
PATCHFILES += 2309-arm64-dts-allwinner-h6-add-deinterlace-node.patch
PATCHFILES += 2310-arm64-dts-allwinner-add-orangepi-3-lts.patch
# h616 drivers additions
PATCHFILES += 2401-drivers-thermal-allwinner-add-h616-ths-support.patch
PATCHFILES += 2403-soc-sunxi-sram-Add-SRAM-C1-H616-handling.patch
# drm
PATCHFILES += 2405-drm-sun4i-Add-support-for-H616-TCON-TOP.patch
PATCHFILES += 2406-drm-sun4i-tcon-Add-support-for-R40-LCD.patch
PATCHFILES += 2407-drm-sun4i-Add-H616-TCON-TV-support.patch
PATCHFILES += 2408-drm-sun4i-Add-support-for-H616-HDMI-PHY.patch
PATCHFILES += 2409-drm-sun4i-Add-compatible-for-H616-display-engine.patch
# audio
PATCHFILES += 2410-sound-soc-sunxi-add-codec-driver-for-h616.patch
PATCHFILES += 2411-sound-soc-add-sunxi_v2-for-h616-ahub.patch
PATCHFILES += 2412-sound-soc-sunxi-hack-to-fix-oops-on-cards-caps-query.patch
# other fixes
PATCHFILES += 2413-net-wireless-add-uwe5622-support-v20231020.patch
PATCHFILES += 2414-clk-sunxi-ng-ccu-sun6i-rtc-fix-32k-clk.patch
PATCHFILES += 2415-clk-sunxi-ng-ccu-hack-fix-too-slow-hdmi-audio.patch
PATCHFILES += 2416-regulator-add-mmc-high-speed-SD-UHS-modes-support.patch
PATCHFILES += 2418-drv-rtc-sun6i-add-support-rtc-without-external-losc.patch
PATCHFILES += 2419-mmc-pwrseq_simple-fix-add-support-for-one-reset-control.patch
PATCHFILES += 2429-drivers-staging-media-sunxi-cedrus-add-H616-variant.patch
PATCHFILES += 2431-iommu-sun50i-support-DRAM-above-the-32-bit-boundary.patch
# h616 cedrus improvements (vp9 ,etc)
ifeq (1,1)
PATCHFILES += 2433-media-cedrus-Add-VP9-decoding-support.patch
PATCHFILES += 2434-media-cedrus-Add-P010-capture-format-and-shared-10-b.patch
PATCHFILES += 2435-media-cedrus-Add-VP9-P010-output-support.patch
PATCHFILES += 2436-media-cedrus-Add-H265-P010-output-support.patch
PATCHFILES += 2437-media-cedrus-Name-H616-VP9-mode-register-bits.patch
PATCHFILES += 2438-media-Add-NV12-and-P010-AFBC-compressed-formats.patch
PATCHFILES += 2439-media-cedrus-add-format-filtering-based-on-depth-and.patch
PATCHFILES += 2440-media-cedrus-Filter-P010-by-depth-like-AFBC-formats.patch
PATCHFILES += 2441-media-cedrus-Implement-AFBC-YUV420-output-for-VP9.patch
endif
# DI support
PATCHFILES += 2450-media-sunxi-Add-Allwinner-DI300-deinterlace-driver.patch
# h616 dtsi additions
PATCHFILES += 2500-arm64-dtsi-allwinner-h616-Add-display-pipeline.patch
PATCHFILES += 2501-arm64-dtsi-allwinner-h616-Add-hdmi-audio.patch
PATCHFILES += 2502-arm64-dtsi-allwinner-h616.dtsi-add-emac1.patch
PATCHFILES += 2503-arm64-dtsi-allwinner-h616.dtsi-add-cpu-gpu-dvfs-opp.patch
PATCHFILES += 2505-arm64-dtsi-allwinner-h616.dtsi-fix-x96q-failing-mmc3.patch
PATCHFILES += 2506-arm64-dtsi-allwinner-h616.dtsi-enable-highspeedx-on-mmc0.patch
PATCHFILES += 2507-arm64-dtsi-allwinner-h616-add-PWM-nodes.patch
PATCHFILES += 2508-arm64-dtsi-allwinner-h616.dtsi-add-i2c-uart-pinctrl.patch
PATCHFILES += 2509-arm64-dtsi-allwinner-h616-add-ac300-network.dtsi.patch
PATCHFILES += 2512-arm64-dtsi-allwinner-h616-add-video-engine.patch
PATCHFILES += 2513-arm64-dtsi-allwinner-h616-Add-deinterlace-node.patch
# h616 board dts additions
PATCHFILES += 2600-arm64-dts-allwinner-h616-opi-zero23-improvements.patch
PATCHFILES += 2601-arm64-dts-allwinner-h616-add-Tanix-TX6s-TVbox.patch
PATCHFILES += 2602-arm64-dts-allwinner-h616-add-Tanix-TX6s-axp313-TVbox.patch
PATCHFILES += 2603-arm64-dts-allwinner-h313-add-x96q-TVbox.patch
PATCHFILES += 2604-arm64-dts-allwinner-h313-add-x96q-lpddr3-TVbox.patch
PATCHFILES += 2605-arm64-dts-allwinner-h618-add-vontar-h618-TVbox.patch
PATCHFILES += 2606-arm64-dts-allwinner-h618-improve-opi-2w.patch
PATCHFILES += 2607-arm64-dts-allwinner-h313-improve-tanix-tx1.patch
PATCHFILES += 2608-arm64-dts-allwinner-h313-add-x96q-v5.1-TVbox.patch
PATCHFILES += 2609-arm64-dts-allwinner-h616-add-pendoo-x12pro-tvbox.patch
PATCHFILES += 2610-arm64-dts-allwinner-h618-improve-transpeed-8k618-tvbox.patch
PATCHFILES += 2611-arm64-dts-allwinner-h313-h616-h618-add-cpu-overclock-via-overlays.patch
PATCHFILES += 2612-arm64-dts-allwinner-h313-h616-h618-add-gpu-overclock-via-overlays.patch
# a523 drivers additions
PATCHFILES += 2700-axp20x-HACK-mfd-and-multiple-axp-on-the-bus.patch
PATCHFILES += 2701-regulator-axp20x-force-polyphase-setup-for-axp323.patch
PATCHFILES += 2702-thermal-drivers-sun8i-add-initial-support-for-ths-v2.patch
PATCHFILES += 2703-add-initial-cpufreq-support.patch
PATCHFILES += 2704-net-drivers-stmmac-add-25M-phy-clock-support.patch
PATCHFILES += 2705-clk-sunxi-ng-ccu-sun55i-make-mmc-high-speed-working.patch
# hdmi
PATCHFILES += 2720-drm-sun4i-planes-Add-A523-plane-driver-compatible.patch
PATCHFILES += 2721-drm-sun4i-mixer-Add-A523-mixer-compatible.patch
PATCHFILES += 2722-drm-sun4i-tcon-top-Add-A523-TCON-TOP-support.patch
PATCHFILES += 2723-drm-sun4i-tcon-Add-A523-TCON-LCD-and-TV-compatibles.patch
PATCHFILES += 2724-drm-sun4i-Add-A523-HDMI-PHY-driver.patch
PATCHFILES += 2725-drm-sun4i-Add-A523-dw-hdmi-compatible.patch
PATCHFILES += 2726-drm-sun4i-Add-compatible-for-A523-display-engine.patch
PATCHFILES += 2727-drm-sun4i-planes-Defer-probe-until-mapping-regmap-is.patch
PATCHFILES += 2728-drm-sun4i-tcon-top-Program-DE35-DE-to-TCON-mux-on-A5.patch
PATCHFILES += 2729-clk-sunxi-ng-a523-Keep-IOMMU-clock-running.patch
PATCHFILES += 2730-media-cedrus-Add-A523-support.patch
PATCHFILES += 2731-drm-sun4i-tcon-Don-t-set-HDMI-pad-select-on-A523-TCON-TV.patch
PATCHFILES += 2732-drm-sun4i-mixer-Add-pixel-blend-mode-property.patch
# var additions
PATCHFILES += 2740-net-phy-Add-Maxio-MAE0621A-support.patch
# di support
PATCHFILES += 2741-media-sun50i-di300-Add-A523-support.patch
# a523 dtsi additions
PATCHFILES += 2800-arm64-dtsi-allwinner-add-gmac1-fixup-gmac0-in-a523.patch
PATCHFILES += 2801-arm64-dtsi-allwinner-add-ths-support-v2.patch
PATCHFILES += 2802-arm64-dtsi-allwinner-add-cpufreq-support.patch
PATCHFILES += 2803-arm64-dtsi-allwinner-a523-Add-display-pipeline.patch
PATCHFILES += 2804-arm64-dtsi-allwinner-a523-Add-HDMI-audio.patch
PATCHFILES += 2805-arm64-dtsi-allwinner-a523-Add-video-engine.patch
PATCHFILES += 2806-arm64-dtsi-allwinner-a523-fix-EPHY-25MHz-clock-fanout-pins.patch
PATCHFILES += 2807-arm64-dtsi-allwinner-a523-add-gpu-dvfs.patch
PATCHFILES += 2808-arm64-dtsi-allwinner-a523-add-cpu-dvfs-energy-models.patch
PATCHFILES += 2809-arm64-dtsi-allwinner-a523-Add-deinterlacer.patch
# a523 board dts additions
PATCHFILES += 2900-arm64-dts-allwinner-h728-x96q-pro-plus-improvements.patch
PATCHFILES += 2901-arm64-dts-allwinner-t527-orangepi-4a-dts-improvements.patch
PATCHFILES += 2902-arm64-dts-allwinner-a527-Radxa-A5E-improvements.patch
#------------------------------------------------------------
endif

ifeq (1,1)
#-- Rockchip 33x patches -----------------------------------------
# rk33xx drivers additions
PATCHFILES += 3000-media-rockchip-Add-Rockchip-IEP-deinterlace-driver.patch
PATCHFILES += 3001-drm-rockchip-vop-add-immutable-zpos-property-fix-z-order.patch
PATCHFILES += 3002-drm-rockchip-vop2-rk356x-reorder-wins-fix-osd-in-drm-planes.patch
PATCHFILES += 3003-phy-rockchip-phy-add-rockchip-inno-usb3.patch
# drm: bridge: dw_hdmi: Misc enable/disable, CEC and EDID cleanup
# https://patchwork.kernel.org/project/linux-rockchip/list/?series=1077110
PATCHFILES += 3010-drm-bridge-dw_hdmi-Disable-scrambler-feature-when-not-supported.patch
PATCHFILES += 3011-drm-bridge-dw_hdmi-Only-notify-connected-status-on-HPD-interrupt.patch
PATCHFILES += 3012-drm-bridge-dw_hdmi-Call-poweron-poweroff-from-atomic-enable-disable.patch
PATCHFILES += 3013-drm-bridge-dw_hdmi-Use-passed-mode-instead-of-stored-previous_mode.patch
PATCHFILES += 3014-drm-bridge-dw_hdmi-Fold-poweron-and-setup-functions.patch
PATCHFILES += 3015-drm-bridge-dw_hdmi-Remove-previous_mode-and-mode_set.patch
PATCHFILES += 3016-drm-bridge-dw_hdmi-Invalidate-CEC-phys-addr-from-connector-detect.patch
PATCHFILES += 3017-drm-bridge-dw_hdmi-Remove-cec_notifier_mutex.patch
PATCHFILES += 3018-drm-bridge-dw_hdmi-Use-delayed_work-to-debounce-hotplug-event.patch
PATCHFILES += 3019-drm-bridge-dw_hdmi-Use-drm_connector_helper_hpd_irq_event.patch
PATCHFILES += 3020-drm-bridge-dw_hdmi-Extract-dw_hdmi_connector_status_update.patch
PATCHFILES += 3021-drm-bridge-dw_hdmi-Use-dw_hdmi_connector_status_update.patch
# rk33xx dtsi additions
PATCHFILES += 3200-arm64-dtsi-rockchip-rk3328-enable-dwc3simple-for-usb-boot.patch
PATCHFILES += 3201-arm64-dtsi-rockchip-rk3399-enable-dwc3simple-for-usb-boot.patch
PATCHFILES += 3202-arm64-dtsi-rockchip-rk3399-rise-alert-crit-cpu-temps.patch
PATCHFILES += 3203-arm64-dtsi-rockchip-rk3328-rk3399-add-soft-reset.patch
PATCHFILES += 3204-phy-rockchip-phy-add-rockchip-inno-usb3.patch
PATCHFILES += 3205-arm64-dts-rockchip-rk3399-add-the-IEP-deinterlacer-node.patch
PATCHFILES += 3206-arm64-dts-rockchip-rk3328-add-the-IEP-deinterlacer-node.patch
# rk33xx board dts additions
PATCHFILES += 3300-arm64-dts-rockchip-var-fixes-from-libreelec.patch
PATCHFILES += 3301-arm64-dts-rockchip-beelink-a1-enable-openvfd.patch
PATCHFILES += 3302-arm64-dts-rockchip-beelink-a1-bump-cpu-gpu-freqs.patch
PATCHFILES += 3303-arm64-dts-rockchip-beelink-a1-limit-sdmmc-clk-to-35MHz.patch
PATCHFILES += 3304-arm64-dts-rockchip-beelink-a1-limit-emmc-speed-to-fix-emmc-booting.patch
PATCHFILES += 3305-arm64-dts-rockchip-rk3328-enable-inno-usb3-on-various-boards.patch
PATCHFILES += 3306-arm64-dts-rockchip-rk3399-radxa-rockpi-bc-remove-wifi-compatible.patch
PATCHFILES += 3307-arm64-dts-rockchip-rk33xx-set-userled-to-mmc.patch
PATCHFILES += 3308-arm64-dts-rockchip-rk3399-add-orangepi-4-and-4-lts.patch
PATCHFILES += 3309-arm64-dts-rockchip-rk33xx-add-eth-wifi-aliases.patch
PATCHFILES += 3310-arm64-dts-rockchip-rk3399-orangepi-4-lts-add-fan-support.patch
PATCHFILES += 3311-arm64-dts-rockchip-rk3328-rk3566-add-cpu-gpu-overclock-overlays.patch
#-- Rockchip 35x patches -----------------------------------------
# rk35xx drivers additions
PATCHFILES += 3400-Enable-rk356x-PCIe-controller.patch
PATCHFILES += 3401-net-wireless-backport-aic8800-sdio-v2026_0123_5f7be68d-mm2.patch
PATCHFILES += 3402-net-wireless-backport-aic8800-usb-v2026_0123_5f7be68d-mm2.patch
PATCHFILES += 3403-math.h-add-DIV_ROUND_UP_NO_OVERFLOW.patch
PATCHFILES += 3404-clk-divider-Fix-divisor-masking-on-64-bit-platforms.patch
PATCHFILES += 3405-clk-composite-replace-open-coded-abs_diff.patch
PATCHFILES += 3407-net-ethernet-add-yt6801-gige-pcie-controller.patch
PATCHFILES += 3408-net-phy-realtek-Reset-after-clock-enable.patch
PATCHFILES += 3409-net-phy-realtek-re-init-after-reset.patch
# drm enhacements from collabora rockchip-devel tree 14.09.2026
# phy
PATCHFILES += 3420-phy-rockchip-inno-usb2-add-soft-vbusvalid-control.patch
PATCHFILES += 3427-phy-rockchip-usbdp-Keep-clocks-running-on-PHY-re-ini.patch
PATCHFILES += 3428-phy-rockchip-usbdp-Amend-SSC-modulation-deviation.patch
PATCHFILES += 3429-phy-rockchip-usbdp-Fix-LFPS-detect-threshold-control.patch
PATCHFILES += 3433-phy-rockchip-usbdp-Rename-DP-lane-functions.patch
PATCHFILES += 3434-phy-rockchip-usbdp-Use-FIELD_PREP_WM16_CONST.patch
PATCHFILES += 3435-phy-rockchip-usbdp-Cleanup-DP-lane-selection-functio.patch
PATCHFILES += 3436-phy-rockchip-usbdp-Register-DP-aux-bridge.patch
PATCHFILES += 3439-phy-rockchip-usbdp-Re-init-the-PHY-on-orientation-ch.patch
PATCHFILES += 3440-phy-rockchip-usbdp-Factor-out-lane_mux_sel-setup.patch
PATCHFILES += 3442-phy-rockchip-usbdp-Use-guard-functions-for-mutex.patch
PATCHFILES += 3444-phy-rockchip-usbdp-Add-some-extra-debug-messages.patch
PATCHFILES += 3448-phy-core-add-notifier-infrastructure.patch
PATCHFILES += 3449-phy-rockchip-usbdp-Add-phy-reset-notification-suppor.patch
PATCHFILES += 3450-phy-rockchip-usbdp-Drop-EPROBE_DEFER-hack.patch
PATCHFILES += 3451-phy-rockchip-usbdp-Rename-mode-to-hw_mode.patch
PATCHFILES += 3452-phy-rockchip-usbdp-Fix-power-state-handling.patch
PATCHFILES += 3453-phy-rockchip-usbdp-Re-init-PHY-on-mux-change.patch
PATCHFILES += 3454-phy-rockchip-usbdp-Add-USB-C-state-without-DP-enable.patch
# drm
PATCHFILES += 3460-MERGED-drm-bridge-synopsys-dw-dp-Remove-redundant-de.patch
PATCHFILES += 3461-MERGED-drm-scdc-helper-Don-t-use-ssize_t-return-type.patch
PATCHFILES += 3462-MERGED-drm-scdc-helper-Add-scdc_status-debugfs-entry.patch
PATCHFILES += 3463-MERGED-drm-scdc-helper-Implement-parsing-and-printin.patch
PATCHFILES += 3464-MERGED-drm-debugfs-Move-HDMI-debugfs-registration-to.patch
PATCHFILES += 3465-MERGED-drm-display-hdmi-state-helper-Init-SCDC-debug.patch
PATCHFILES += 3466-MERGED-drm-bridge-dw-hdmi-qp-use-drm_hdmi_acr_get_n_.patch
PATCHFILES += 3467-drm-rockchip-vop2-Add-clock-rate-mode-check.patch
PATCHFILES += 3468-drm-bridge-synopsys-dw-dp-Register-DP-AUX-on-bridge-.patch
PATCHFILES += 3469-drm-bridge-synopsys-dw-dp-Fix-incorrect-resource-lif.patch
PATCHFILES += 3470-drm-bridge-synopsys-dw-dp-Fix-error-handling-for-DP-.patch
PATCHFILES += 3471-drm-bridge-synopsys-dw-dp-Document-missing-reset-lin.patch
PATCHFILES += 3472-drm-bridge-synopsys-dw-dp-Add-missing-mutex-cleanups.patch
PATCHFILES += 3473-drm-bridge-synopsys-dw-dp-Fix-AUX-transfer-timeout-r.patch
PATCHFILES += 3474-drm-bridge-synopsys-dw-dp-Fix-support-for-short-I2C-.patch
PATCHFILES += 3475-drm-bridge-synopsys-dw-dp-Free-output_fmts-when-none.patch
PATCHFILES += 3476-drm-bridge-synopsys-dw-dp-Support-MEDIA_BUS_FMT_FIXE.patch
PATCHFILES += 3477-drm-bridge-synopsys-dw-dp-Add-follow-up-bridge-suppo.patch
PATCHFILES += 3478-drm-bridge-Add-out-of-band-HPD-notify-handler.patch
PATCHFILES += 3479-drm-bridge-synopsys-dw-dp-Support-software-triggered.patch
PATCHFILES += 3480-drm-rockchip-dw_dp-Implement-out-of-band-HPD-handlin.patch
PATCHFILES += 3481-drm-bridge-synopsys-dw-dp-Add-Runtime-PM-support.patch
PATCHFILES += 3482-drm-rockchip-dw_dp-Add-runtime-PM-support.patch
PATCHFILES += 3483-drm-rockchip-dw_dp-Add-system-PM-support.patch
PATCHFILES += 3484-drm-bridge-synopsys-dw-dp-Protect-sdp_reg_bank-from-.patch
PATCHFILES += 3485-drm-bridge-synopsys-dw-dp-Drop-useless-reservation-o.patch
PATCHFILES += 3486-drm-bridge-synopsys-dw-dp-Clear-only-enabled-SDPs-on.patch
PATCHFILES += 3487-drm-bridge-synopsys-dw-dp-Use-regmap_set_bits-in-dw_.patch
PATCHFILES += 3488-drm-bridge-synopsys-dw-dp-Add-audio-support.patch
PATCHFILES += 3489-drm-bridge-aux-hpd-bridge-Add-drm_dev_has_dp_hpd_bri.patch
PATCHFILES += 3490-drm-bridge-Implement-generic-USB-Type-C-DP-HPD-bridg.patch
PATCHFILES += 3491-drm-display-Add-soft-depend-for-aux-hpd-typec-dp-bri.patch
PATCHFILES += 3492-drm-rockchip-Select-SND_SOC_HDMI_CODEC-for-ROCKCHIP_.patch
PATCHFILES += 3493-drm-rockchip-Select-SND_SOC_HDMI_CODEC-for-ROCKCHIP_.patch
PATCHFILES += 3494-drm-connector-Cache-out-of-band-hotplug-events.patch
# usbdp
PATCHFILES += 3540-usb-dwc3-rockchip-introduce-glue-driver.patch
PATCHFILES += 3541-usb-dwc3-core-add-post-PHY-registration-hook-for-pla.patch
PATCHFILES += 3542-usb-dwc3-rockchip-support-PHY-reset-notifications.patch
PATCHFILES += 3543-usb-dwc3-rockchip-fix-USB-C-reconnect-in-gadget-mode.patch
PATCHFILES += 3544-usb-typec-tcpm-Also-use-SNK_WAIT_CAPABILITIES_TIMEOU.patch
PATCHFILES += 3545-usb-typec-tcpm-log-when-VDM-AMS-state-machine-is-can.patch
PATCHFILES += 3546-usb-typec-tcpm-allocate-pd_list-entries-non-device-m.patch
PATCHFILES += 3547-usb-typec-tcpm-add-device-managed-port-registration.patch
PATCHFILES += 3548-usb-typec-fusb302-Switch-to-device-managed-resources.patch
PATCHFILES += 3549-usb-typec-fusb302-rename-init_gpio-into-fusb302_init.patch
PATCHFILES += 3550-usb-typec-fusb302-move-gpio_int_n-into-function-loca.patch
PATCHFILES += 3551-usb-typec-fusb302-rework-gpio_int_n_irq-handling.patch
PATCHFILES += 3552-usb-typec-fusb302-drop-custom-gpio-interrupt-logic.patch
PATCHFILES += 3553-usb-typec-fusb302-drop-explicit-DRM-DP-HPD-bridge-su.patch
PATCHFILES += 3555-usb-typec-mux-initialize-mux-switch-array.patch
# misc additions
PATCHFILES += 3559-media-rkvdec-fix-PM-runtime-teardown-ordering-in-remove.patch
PATCHFILES += 3560-mmc-sdhci-of-dwcmshc-Reduce-clock-reduction-print-le.patch
PATCHFILES += 3561-drm-rockchip-vop2-rk3588-reorder-wins-fix-kodi-playback-in-drm-planes.patch
PATCHFILES += 3562-drm-rockchip-set-dma-mask-to-64-bit.patch
PATCHFILES += 3565-media-rkvdec-remove-vb2_is_busy-check-in-rkvdec_s_ct.patch
PATCHFILES += 3566-media-v4l2-core-Initialize-h264-frame_mbs_only_flag-as-1.patch
PATCHFILES += 3568-mfd-khadas-mcu-add-edge2-support.patch
PATCHFILES += 3569-media-rkvdec-prime-VDPU383-deblock-warmup-rk3576.patch
# vp9 from https://github.com/beryllium-org/linux-beryllium/commits/7.1-vp9-stride/
PATCHFILES += 3570-media-rkvdec-add-VP9-VDPU381-decoder-support.patch
PATCHFILES += 3571-media-rkvdec-vp9-fix-altref-vscale-and-segmap-size-for-2K-decode.patch
PATCHFILES += 3572-media-rkvdec-vdpu381-add-VP9-profile-2-10bit-support.patch
PATCHFILES += 3573-media-rkvdec-vdpu381-vp9-use-the-real-buffer-stride.patch
# rkvdec on 356x
PATCHFILES += 3574-media-rkvdec-Add-support-for-the-VDPU346-variant.patch
# vp9 for 3576 based on https://github.com/SympleNZ/rkvdec-vdpu383-vp9
PATCHFILES += 3575-media-rkvdec-add-rk3576-vdpu383-vp9.patch
# av1 for 3576 based on https://github.com/SympleNZ/rkvdec-vdpu383-av1
PATCHFILES += 3576-media-rkvdec-add-vdpu383-av1-backend.patch
PATCHFILES += 3577-media-rkvdec-enable-av1-on-rk3576.patch
# di support
PATCHFILES += 3578-media-rockchip-iep-Add-Rockchip-IEP2-deinterlace.patch
# rk3528 additions
PATCHFILES += 3582-drm-rockchip-vop2-Add-support-for-RK3528.patch
PATCHFILES += 3583-phy-rockchip-inno-hdmi-Add-support-for-RK3528.patch
PATCHFILES += 3584-drm-rockchip-dw_hdmi-Add-support-for-RK3528.patch
PATCHFILES += 3585-iommu-rockchip-Add-support-for-rockchip-disable-devi.patch
PATCHFILES += 3586-drm-rockchip-vop2-Resume-the-IOMMU-explicitly-if-req.patch
PATCHFILES += 3587-ASoC-dt-bindings-rockchip-rk3576-sai-Add-RK3528-comp.patch
PATCHFILES += 3588-media-rkvdec-Add-support-for-the-VDPU382-variant-RK3.patch
PATCHFILES += 3589-thermal-drivers-rockchip-Add-support-for-RK3528.patch
PATCHFILES += 3590-PM-devfreq-Keep-the-resume-frequency-across-suspend.patch
PATCHFILES += 3591-pmdomain-rockchip-Don-t-put-an-error-pointer-on-cloc.patch
PATCHFILES += 3592-net-phy-rockchip-Add-support-for-the-RK3528-integrat.patch
PATCHFILES += 3593-net-phy-ac200-Don-t-claim-the-RK3528-integrated-FEPH.patch
PATCHFILES += 3594-net-stmmac-dwmac-rk-Apply-the-RK3528-FEPHY-bandgap-t.patch
PATCHFILES += 3595-media-rockchip-iep2-Add-support-for-RK3528.patch
# update iep2 to v6 https://patchwork.kernel.org/project/linux-rockchip/list/?series=1225054
PATCHFILES += 3596-media-rockchip-iep2-update-to-the-v6-IEP2-driver.patch
PATCHFILES += 3597-media-rockchip-iep2-use-the-next-frame-as-look-ahead-for-I5O2.patch
# enhance iep2 di with motion verctors histograms
PATCHFILES += 3598-media-rockchip-iep2-feed-the-MV-histogram-back-as-true-motion-candidates.patch
# fix for failing iep2 on mpeg2
PATCHFILES += 3599-media-verisilicon-add-tail-room-to-MPEG-2-capture-buffers.patch
# rk35xx dtsi additions
PATCHFILES += 3600-arm64-dts-rockchip-enable-usb2-usb3-sata-audio-in-rk35xx.dtsi.patch
PATCHFILES += 3601-arm64-dtsi-rockchip-rk356x-disable-vepu-rga-enable-dfi.patch
PATCHFILES += 3602-arm64-dtsi-rockchip-rk356x-enable-dwc3simple-for-usb-boot.patch
PATCHFILES += 3603-arm64-dtsi-rk3588s-add-vop2-clock-resets.patch
PATCHFILES += 3604-arm64-dtsi-rockchip-rk3588-enable-dwc3simple-for-usb-boot.patch
PATCHFILES += 3605-arm64-dtsi-rockchip-rk356x-add-rkvdec2-video-decoder-nodes.patch
PATCHFILES += 3607-arm64-dtsi-rk3588s-increas-vop-clk.patch
PATCHFILES += 3608-arm64-dtsi-rk3588-enable-dp0-dp1-audio-support.patch
PATCHFILES += 3610-arm64-dtsi-rockchip-rk3576-enable-dwc3simple-for-usb-boot.patch
PATCHFILES += 3612-arm64-dtsi-rk3576-add-DP-sound-nodes.patch
PATCHFILES += 3615-arm64-dts-rockchip-rk3528-Add-VOP-HDMI-and-HDMI-PHY-.patch
PATCHFILES += 3616-arm64-dts-rockchip-rk3528-Use-the-IOMMU-for-the-VOP.patch
PATCHFILES += 3617-arm64-dts-rockchip-rk3528-Add-SAI3-and-HDMI-sound-no.patch
PATCHFILES += 3618-arm64-dts-rockchip-rk3528-Add-video-decoder-nodes.patch
PATCHFILES += 3619-arm64-dts-rockchip-rk3528-Add-TSADC-and-thermal-zone.patch
PATCHFILES += 3620-arm64-dts-rockchip-rk3528-Add-the-HEVC-CABAC-clock-t.patch
PATCHFILES += 3621-arm64-dts-rockchip-rk3528-Add-the-FEPHY-trim-cells.patch
PATCHFILES += 3622-arm64-dtsi-rockchip-rk3588-Add-IEP2-and-IOMMU-nodes.patch
PATCHFILES += 3623-arm64-dtsi-rockchip-rk3576-Add-IEP2-and-IOMMU-nodes.patch
PATCHFILES += 3624-arm64-dtsi-rockchip-rk356x-Add-IEP2-and-IOMMU-nodes.patch
PATCHFILES += 3625-arm64-dtsi-rockchip-rk3528-Add-IEP2-and-IOMMU-nodes.patch
# rk3588 overlays
PATCHFILES += 3650-arm64-dts-rockchip-rk3588-add-useful-overlays.patch
# rk35xx board dts additions
PATCHFILES += 3700-arm64-dts-rockchip-enable-Quartz64-A-usb2-usb3-pcie-audio.patch
PATCHFILES += 3701-arm64-dts-rockchip-add-dts-for-x96-x6.patch
PATCHFILES += 3702-arm64-dts-rockchip-improve-dts-for-rock3b.patch
PATCHFILES += 3703-arm64-dts-rockchip-increas-alarm-cpu-temp-to-85.patch
PATCHFILES += 3704-arm64-dts-rockchip-Quartz64-B-fix-Eth-enable-hdmi-audio.patch
PATCHFILES += 3705-arm64-dts-rockchip-rock3a-fix-mdio-reset-disable-uart-bt.patch
PATCHFILES += 3706-arm64-dts-rockchip-improve-dts-for-rock3c.patch
PATCHFILES += 3707-arm64-dts-rockchip-rk35xx-set-userled-to-mmc.patch
PATCHFILES += 3708-arm64-dts-rockchip-add-dts-for-urve-pi.patch
PATCHFILES += 3709-arm64-dts-rockchip-improve-dts-for-opi-3b-v1.1.patch
PATCHFILES += 3710-arm64-dts-rockchip-improve-dts-for-zero3.patch
PATCHFILES += 3711-arm64-dts-rockchip-rk356x-add-eth-wifi-aliases.patch
PATCHFILES += 3712-arm64-dts-rockchip-rk3588s-rock5a-dts-improvements.patch
PATCHFILES += 3713-arm64-dts-rockchip-rk3588-rock5b-dts-improvements.patch
PATCHFILES += 3714-arm64-dts-rockchip-rk3588s-rock5c-dts-improvements.patch
PATCHFILES += 3715-arm64-dts-rockchip-rk3588-rock5itx-dts-improvements.patch
PATCHFILES += 3716-arm64-dts-rockchip-rk3588s-opi5-dts-improvements.patch
PATCHFILES += 3717-arm64-dts-rockchip-rk3588-opi5plus-dts-improvements.patch
PATCHFILES += 3719-arm64-dts-rockchip-rk3588s-add-nanopi-m6-dts.patch
PATCHFILES += 3720-arm64-dts-rockchip-rk3588s-nanopc-r6s-dts-improvements.patch
PATCHFILES += 3721-arm64-dts-rockchip-rk3588-nanopc-t6-dtsi-improvements.patch
PATCHFILES += 3722-arm64-dts-rockchip-rk3588-add-rock5t-dt.patch
PATCHFILES += 3723-arm64-dts-rockchip-rk3588-khadas-edge2-dts-improvements.patch
PATCHFILES += 3724-arm64-dts-rockchip-rk3588-rock5b-t-wip-typec-dp-support.patch
PATCHFILES += 3725-arm64-dts-add-nanopi-m5-dts-improvements.patch
PATCHFILES += 3726-arm64-dts-rock4d-improvements.patch
PATCHFILES += 3727-arm64-dts-rk3576-nanopi-r76s-improvements.patch
PATCHFILES += 3731-arm64-dts-rockchip-describe-PCIe-RTL8125-Ethernet-on-NanoPC-T6.patch
PATCHFILES += 3732-arm64-dts-rockchip-describe-PCIe-RTL8125-Ethernet-on-Radxa-ROCK-5b5t.patch
PATCHFILES += 3733-arm64-dts-rockchip-describe-PCIe-RTL8125-Ethernet-on-Radxa-ROCK-5-itx.patch
PATCHFILES += 3738-arm64-dts-rockchip-describe-PCIe-RTL8125-Ethernet-on-orangepi-5-plus.patch
PATCHFILES += 3739-arm64-dts-rockchip-fix-M.2-E-key-reset-pinctrl-on-rk3588-rock-5-itx.patch
PATCHFILES += 3740-arm64-dts-rockchip-rk3528-add-VOP-HDMI-AUDIO-VDEC-THS.patch
PATCHFILES += 3741-arm64-dts-rockchip-Add-Vontar-R3.patch
endif
#------------------------------------------------------------

ifeq (1,1)
#-- Broadcom patches -----------------------------------------
# bcm2711 drivers additions
PATCHFILES += 4000-rpi-vc04_services-sync-to-downstream-04022026.patch
PATCHFILES += 4001-media-add-rpi4-v4l2m2m-decoder.patch
PATCHFILES += 4002-media-add-rpivid-driver.patch
PATCHFILES += 4003-nvmem-raspberrypi-add-nvmem-driver-for-accessing-OTP.patch
PATCHFILES += 4004-dmaengine-add-support-for-BCM2708.patch
PATCHFILES += 4005-media-ioctl-add-pixel-formats-NV12MT_COL128-and-NV12.patch
PATCHFILES += 4006-media-v4l2-add-single-planar-NV12-column-formats.patch
PATCHFILES += 4007-drm-increase-plane_mask-to-64bit.patch
PATCHFILES += 4008-char-add-vc_mem-driver-for-querying-firmware.patch
PATCHFILES += 4009-clk-bcm-changes-to-get-rpi4-v4l2m2m-working.patch
# bcm2711 dtsi additions
PATCHFILES += 4200-arm-2711dtsi-fix-dma-ranges-for-periphs.patch
# rpi4 dts additions
PATCHFILES += 4300-arm64-dts-brcm-rpi4-set-led-to-disk-activity-mmc0-alias.patch
PATCHFILES += 4301-arm64-dts-brcm-rpi4-incr-cma-to-384M.patch
PATCHFILES += 4302-arm64-dts-brcm-rpi4-add-rpivid.patch
# bcm2712 drivers additions
PATCHFILES += 4401-drivers-clk-add-rp1-support.patch
PATCHFILES += 4402-drivers-dma-add-rp1-support.patch
PATCHFILES += 4403-drivers-mfd-add-rp1-support.patch
PATCHFILES += 4405-drivers-net-add-rp1-support.patch
PATCHFILES += 4406-drivers-spi-add-rp1-support.patch
PATCHFILES += 4407-drivers-pwm-add-rp1-support.patch
PATCHFILES += 4408-drivers-hwmon-add-rp1-support.patch
PATCHFILES += 4409-drivers-thermal-add-rp1-support.patch
PATCHFILES += 4410-gpu-drm-vc4-add-rpi5-support.patch
PATCHFILES += 4412-mailbox-Add-RP1-mailbox-support.patch
PATCHFILES += 4413-firmware-Add-an-RP1-firmware-interface-over-mbox.patch
PATCHFILES += 4414-misc-Add-RP1-PIO-driver.patch
PATCHFILES += 4415-pwm-Add-pwm-pio-rp1-driver.patch
PATCHFILES += 4416-pinctrl-Reinstate-the-downstream-pinctrl-rp1-driver.patch
# bcm2712 dtsi additions
PATCHFILES += 4500-arm64-2712dtsi-add-uart-mmc2-pins-ths-sensor.patch
PATCHFILES += 4501-arm64-2712dtsi-add-gpu-rpivid.patch
PATCHFILES += 4502-arm64-2712dtsi-add-dma32-dma40-for-audio.patch
PATCHFILES += 4503-arm64-2712dtsi-add-thermal-zones.patch
PATCHFILES += 4504-arm64-2712dtsi-incr-cma-to-384M.patch
# bcm2712 board dts additions
PATCHFILES += 4505-arm64-rpi-5-b-switch-to-downstream-dts.patch
endif
#------------------------------------------------------------

ifeq (1,1)
#-- Qualcomm patches -----------------------------------
# qcs6490/sc8280xp additions
# toshiba tc956x a.k.a. qps615 driver
ifeq (1,1)
PATCHFILES += 5051-net-pcs-pcs-xpcs-regmap-support-XPCS-memory-mapped-M.patch
PATCHFILES += 5052-net-pcs-pcs-xpcs-select-operating-mode-for-10G-baseR.patch
PATCHFILES += 5053-net-pcs-pcs-xpcs-Preserve-BMCR_ANENBLE-during-link-u.patch
PATCHFILES += 5054-net-stmmac-dma-create-a-separate-dma_device-pointer.patch
PATCHFILES += 5056-net-stmmac-dwxgmac2-Add-XGMAC-3.01a-support.patch
PATCHFILES += 5057-net-stmmac-dwxgmac2-export-symbols-for-XGMAC-3.01a-D.patch
PATCHFILES += 5058-dt-bindings-net-toshiba-tc965x-dwmac-add-TC956x-Ethe.patch
PATCHFILES += 5059-gpio-tc956x-add-TC956x-QPS615-support.patch
PATCHFILES += 5060-net-stmmac-tc956x-add-TC956x-QPS615-support.patch
PATCHFILES += 5061-misc-tc956x_pci-add-TC956x-QPS615-support.patch
PATCHFILES += 5062-net-stmmac-tc956x-fix-with-7.3kernel-compability.patch
endif
# clk patches
PATCHFILES += 5070-0016-clk-qcom-gcc-sc7280-Allow-PCIe_0-GDSC-to-enter-reten.patch
PATCHFILES += 5071-0017-clk-qcom-gcc-sc7280-Add-missing-GDSC-flags.patch
PATCHFILES += 5072-0018-clk-qcom-gcc-sc7280-Add-runtime-PM.patch
PATCHFILES += 5073-0050-clk-qcom-clk-rcg2-fix-clk_rcg2_calc_mnd-producing-wr.patch
PATCHFILES += 5074-0051-clk-qcom-clk-rcg2-use-64-bit-arithmetic-in-set_duty_.patch
PATCHFILES += 5075-0052-clk-qcom-clk-branch-calculate-timeout-based-on-clock.patch
PATCHFILES += 5076-0053-clk-qcom-clk-rcg2-calculate-timeout-based-on-clock-f.patch
PATCHFILES += 5077-0054-clk-qcom-clk-rcg2-fix-set_duty_cycle-integer-overflo.patch
PATCHFILES += 5078-0055-clk-qcom-gcc-sc7280-switch-GP-clocks-to-clk_rcg2_gp_.patch
# remoteproc patches
PATCHFILES += 5086-0004-remoteproc-qcom-Check-glink-edge-in-glink_subdev_sto.patch
# firmware patches
PATCHFILES += 5100-0008-dt-bindings-firmware-qcom-scm-Add-qcom-shm-bridge-vm.patch
PATCHFILES += 5101-0009-wip-firmware-qcom-tzmem-Use-self-owner-bits-when-run.patch
PATCHFILES += 5102-0027-firmware-qcom-scm-Allow-QSEECOM-for-Radxa-Dragon-Q6A.patch
PATCHFILES += 5103-0033-firmware-qcom-scm-Add-SCM-storage-interface-support.patch
PATCHFILES += 5104-0061-firmware-qcom-scm-Add-Radxa-Dragon-Q8B-to-SCM-storag.patch
PATCHFILES += 5105-0062-firmware-qcom-scm-Allow-QSEECOM-for-Radxa-Dragon-Q8B.patch
PATCHFILES += 5106-0014-soc-qcom-geni-se-Add-MODULE_FIRMWARE-macro.patch
PATCHFILES += 5107-0235-firmware-qcom-scm-Allow-QSEECOM-for-Radxa-CM-Q64.patch
# phy patches
PATCHFILES += 5115-0012-phy-qcom-qmp-ufs-Fix-HS-G4-PHY-init-table-for-sc7280.patch
# drm patches
PATCHFILES += 5121-0032-drm-msm-dp-Delay-applying-clock-defaults-until-PHY-i.patch
PATCHFILES += 5124-0066-drm-bridge-simple-add-the-Chrontel-CH7218A-DP-to-HDM.patch
PATCHFILES += 5125-drm-msm-dp-Add-DisplayPort-CEC-tunneling-over-AUX-su.patch
# network misc patches
PATCHFILES += 5150-0069-net-phy-qca808x-add-DT-configurable-LED-preset-modes.patch
PATCHFILES += 5151-0108-net-phy-qcom-qca808x-add-Wake-on-LAN-support.patch
PATCHFILES += 5152-0119-net-stmmac-tc956x-Add-shutdown-callback-to-suspend-t.patch
PATCHFILES += 5153-0166-net-stmmac-dwmac-tc956x-Read-MAC-address-from-firmwa.patch
PATCHFILES += 5154-0038-r8169-Remove-the-check-of-a-register-to-enable-ASPM-.patch
# pci patches
PATCHFILES += 5160-0065-PCI-pwrctrl-tc9563-Make-error-teardown-safe.patch
PATCHFILES += 5162-0120-PCI-of-Avoid-config-reads-for-disabled-bridge-nodes.patch
PATCHFILES += 5163-0123-PCI-pwrctrl-tc9563-Add-AXI-half-frequency-support.patch
PATCHFILES += 5164-0163-PCI-qcom-Override-NO_SNOOP-attribute-for-SC8280XP-pl.patch
# various drivers patches
PATCHFILES += 5170-0031-driver-core-platform-Add-option-to-skip-delay-applyi.patch
PATCHFILES += 5171-0034-mtd-devices-Add-Qualcomm-SCM-storage-driver.patch
PATCHFILES += 5172-0035-spi-geni-qcom-Implement-max_transfer_size-for-GPI-DM.patch
PATCHFILES += 5173-0057-pwm-clk-pwm-add-GPIO-and-pinctrl-support-for-constan.patch
PATCHFILES += 5174-0067-review-later-drm-bridge-simple-bridge-keep-powered-d.patch
PATCHFILES += 5175-0072-ACPI-platform_profile-Make-legacy-sysfs-optional.patch
PATCHFILES += 5176-0073-platform_profile-Move-core-out-of-ACPI.patch
PATCHFILES += 5177-0075-platform-arm64-Add-Radxa-SVC-GLINK-driver.patch
PATCHFILES += 5179-0114-of-property-Create-devlink-between-PCI-Host-bridge-a.patch
PATCHFILES += 5184-0224-media-uapi-Add-MEDIA_BUS_FMT_SENSOR_DATA-media-bus-f.patch
PATCHFILES += 5185-0231-iio-adc-qcom-spmi-adc5-add-ADC7-GPIO1-GPIO4.patch
PATCHFILES += 5186-0245-usb-typec-tcpm-support-skipping-VSafe0V-check.patch
PATCHFILES += 5187-0268-ufs-qcom-add-PA_TACTIVATE-quirk-for-Kioxia-THGJFGT1E.patch
PATCHFILES += 5188-0308-HACK-disable-fake-battery-device-on-pmic-glink.patch
PATCHFILES += 5189-platform-radxa-svc-add-discoverable-sensor-hwmon-support.patch
#iris patches
PATCHFILES += 5234-0218-media-qcom-iris-Add-SC8280XP-platform-data.patch
PATCHFILES += 5243-0294-media-qcom-iris-print-firmware-SFR-message-on-system.patch
PATCHFILES += 5244-0295-media-qcom-iris-align-HEVC-decoder-internal-buffer-s.patch
PATCHFILES += 5245-0296-media-qcom-iris-allocate-partial-decode-buffer-only-.patch
# dtsi additions
PATCHFILES += 5320-arm64-dtsi-qcom-kodiak-Add-I2C-aliases-for-CCI.patch
PATCHFILES += 5321-arm64-dtsi-qcom-kodiak-Mark-secondary-USB-controller-as-wakeup-source.patch
# sc8280 dtsi additions
PATCHFILES += 5350-arm64-dtsi-qcom-sc8280xp-improvements-for-dragon-q8b.patch
PATCHFILES += 5351-arm64-dtsi-qcom-sc8280xp-reduce-cpufreqs-levels-to-get-stats-working.patch
# board dts additions
PATCHFILES += 5400-arm64-dts-qcom-qcs6490-improvements-dragon-q6a.patch
# sc8280 boards dts additions
PATCHFILES += 5450-arm64-dts-qcom-sc8280xp-add-dragon-q8b.patch
endif
#------------------------------------------------------------

ifeq (1,1)
#-- Allwinner A733 patches -----------------------------------
# kernal, device drivers
PATCHFILES += 6005-clk-sunxi-ng-add-a733-clock-driver.patch
PATCHFILES += 6010-pinctrl-sunxi-add-a733-driver.patch
PATCHFILES += 6015-dmaengine-sun6i-add-a733-driver.patch
PATCHFILES += 6016-pmic-axp20x-add-a733-support.patch
PATCHFILES += 6017-mmc-sunxi-add-a733-support.patch
PATCHFILES += 6020-phy-sun4i-usb-request-the-PHY-resets-shared.patch
PATCHFILES += 6021-phy-allwinner-add-the-A733-SerDes-combo-PHY-driver.patch
PATCHFILES += 6022-usb-dwc3-of-simple-add-the-Allwinner-A733.patch
PATCHFILES += 6023-PCI-dwc-add-the-Allwinner-A733-host-controller-glue.patch
PATCHFILES += 6024-net-stmmac-Add-support-for-Allwinner-A733-GMAC210.patch
PATCHFILES += 6025-cpufreq-sun50i-add-support-for-the-Allwinner-A733.patch
PATCHFILES += 6026-thermal-drivers-sun8i-add-support-for-the-Allwinner-.patch
PATCHFILES += 6027-net-stmmac-dwmac-sun8i-Add-support-for-H616-EMAC1.patch
PATCHFILES += 6028-soc-sunxi-sram-Expose-the-HDMI-resistance-calibratio.patch
PATCHFILES += 6030-iommu-sun50i-Rate-limit-page-fault-messages.patch
# hdmi support
PATCHFILES += 6041-drm-sun4i-Add-A733-TCON-TOP1-and-TCON-TV0-support.patch
PATCHFILES += 6042-drm-bridge-dw-hdmi-Export-dw_hdmi_phy_enable_svsret.patch
PATCHFILES += 6043-drm-sun4i-Add-A733-DW-HDMI-2.0-and-TOP-PHY-support.patch
PATCHFILES += 6044-drm-sun4i-Add-A733-DE3.5-RCQ-helper.patch
PATCHFILES += 6045-drm-sun4i-Add-A733-DE3.5-planes-and-mixer-support.patch
# gpu support
PATCHFILES += 6051-drm-imagination-Add-BXM-4-64-MC1-36.56.104.183-Allwi.patch
PATCHFILES += 6052-drm-imagination-Make-runtime-PM-firmware-restart-rob.patch
PATCHFILES += 6053-pmdomain-sunxi-pck600-Keep-A733-GPU_TOP-always-on.patch
PATCHFILES += 6055-clk-sunxi-ng-a733-Chain-VE-bus-and-MBUS-gates-behind.patch
PATCHFILES += 6057-media-cedrus-Add-Allwinner-A733-support.patch
PATCHFILES += 6058-drm-sun4i-hdmi-phy-A733-compute-fractional-N-for-TOP-PHY-PLL.patch
# di support
PATCHFILES += 6060-media-sun50i-di300-Add-Allwinner-A733-DI301-support.patch
PATCHFILES += 6061-drm-sun4i-mixer-Get-A733-DE3.5-resets-as-shared.patch
# misc additions
PATCHFILES += 6062-clk-sunxi-ng-a733-Add-the-NSI-interconnect-clock.patch
# dtsi
PATCHFILES += 6200-arm64-dtsi-allwinner-a733-add-initial-dtsi.patch
PATCHFILES += 6201-arm64-dtsi-allwinner-a733-add-cpu-opp-dtsi.patch
PATCHFILES += 6202-arm64-dtsi-allwinner-sun60i-a733-Add-DE3.5-and-HDMI-display-pipeline.patch
PATCHFILES += 6210-arm64-dts-allwinner-sun60i-a733-Clock-the-GPU-from-PLL_GPU0.patch
PATCHFILES += 6211-arm64-dts-allwinner-sun60i-a733-Add-I2S3-and-HDMI-au.patch
PATCHFILES += 6212-arm64-dts-allwinner-sun60i-a733-Add-video-engine-dec.patch
PATCHFILES += 6213-arm64-dts-allwinner-sun60i-a733-Add-HDMI-CEC-clock.patch
PATCHFILES += 6214-arm64-dts-allwinner-sun60i-a733-Add-deinterlace-node.patch
PATCHFILES += 6215-arm64-dts-allwinner-sun60i-a733-Run-the-NSI-intercon.patch
# boards dts
PATCHFILES += 6250-arm64-dts-allwinner-add-radxa-ciube-a7a-initial-dts.patch
PATCHFILES += 6254-arm64-dts-allwinner-cubie-a7a-Keep-EEE-off-on-the-et.patch
PATCHFILES += 6261-arm64-dts-allwinner-cubie-a7a-Enable-HDMI-output.patch
PATCHFILES += 6265-arm64-dts-allwinner-cubie-a7a-Fix-VDD-GPU-at-800-mV.patch
PATCHFILES += 6266-arm64-dts-allwinner-cubie-a7a-Enable-HDMI-audio.patch
PATCHFILES += 6267-arm64-dts-allwinner-cubie-a7a-Add-USB-VBUS-regulator.patch
endif
#------------------------------------------------------------

endif

LICENSE = GPL2

DESCRIPTION = 
define BLURB
endef

BUILDDEPS = \
	utils/bc \
	utils/kmod \
	$(if $(filter arm arm64,$(mm_GARCH_FAMILY)),bootloaders/uboot-tools) \
	lib/libzstd \

DEPENDS = \
	kernel-headers/linux-headers \
	firmware/firmware \

CONFIGURE_SCRIPTS = custom
BUILD_SCRIPTS     = custom
INSTALL_SCRIPTS   = custom

CONFIGURE_ARGS    = $(LINUX_MAKE_ARGS)
BUILD_ARGS        = $(LINUX_MAKE_ARGS)
INSTALL_ARGS      = $(LINUX_MAKE_ARGS) INSTALL_HDR_PATH="$(DESTDIR)$(LINUX_INCLUDEDIR)"

CONFIGURE_ENV = $(LINUX_MAKE_ENV)
BUILD_ENV     = $(LINUX_MAKE_ENV)
INSTALL_ENV   = $(LINUX_MAKE_ENV) INSTALL_PATH="$(DESTDIR)$(LINUX_DIR)" INSTALL_MOD_PATH="$(DESTDIR)$(rootdir)" INSTALL_DTBS_PATH="$(DESTDIR)$(rootdir)/boot/dtbs" INSTALL_HDR_PATH="$(DESTDIR)$(LINUX_INCLUDEDIR)"

include ../../gar.mk

configure-custom:
	@$(CONFIGURE_ENV) $(MAKE) $(CONFIGURE_ARGS) -C $(WORKSRC) mrproper
	@cp $(if $(mm_KERNEL_CONFIG),$(HOME)/.minimyth/$(mm_KERNEL_CONFIG),$(DOWNLOADDIR)/$(CONFIGFILE)) $(WORKSRC)/.config
	@$(CONFIGURE_ENV) $(MAKE) $(CONFIGURE_ARGS) -C $(WORKSRC) oldconfig
	@$(CONFIGURE_ENV) $(MAKE) $(CONFIGURE_ARGS) -C $(WORKSRC) clean
	@$(CONFIGURE_ENV) $(MAKE) $(CONFIGURE_ARGS) -C $(WORKSRC) prepare
	@$(MAKECOOKIE)

build-custom:
ifeq ($(GARCH),armv7)
	@$(CONFIGURE_ENV) $(MAKE) $(BUILD_ARGS) -C $(WORKSRC) zImage modules dtbs
else
ifeq ($(GARCH),armv8)
	@$(CONFIGURE_ENV) $(MAKE) $(BUILD_ARGS) -C $(WORKSRC) Image Image.gz modules dtbs
else
	@$(CONFIGURE_ENV) $(MAKE) $(BUILD_ARGS) -C $(WORKSRC) bzImage modules
endif
endif
	@$(MAKECOOKIE)

build-cpupower:
	@$(CONFIGURE_ENV) $(MAKE) $(BUILD_ARGS) -C $(WORKSRC)/tools/power/cpupower
	@$(MAKECOOKIE)

install-cpupower: build-cpupower
	@$(CONFIGURE_ENV) $(MAKE) $(BUILD_ARGS) -C $(WORKSRC)/tools/power/cpupower install
	@$(MAKECOOKIE)

build-tmon:
	@$(CONFIGURE_ENV) $(MAKE) $(BUILD_ARGS) -C $(WORKSRC)/tools/thermal/tmon
	@$(MAKECOOKIE)

install-tmon: build-tmon
	@$(CONFIGURE_ENV) $(MAKE) $(BUILD_ARGS) -C $(WORKSRC)/tools/thermal/tmon install INSTALL_ROOT=$(DESTDIR)
	@$(MAKECOOKIE)

build-perf:
	@$(CONFIGURE_ENV) $(MAKE) $(BUILD_ARGS) -C $(WORKSRC)/tools/perf NO_JEVENTS=1 NO_LIBTRACEEVENT=1 NO_DEMANGLE=1
	@$(MAKECOOKIE)

install-perf: build-perf
	@$(CONFIGURE_ENV) $(MAKE) $(BUILD_ARGS) -C $(WORKSRC)/tools/perf NO_JEVENTS=1 NO_LIBTRACEEVENT=1 NO_DEMANGLE=1 install INSTALL_ROOT=$(DESTDIR)
	@$(MAKECOOKIE)

pre-install:
	@rm -f  $(DESTDIR)$(LINUX_DIR)/Image
	@rm -f  $(DESTDIR)$(LINUX_DIR)/zImage
	@rm -f  $(DESTDIR)$(LINUX_DIR)/uImage
	@rm -f  $(DESTDIR)$(LINUX_DIR)/Image.gz
	@rm -f  $(DESTDIR)$(LINUX_DIR)/System.map
	@rm -f  $(DESTDIR)$(LINUX_DIR)/vmlinuz
	@rm -rf $(DESTDIR)$(LINUX_DIR)/dtbs*
	@rm -rf $(DESTDIR)$(LINUX_MODULESPREFIX)/*
	@$(MAKECOOKIE)

install-custom:
	@echo "Installing Linux modules in [$(DESTDIR)$(LINUX_DIR)]..."
	@mkdir -p $(DESTDIR)$(LINUX_DIR)
	@# cp  $(WORKSRC)/System.map $(DESTDIR)$(LINUX_DIR)/System.map
	@$(INSTALL_ENV) $(MAKE) $(INSTALL_ARGS) -C $(WORKSRC) modules_install
	@echo "Installing Linux headers in [$(DESTDIR)$(LINUX_INCLUDEDIR)]..."
	@mkdir -p $(DESTDIR)$(LINUX_INCLUDEDIR)
	@$(INSTALL_ENV) $(MAKE) $(INSTALL_ARGS) -C $(WORKSRC) headers_install
ifeq ($(GARCH),armv7)
	@cat $(WORKSRC)/arch/$(GARCH_FAMILY)/boot/zImage > $(DESTDIR)$(LINUX_DIR)/zImage
	@cat $(WORKSRC)/arch/$(GARCH_FAMILY)/boot/Image    > $(DESTDIR)$(LINUX_DIR)/Image
	@$(INSTALL_ENV) $(MAKE) $(INSTALL_ARGS) -C $(WORKSRC) dtbs_install
	@rm -rf $(DESTDIR)$(LINUX_DIR)/dtbs/broadcom/bcmbca*
	@rm -rf $(DESTDIR)$(LINUX_DIR)/dtbs/broadcom/northstar2*
	@rm -rf $(DESTDIR)$(LINUX_DIR)/dtbs/broadcom/stingray*
	@$(MAKECOOKIE)
else
ifeq ($(GARCH),armv8)
	@cat $(WORKSRC)/arch/$(GARCH_FAMILY)/boot/Image.gz > $(DESTDIR)$(LINUX_DIR)/Image.gz
	@cat $(WORKSRC)/arch/$(GARCH_FAMILY)/boot/Image    > $(DESTDIR)$(LINUX_DIR)/Image
	@$(build_DESTDIR)$(build_bindir)/mkimage -A arm64 -O linux -T kernel -C none -a 0x1080000 -e 0x1080000 -n linux-next -d $(WORKSRC)/arch/$(GARCH_FAMILY)/boot/Image $(DESTDIR)$(LINUX_DIR)/uImage
	@$(INSTALL_ENV) $(MAKE) $(INSTALL_ARGS) -C $(WORKSRC) dtbs_install
	@rm -rf $(DESTDIR)$(LINUX_DIR)/dtbs/broadcom/bcmbca*
	@rm -rf $(DESTDIR)$(LINUX_DIR)/dtbs/broadcom/northstar2*
	@rm -rf $(DESTDIR)$(LINUX_DIR)/dtbs/broadcom/stingray*
	@$(MAKECOOKIE)
else
	@cat $(WORKSRC)/arch/$(GARCH_FAMILY)/boot/bzImage > $(DESTDIR)$(LINUX_DIR)/vmlinuz
	@ln -srf $(DESTDIR)$(LINUX_DIR)/vmlinuz $(DESTDIR)$(LINUX_DIR)/bzImage
	@$(MAKECOOKIE)
endif
endif

install-headers:
	@$(MAKE) patch
	@$(INSTALL_ENV) $(MAKE) $(INSTALL_ARGS) -C $(WORKSRC) headers_install
	@mkdir -p $(DESTDIR)$(includedir)
	@cp -rf $(WORKSRC)/usr/include/* $(DESTDIR)$(includedir)

post-install:
	@echo "------------------------------------"     > $(DESTDIR)/usr/share/supported-IR-remotes.txt
	@echo "List of supported IR receivers as of"    >> $(DESTDIR)/usr/share/supported-IR-remotes.txt
	@echo "MiniMyth2 $(LINUX_FULL_VERSION) kernel " >> $(DESTDIR)/usr/share/supported-IR-remotes.txt
	@echo "------------------------------------"    >> $(DESTDIR)/usr/share/supported-IR-remotes.txt
	@ls -1 $(WORKSRC)/drivers/media/rc/keymaps/*.mod.c | sed -e "s/.*rc-//" -e "s/.mod.c//" >> $(DESTDIR)/usr/share/supported-IR-remotes.txt
	@rm -rf ../.linux-$(LINUX_FULL_VERSION)
	@mkdir -p ../.linux-$(LINUX_FULL_VERSION)
	@cp -rf ../linux-$(LINUX_MAJOR_VERSION).$(LINUX_MINOR_VERSION)/* ../.linux-$(LINUX_FULL_VERSION)/
	@$(MAKECOOKIE)

clean-all:
	@rm -f  $(DESTDIR)$(LINUX_DIR)/Image
	@rm -f  $(DESTDIR)$(LINUX_DIR)/zImage
	@rm -f  $(DESTDIR)$(LINUX_DIR)/uImage
	@rm -f  $(DESTDIR)$(LINUX_DIR)/Image.gz
	@rm -f  $(DESTDIR)$(LINUX_DIR)/System.map
	@rm -f  $(DESTDIR)$(LINUX_DIR)/vmlinuz
	@rm -rf $(DESTDIR)$(LINUX_DIR)/dtbs*
	@rm -rf $(DESTDIR)$(LINUX_MODULESPREFIX)
	@$(MAKE) clean       -C ../../kernel-headers/linux-headers
	@$(MAKE) clean-all   -C ../../kernel-headers/linux-headers

menuconfig: configure
	@$(CONFIGURE_ENV) $(MAKE) $(CONFIGURE_ARGS) -C $(WORKSRC) menuconfig
	@cp -f ./files/$(CONFIGFILE) $(CONFIGFILE).before.menuconfig; \
	 cp -f $(WORKSRC)/.config ./files/$(CONFIGFILE); \
	 echo "edited .config saved as $(CONFIGFILE) in package/files dir ... "; \
	 cp -f $(WORKSRC)/.config $(CONFIGFILE).after.menuconfig; \
	 echo "edited .config saved as $(CONFIGFILE).after.menuconfig in package dir ... "; \
	 $(MAKE) diffconfig

defconfig: configure
	@$(CONFIGURE_ENV) $(MAKE) $(CONFIGURE_ARGS) -C $(WORKSRC) savedefconfig
	@mv $(WORKSRC)/defconfig $(CONFIGFILE).defconfig; \
	 echo "defconfig saved as $(CONFIGFILE).defconfig in package dir ... "; \
	 echo -n "Done! Press <Enter> to exit ... "; read

diffconfig: configure
	@cd $(WORKSRC); \
	 if [ -e .config.old ]; then \
	   echo "---- changes in .config by last menuconfig run BEGIN ---- "; \
	   $(PYTHON3) scripts/diffconfig .config.old .config > ../../../$(CONFIGFILE).diff; cat ../../../$(CONFIGFILE).diff; \
	   echo "---- changes in .config by last menuconfig run END ------ "; \
	 else \
	   echo -n "No old .config found to compare. Run first 'make menuconfig' or 'make mergeconfig' ... "; \
	 fi; \
	 echo -n "Done! Press <Enter> to exit ... "; read

mergeconfig: configure
	@export ARCH=$(GARCH_FAMILY); \
	 cd $(WORKSRC); \
	 if [ -e ../../../config.fragment ]; then \
	   cp -f .config config.old; scripts/kconfig/merge_config.sh .config ../../../config.fragment; \
	   cp -f .config ../../../$(CONFIGFILE).after.mergeconfig; \
	    echo "merged config saved in: tree root as .config and also as $(CONFIGFILE).after.mergeconfig in package dir ... "; \
	 else \
	   echo -n "No config.fragment found to merge. Provide it before running 'make mergeconfig' ... "; \
	 fi; \
	 echo -n "Done! Press <Enter> to exit ... "; read

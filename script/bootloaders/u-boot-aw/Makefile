
# For forcing given board (usually for testing)
# test bootloader will be in usr/lib/u-boot/test-<soc>

# for h6 - remember also to rebuild crust...
# mm_U-BOOT_BOARD_TYPE      = board-h6.tanix_tx6
# mm_U-BOOT_BOARD_DEFCONFIG = tanix_tx6_defconfig
# CRUST_CONFIG              = tanix_tx6_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-h6.beelink_gs1
# mm_U-BOOT_BOARD_DEFCONFIG = beelink_gs1_defconfig
# CRUST_CONFIG              = beelink_gs1_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-h6.orangepi_3_lts
# mm_U-BOOT_BOARD_DEFCONFIG = orangepi_3_lts_defconfig
# CRUST_CONFIG              = orangepi_3_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-h616.tanix_tx6s_axp313
# mm_U-BOOT_BOARD_DEFCONFIG = tanix_tx6s_axp313_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-h616.tanix_tx6s
# mm_U-BOOT_BOARD_DEFCONFIG = tanix_tx6s_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-h616.orangepi_zero2
# mm_U-BOOT_BOARD_DEFCONFIG = orangepi_zero2_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-h616.pendoo_x12pro
# mm_U-BOOT_BOARD_DEFCONFIG = pendoo-x12_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-h313.x96_q_lpddr3
# mm_U-BOOT_BOARD_DEFCONFIG = x96_q_lpddr3_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-h313.x96_q_lpddr3_v1.3
# mm_U-BOOT_BOARD_DEFCONFIG = x96_q_lpddr3_v1.3_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-h313.x96_q
# mm_U-BOOT_BOARD_DEFCONFIG = x96_q_ddr3_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-h313.x96_q_v5.1
# mm_U-BOOT_BOARD_DEFCONFIG = x96_q_ddr3_v5.1_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-h313.tanix_tx1
# mm_U-BOOT_BOARD_DEFCONFIG = tanix_tx1_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-h313.tanix_tx1_v1.2
# mm_U-BOOT_BOARD_DEFCONFIG = tanix_tx1_v1.2_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-h618.orangepi_zero3
# mm_U-BOOT_BOARD_DEFCONFIG = orangepi_zero3_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-h618.orangepi_zero2w
# mm_U-BOOT_BOARD_DEFCONFIG = orangepi_zero2w_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-h618.vontar_h618
# mm_U-BOOT_BOARD_DEFCONFIG = vontar_h618_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-h618.transpeed-8k618-t
# mm_U-BOOT_BOARD_DEFCONFIG = transpeed-8k618-t_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-a523.cubie_a5e
# mm_U-BOOT_BOARD_DEFCONFIG = radxa-cubie-a5e_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-a523.orangepi_4a
# mm_U-BOOT_BOARD_DEFCONFIG = orangepi_4a_defconfig

# mm_U-BOOT_BOARD_TYPE      = board-a523.x96q_pro_plus
# mm_U-BOOT_BOARD_DEFCONFIG = x96q_pro_plus_defconfig

# mm_U-BOOT_BOARD_TYPE = test-a733.
# mm_U-BOOT_BOARD_DEFCONFIG = radxa-cubie-a7a_defconfig

GARNAME      = u-boot-aw
GARVERSION   = 2026.10
CATEGORIES   = bootloaders
MASTER_SITES = https://github.com/u-boot/u-boot/archive/
DISTFILES    = v$(GARVERSION).tar.gz

# boards with ac300 emac1 requiring special ac300 eth code to
# get working netbooting
AC300_BOARDS = \
 x96_q_ddr3_defconfig \
 orangepi_zero2w_defconfig \
 vontar_h618_defconfig \
 transpeed-8k618-t_defconfig \

PATCHFILES  += 0001-fix-compiling-clock_sun50i_h6.c.patch
PATCHFILES  += 0002-my-boards-defconfigs-enable-overlays.patch
# h6 boards related patches
PATCHFILES  += 0003-sunxi-H6-Add-basic-Eachlink-H6-Mini-support.patch
PATCHFILES  += 0004-sunxi-Add-OrangePi-3-LTS-board.patch
PATCHFILES  += 0005-h6-tanix-tx6-improvements.patch
PATCHFILES  += 0006-enable-beelink-gs1-netbooting.patch
# h616 patches
PATCHFILES  += 0007-unreliable-dram.patch
PATCHFILES  += 0008-sunxi-add-led-on-at-poweron.patch
PATCHFILES  += 0009-mtd-spi-nor-add-zbit-zb25vq128.patch
# h616 emac1 support
PATCHFILES  += 0010-sunsi-add-h616-internal-eth-phy-support-jameshilliard-ac300v4.patch
ifneq ($(filter $(AC300_BOARDS),$(mm_U-BOOT_BOARD_DEFCONFIG)),)
# hack to get eth working on ac300 boards
PATCHFILES  += 0011-hack-to-make-ac300-eth-working.patch
endif
PATCHFILES  += 0012-pxe-add-support-http-https.patch
# dtsi additions
PATCHFILES  += 0140-sun50i-h616.dtsi-add-emac1-nodes.patch
# h616 boards aditions.
PATCHFILES  += 0150-add-x96-q-lpddr3-defconfig.patch
PATCHFILES  += 0151-add-x96-q-ddr3-defconfig.patch
PATCHFILES  += 0152-add-tanix-tx6s-defconfig.patch
PATCHFILES  += 0153-add-tanix_tx6s_axp313_defconfig.patch
PATCHFILES  += 0154-dts-zero2-improvements.patch
PATCHFILES  += 0155-dts-zero3-improvements.patch
PATCHFILES  += 0157-add-tanix_tx6s_kingston_lpddr3_defconfig.patch
PATCHFILES  += 0158-add-pendoo-x12pro-defconfig.patch
PATCHFILES  += 0159-add-x96-q-lpddr3-v1.3-defconfig.patch
PATCHFILES  += 0160-add-vontar-h618-defconfig.patch
PATCHFILES  += 0161-dts-zero2w-improvements.patch
PATCHFILES  += 0163-add-x96-q-ddr3-v5.1-defconfig.patch
PATCHFILES  += 0164-add-tx1-v1.2-defconfig.patch
PATCHFILES  += 0165-transpeed-8k618-t-improvements.patch
# a523 patches
PATCHFILES  += 0166-a527-cubie-a5e-enable-netbooting.patch
PATCHFILES  += 0170-net-phy-add-Maxio-MAE0621A-PHY-driver.patch
PATCHFILES  += 0171-arm-dts-sun55i-t527-orangepi-4a-enable-the-25MHz-RGM.patch
PATCHFILES  += 0172-configs-orangepi_4a-enable-GMAC1-Ethernet-and-networ.patch
PATCHFILES  += 0173-arm-dts-sun55i-h728-x96qpro-add-GMAC1-Ethernet.patch
PATCHFILES  += 0174-configs-x96q_pro_plus-enable-GMAC1-Ethernet-and-netw.patch

WORKSRC      = $(WORKDIR)/u-boot-$(GARVERSION)
LICENSE      = GPL2

DESCRIPTION =
define BLURB
endef

DEPENDS   = lang/c
BUILDDEPS = devel/swig utils/dtc python3/python-pyelftools lib/libgnutls

CONFIGURE_SCRIPTS   = custom
BUILD_SCRIPTS       = custom
INSTALL_SCRIPTS     = custom

include ../../gar.mk
include ../../python3/python/package-api.mk

# set to default value when package build is called without any defined board....
mm_U-BOOT_BOARD_TYPE      ?= test-h6.
mm_U-BOOT_BOARD_DEFCONFIG ?= tanix_tx6_defconfig
CRUST_CONFIG              ?= tanix_tx6_defconfig

# set this for inform ATF anc crust (for h6) about plat to build
export mm_U-BOOT_BOARD_TYPE
export CRUST_CONFIG

ifneq (,$(findstring h6.,$(mm_U-BOOT_BOARD_TYPE)))
INSTALL_PREF = h6
BL31         = $(DESTDIR)$(libdir)/u-boot/h6/bl31.bin
DEFCONFIG    = generic-h6_defconfig
endif
ifneq (,$(findstring h313.,$(mm_U-BOOT_BOARD_TYPE)))
INSTALL_PREF = h313
BL31         = $(DESTDIR)$(libdir)/u-boot/h313/bl31.bin
DEFCONFIG    = generic-h313_defconfig
endif
ifneq (,$(findstring h616.,$(mm_U-BOOT_BOARD_TYPE)))
INSTALL_PREF = h616
BL31         = $(DESTDIR)$(libdir)/u-boot/h616/bl31.bin
DEFCONFIG    = generic-h616_defconfig
endif
ifneq (,$(findstring h618.,$(mm_U-BOOT_BOARD_TYPE)))
INSTALL_PREF = h618
BL31         = $(DESTDIR)$(libdir)/u-boot/h618/bl31.bin
DEFCONFIG    = generic-h618_defconfig
endif
ifneq (,$(findstring a523.,$(mm_U-BOOT_BOARD_TYPE)))
INSTALL_PREF = a523
BL31         = $(DESTDIR)$(libdir)/u-boot/a523/bl31.bin
LIBDRAM      = $(DESTDIR)$(libdir)/u-boot/a523/libdram
DEFCONFIG    = generic-a523_defconfig
endif
ifneq (,$(findstring a733.,$(mm_U-BOOT_BOARD_TYPE)))
INSTALL_PREF = a733
BL31         = $(DESTDIR)$(libdir)/u-boot/a733/bl31.bin
LIBDRAM      = $(DESTDIR)$(libdir)/u-boot/a733/libdram
DEFCONFIG    = generic-a733_defconfig
endif

ifeq ($(mm_U-BOOT_BOARD_DEFCONFIG),)
mm_U-BOOT_BOARD_DEFCONFIG = $(DEFCONFIG)
endif
CONFIGURE_ARGS = $(mm_U-BOOT_BOARD_DEFCONFIG)

BUILD_ARGS = \
	CROSS_COMPILE=$(compiler_prefix) \

$(BL31):
ifneq (,$(findstring a523.,$(mm_U-BOOT_BOARD_TYPE))$(findstring a733.,$(mm_U-BOOT_BOARD_TYPE)))
	@echo "Building A523/A733 ATF as dependency ..."
	@$(MAKE) clean install -C ../arm-trusted-firmware-aw
else
	@echo "Building ATF as dependency ..."
	@$(MAKE) clean install -C ../arm-trusted-firmware
endif
	@$(MAKECOOKIE)

$(LIBDRAM):
	@echo "Building A523/A733 libdram as dependency ..."
	@$(MAKE) clean install -C ../allwinner-dramlib

pre-everything: $(BL31) $(LIBDRAM)

pre-configure:
# handling h6 scp
ifneq (,$(findstring h6.,$(mm_U-BOOT_BOARD_TYPE)))
	@echo "Building crust with $(CRUST_CONFIG) config ..."
	@$(MAKE) clean install -C ../crust
	@if [ -e $(DESTDIR)$(libdir)/u-boot/h6/$(mm_U-BOOT_BOARD_TYPE)/scp.bin ] ; then \
		echo "Copying [$(DESTDIR)$(libdir)/u-boot/h6/$(mm_U-BOOT_BOARD_TYPE)/scp.bin] to u-boot tree ..." ; \
		cp -pd $(DESTDIR)$(libdir)/u-boot/h6/$(mm_U-BOOT_BOARD_TYPE)/scp.bin \
		       $(WORKSRC)/scp.bin ; \
	fi
endif

configure-custom:
	@echo " "
	@echo "------------------------------------------------------------------"
	@echo "Configuring u-boot with args:$(CONFIGURE_ARGS) ..."
	@echo " "
	@echo "  -mm_U-BOOT_BOARD_TYPE      : $(mm_U-BOOT_BOARD_TYPE)"
	@echo "  -mm_U-BOOT_BOARD_DEFCONFIG : $(mm_U-BOOT_BOARD_DEFCONFIG)"
	@echo "  -BL31                      : $(BL31)"
	@echo "  -libdram                   : $(LIBDRAM)"
	@echo "  -building defconfig        : $(mm_U-BOOT_BOARD_DEFCONFIG)"
	@echo "  -Install dir               : [$(DESTDIR)$(libdir)/u-boot/$(INSTALL_PREF)/$(mm_U-BOOT_BOARD_TYPE)]"
	@echo "-----------------------------------------------------------------"
	@echo " "
	@$(BUILD_ARGS) $(MAKE) -C $(WORKSRC) $(CONFIGURE_ARGS)
	@$(MAKECOOKIE)

build-custom:
	@echo "Building u-boot with $(CONFIGURE_ARGS) ..."
	@$(call PYTHON3_SET_BUILD_SYSCONF)
	@$(BUILD_ARGS) $(MAKE) $(PARALLELMFLAGS) -C $(WORKSRC) $(PARALLELMFLAGS) BL31=$(BL31) SUNXI_LIBDRAM=$(LIBDRAM) all
	@$(call PYTHON3_SET_MAIN_SYSCONF)
	@$(MAKECOOKIE)

install-custom:
	@mkdir -p "$(DESTDIR)$(libdir)/u-boot/$(INSTALL_PREF)/$(mm_U-BOOT_BOARD_TYPE)"
	@cp -f $(WORKSRC)/u-boot-sunxi-with-spl.bin \
	       $(DESTDIR)$(libdir)/u-boot/$(INSTALL_PREF)/$(mm_U-BOOT_BOARD_TYPE)/u-boot-sunxi-with-spl.bin
	@$(MAKECOOKIE)

clean-all: clean
	@rm -f $(DESTDIR)$(libdir)/u-boot/$(INSTALL_PREF)/bl31.bin
	@rm -f $(DESTDIR)$(libdir)/u-boot/$(INSTALL_PREF)/$(mm_U-BOOT_BOARD_TYPE)/u-boot-sunxi-with-spl.bin

menuconfig: configure
	@$(CONFIGURE_ENV) $(MAKE) $(CONFIGURE_ARGS) -C $(WORKSRC) menuconfig
